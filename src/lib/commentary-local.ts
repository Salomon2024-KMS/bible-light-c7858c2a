/** Bundled commentaries (public/data/commentaries/<id>/<book>.json.gz on Web and APK). */
import { useQuery } from "@tanstack/react-query";
import { useServerFn } from "@tanstack/react-start";
import { useAuth } from "@/hooks/useAuth";
import { getCommentary, type CommentaryLocale } from "./commentary.functions";
import {
  COMMENTARY_SOURCES,
  fetchHelloAoCommentary,
  getCachedOnlineCommentary,
  getCommentaryMeta,
  isOnlineCommentary,
  type CommentarySourceId,
} from "./online-commentaries";

export type { CommentarySourceId };
type Item = { verse: number; text: string };
export type CommentaryResult = { source: string; introduction: string | null; items: Item[]; translated: boolean } | null;

import { isMobileApp } from "./mobile-app";
export { isMobileApp };
const books = new Map<string, Promise<Record<string, [number, string][]> | null>>();

async function parseGzipJson<T>(res: Response): Promise<T> {
  const buf = new Uint8Array(await res.arrayBuffer());
  const isGzip = buf.length >= 2 && buf[0] === 0x1f && buf[1] === 0x8b;
  if (isGzip && typeof DecompressionStream !== "undefined") {
    const stream = new Blob([buf]).stream().pipeThrough(new DecompressionStream("gzip"));
    const text = await new Response(stream).text();
    return JSON.parse(text) as T;
  }
  return JSON.parse(new TextDecoder().decode(buf)) as T;
}

function loadBook(id: string, book: number) {
  const key = `${id}/${book}`;
  if (!books.has(key)) {
    books.set(key, (async () => {
      const res = await fetch(`/data/commentaries/${key}.json.gz`);
      if (!res.ok) return null;
      return await parseGzipJson<Record<string, [number, string][]>>(res);
    })().catch(() => null));
  }
  return books.get(key)!;
}

export async function localCommentary(id: string, book: number, chapter: number): Promise<CommentaryResult> {
  if (isOnlineCommentary(id)) return null;
  const data = await loadBook(id, book);
  if (!data) return null;
  const items = data[String(chapter)];
  return {
    source: COMMENTARY_SOURCES[id as CommentarySourceId] ?? id,
    introduction: null,
    items: (items ?? []).map(([verse, text]) => ({ verse, text })),
    translated: false,
  };
}

/** Instant bundled text first on both Web and Android; server fallback only when missing locally. */
export async function loadCommentary(
  server: () => Promise<CommentaryResult>,
  args: { id: string; book: number; chapter: number; locale: string },
): Promise<CommentaryResult> {
  const local = await localCommentary(args.id, args.book, args.chapter);
  if (local && local.items.length) return local;
  return server();
}

/** Instant local display with non-blocking AI translation in the background when signed in. */
export function useCommentary(args: {
  id: CommentarySourceId;
  book: number;
  chapter: number;
  locale: CommentaryLocale;
  verse?: number;
}) {
  const { id, book, chapter, locale, verse } = args;
  const { user } = useAuth();
  const fetchIt = useServerFn(getCommentary);

  const baseQuery = useQuery({
    queryKey: ["commentary-base", id, book, chapter],
    staleTime: Infinity,
    retry: false,
    queryFn: async (): Promise<CommentaryResult> => {
      if (isOnlineCommentary(id)) {
        const cached = await getCachedOnlineCommentary(id, book, chapter);
        if (cached) return cached;
        if (typeof navigator !== "undefined" && !navigator.onLine) {
          throw new Error("ONLINE_REQUIRED");
        }
        try {
          return await fetchHelloAoCommentary(id, book, chapter);
        } catch {
          if (typeof navigator !== "undefined" && !navigator.onLine) {
            throw new Error("ONLINE_REQUIRED");
          }
          return fetchIt({ data: { id, book, chapter, locale: "en", translate: false } });
        }
      }
      const local = await localCommentary(id, book, chapter);
      if (local && local.items.length) return local;
      return fetchIt({ data: { id, book, chapter, locale: "en", translate: false } });
    },
  });

  const sourceLang = getCommentaryMeta(id)?.language ?? "en";
  const canTranslate =
    !!user &&
    locale !== sourceLang &&
    !!baseQuery.data?.items.length &&
    (typeof navigator === "undefined" || navigator.onLine);

  const translatedQuery = useQuery({
    queryKey: ["commentary-translated", id, book, chapter, locale, verse ?? "all"],
    enabled: canTranslate,
    staleTime: Infinity,
    retry: false,
    queryFn: () =>
      fetchIt({
        data:
          verse !== undefined
            ? { id, book, chapter, locale, verse, translate: true }
            : { id, book, chapter, locale, translate: true },
      }),
  });

  const data =
    translatedQuery.data?.translated && translatedQuery.data.items.length
      ? translatedQuery.data
      : baseQuery.data;

  return {
    data,
    isLoading: baseQuery.isLoading,
    error: baseQuery.error,
    isTranslating: canTranslate && translatedQuery.isFetching && !translatedQuery.data?.translated,
  };
}
