export function nextReadingChapter(book: number, chapter: number, chapterCount: number) {
  if (chapter < chapterCount) return { b: book, c: chapter + 1 };
  if (book < 66) return { b: book + 1, c: 1 };
  return null;
}

export function canResumeChapter(targetId: string | null, currentId: string, verseCount: number, continuous: boolean) {
  return continuous && targetId === currentId && verseCount > 0;
}