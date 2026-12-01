export function nextReadingChapter(book: number, chapter: number, chapterCount: number) {
  if (chapter < chapterCount) return { b: book, c: chapter + 1 };
  if (book < 66) return { b: book + 1, c: 1 };
  return null;
}

export function canResumeChapter(targetId: string | null, currentId: string, verseCount: number, continuous: boolean) {
  return continuous && targetId === currentId && verseCount > 0;
}

export type SavedReadingPosition = { t: string; b: number; c: number; v?: number };

export function buildReadingPosition(t: string, b: number, c: number, v?: number): SavedReadingPosition {
  const pos: SavedReadingPosition = { t, b, c };
  if (typeof v === "number" && Number.isInteger(v) && v >= 1) pos.v = v;
  return pos;
}

export type VerseRect = { verse: number; top: number; bottom: number };

export function pickBottomVisibleVerse(
  items: readonly VerseRect[],
  viewportTop: number,
  viewportBottom: number,
): number | null {
  if (viewportBottom <= viewportTop || items.length === 0) return null;
  let best: number | null = null;
  let fallback: number | null = null;
  for (const item of items) {
    const height = item.bottom - item.top;
    if (height <= 0) continue;
    const visibleHeight = Math.min(item.bottom, viewportBottom) - Math.max(item.top, viewportTop);
    if (visibleHeight <= 0) continue;
    if (fallback === null || item.verse > fallback) fallback = item.verse;
    const minVisible = Math.min(24, height * 0.35);
    if (visibleHeight >= minVisible && (best === null || item.verse > best)) {
      best = item.verse;
    }
  }
  return best ?? fallback;
}