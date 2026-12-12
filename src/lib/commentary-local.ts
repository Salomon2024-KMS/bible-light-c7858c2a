/** Bundled commentaries (public/data/commentaries/<id>/<book>.json.gz on Web and APK). */
import { useCallback, useEffect, useState } from "react";
import { useQuery } from "@tanstack/react-query";
import { useServerFn } from "@tanstack/react-start";
import { getCommentary, translateCommentaryBatch, type CommentaryLocale } from "./commentary.functions";
import {
  buildTranslationBatches,
  COMMENTARY_SOURCES,
  fetchHelloAoCommentary,
  getCachedOnlineCommentary,
  getCachedTranslatedCommentary,
  getCommentaryMeta,
  isOnlineCommentary,
  reassembleTranslatedSegments,
  saveCachedTranslatedCommentary,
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

/** Instant local display with on-demand AI translation and IndexedDB caching. */
const PROGRESSIVE_CONCURRENCY = 3;

type ProgressiveState = {
  key: string;
  result: CommentaryResult;
  status: "idle" | "translating" | "done" | "error";
  doneBatches: number;
  totalBatches: number;
};

export function useCommentary(args: {
  id: CommentarySourceId;
  book: number;
  chapter: number;
  locale: CommentaryLocale;
  verse?: number;
  translate?: boolean;
}) {
  const { id, book, chapter, locale, verse, translate = true } = args;
  const fetchIt = useServerFn(getCommentary);
  const translateBatch = useServerFn(translateCommentaryBatch);
  const [retryNonce, setRetryNonce] = useState(0);
  const [prog, setProg] = useState<ProgressiveState>({
    key: "",
    result: null,
    status: "idle",
    doneBatches: 0,
    totalBatches: 0,
  });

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
  const baseData = baseQuery.data ?? null;
  const canTranslate =
    translate &&
    locale !== sourceLang &&
    !!baseData?.items.length;
  const trKey = `${id}:${book}:${chapter}:${locale}:${verse ?? "all"}`;

  useEffect(() => {
    if (!canTranslate || !baseData) return;
    let cancelled = false;

    const run = async () => {
      if (verse === undefined) {
        const cached = await getCachedTranslatedCommentary(id, book, chapter, locale);
        if (cancelled) return;
        if (cached && cached.translated && cached.items.length) {
          setProg({ key: trKey, result: cached, status: "done", doneBatches: 1, totalBatches: 1 });
          return;
        }
      }
      if (typeof navigator !== "undefined" && !navigator.onLine) {
        setProg({ key: trKey, result: null, status: "idle", doneBatches: 0, totalBatches: 0 });
        return;
      }

      const targetItems =
        verse !== undefined
          ? baseData.items.filter((i) => i.verse <= verse).slice(-1)
          : baseData.items;
      if (!targetItems.length) return;

      const hasIntro = verse === undefined && !!baseData.introduction;
      const toTranslate: Item[] = hasIntro && baseData.introduction
        ? [{ verse: 0, text: baseData.introduction }, ...targetItems]
        : targetItems;

      const { segments, batches } = buildTranslationBatches(toTranslate, 3500);
      const translatedSegments = segments.map((s) => s.text);
      let translatedAny = false;
      let doneCount = 0;
      let nextIdx = 0;

      const buildResult = (isTranslated: boolean): CommentaryResult => {
        const reassembled = reassembleTranslatedSegments(toTranslate, segments, translatedSegments);
        const introItem = hasIntro ? reassembled.find((x) => x.verse === 0) : null;
        const items = introItem ? reassembled.filter((x) => x.verse !== 0) : reassembled;
        return {
          source: baseData.source,
          introduction: introItem ? introItem.text : baseData.introduction,
          items,
          translated: isTranslated,
        };
      };

      setProg({ key: trKey, result: null, status: "translating", doneBatches: 0, totalBatches: batches.length });

      const worker = async () => {
        while (!cancelled) {
          const idx = nextIdx++;
          const batch = batches[idx];
          if (!batch) return;
          try {
            const res = await translateBatch({ data: { id, book, chapter, items: batch, locale } });
            if (cancelled) return;
            if (res.translated && res.items.length) {
              translatedAny = true;
              for (const seg of res.items) {
                if (seg.verse >= 0 && seg.verse < translatedSegments.length) {
                  translatedSegments[seg.verse] = seg.text;
                }
              }
            }
          } catch {
            // Keep original text for failed batch so the rest of the chapter still translates
          }
          if (cancelled) return;
          doneCount += 1;
          setProg({
            key: trKey,
            result: translatedAny ? buildResult(true) : null,
            status: "translating",
            doneBatches: doneCount,
            totalBatches: batches.length,
          });
        }
      };

      const workerCount = Math.min(PROGRESSIVE_CONCURRENCY, batches.length);
      await Promise.all(Array.from({ length: workerCount }, () => worker()));
      if (cancelled) return;

      if (translatedAny) {
        const finalResult = buildResult(true);
        setProg({ key: trKey, result: finalResult, status: "done", doneBatches: batches.length, totalBatches: batches.length });
        if (verse === undefined && finalResult) {
          void saveCachedTranslatedCommentary(id, book, chapter, locale, finalResult).catch(() => undefined);
        }
      } else {
        setProg({ key: trKey, result: null, status: "error", doneBatches: 0, totalBatches: batches.length });
      }
    };

    void run();
    return () => {
      cancelled = true;
    };
  }, [canTranslate, trKey, baseData, id, book, chapter, locale, verse, retryNonce, translateBatch]);

  const activeProg = prog.key === trKey ? prog : null;
  const data =
    canTranslate && activeProg?.result?.translated && activeProg.result.items.length
      ? activeProg.result
      : baseData;

  const retryTranslation = useCallback(() => setRetryNonce((n) => n + 1), []);

  return {
    data,
    isLoading: baseQuery.isLoading,
    error: baseQuery.error,
    isTranslating: canTranslate && (!activeProg || activeProg.status === "translating"),
    translationProgress:
      canTranslate && activeProg?.status === "translating" && activeProg.totalBatches > 1
        ? { done: activeProg.doneBatches, total: activeProg.totalBatches }
        : null,
    translationError: canTranslate && activeProg?.status === "error",
    retryTranslation,
  };
}
