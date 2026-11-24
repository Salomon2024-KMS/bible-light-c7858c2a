/** Android app: commentaries bundled in the APK (data/commentaries/<id>/<book>.json.gz). */
const SOURCES: Record<string, string> = {
  "matthew-henry": "Matthew Henry, Commentary on the Whole Bible (1706–1721) — domaine public",
  "jamieson-fausset-brown": "Jamieson, Fausset & Brown, Commentary (1871) — domaine public",
  "adam-clarke": "Adam Clarke, Commentary (1810–1826) — domaine public",
};
type Item = { verse: number; text: string };
export type CommentaryResult = { source: string; introduction: string | null; items: Item[]; translated: boolean } | null;

import { isMobileApp } from "./mobile-app";
export { isMobileApp };
const books = new Map<string, Promise<Record<string, [number, string][]> | null>>();

function loadBook(id: string, book: number) {
  const key = `${id}/${book}`;
  if (!books.has(key)) {
    books.set(key, (async () => {
      const res = await fetch(`/data/commentaries/${key}.json.gz`);
      if (!res.ok || !res.body) return null;
      const text = await new Response(res.body.pipeThrough(new DecompressionStream("gzip"))).text();
      return JSON.parse(text);
    })().catch(() => null));
  }
  return books.get(key)!;
}

export async function localCommentary(id: string, book: number, chapter: number): Promise<CommentaryResult> {
  const data = await loadBook(id, book);
  const items = data?.[String(chapter)];
  return { source: SOURCES[id] ?? id, introduction: null, items: (items ?? []).map(([verse, text]) => ({ verse, text })), translated: false };
}

/** Web: server only. App: bundled text first (instant, offline); online non-English locales try the translated server version. */
export async function loadCommentary(
  server: () => Promise<CommentaryResult>,
  args: { id: string; book: number; chapter: number; locale: string },
): Promise<CommentaryResult> {
  if (!isMobileApp) return server();
  const local = await localCommentary(args.id, args.book, args.chapter);
  if (args.locale === "en" || !navigator.onLine) return local;
  try {
    // Weak signal: never make the reader wait long, the bundled text is shown after 4 s.
    const remote = await Promise.race([server(), new Promise<null>((r) => setTimeout(() => r(null), 4000))]);
    return remote && remote.items.length ? remote : local;
  } catch {
    return local;
  }
}
