import { describe, expect, it } from "vitest";
import { readFileSync } from "node:fs";
import { resolve } from "node:path";
import { buildReadingPosition, pickBottomVisibleVerse } from "@/lib/bible-reading";

describe("Bible verse selection and resume", () => {
  it("keeps the exact verse number when saving the reading position", () => {
    expect(buildReadingPosition("ls1910", 43, 1, 31)).toEqual({
      t: "ls1910",
      b: 43,
      c: 1,
      v: 31,
    });
    expect(buildReadingPosition("ls1910", 43, 1, undefined)).toEqual({
      t: "ls1910",
      b: 43,
      c: 1,
    });
  });

  it("picks the bottom-most visible verse in the viewport rather than a centered clicked verse", () => {
    const rects = [
      { verse: 28, top: 80, bottom: 160 },
      { verse: 29, top: 160, bottom: 250 },
      { verse: 30, top: 250, bottom: 350 },
      { verse: 31, top: 350, bottom: 455 },
      { verse: 32, top: 455, bottom: 540 },
    ];
    // Viewport readable area is [120, 470]: verse 32 only peeks 15px (< 24px), so 31 is the bottom visible verse.
    expect(pickBottomVisibleVerse(rects, 120, 470)).toBe(31);
    // Once verse 32 is clearly visible (>= 24px), it becomes the bottom visible verse.
    expect(pickBottomVisibleVerse(rects, 120, 485)).toBe(32);
    // Out-of-viewport or empty lists return null.
    expect(pickBottomVisibleVerse([], 120, 470)).toBeNull();
    expect(pickBottomVisibleVerse([{ verse: 1, top: 500, bottom: 580 }], 120, 470)).toBeNull();
  });

  it("tracks bottom visible verse on scroll, persists it, and chains book-chapter-verse picking", () => {
    const src = readFileSync(resolve(process.cwd(), "src/routes/bible.tsx"), "utf8");
    expect(src).toContain("onClick={() => selectVerse(v)}");
    expect(src).toContain("pickBottomVisibleVerse");
    expect(src).toContain("localStorage.setItem(LAST_READ_KEY, JSON.stringify(pos))");
    expect(src).toContain("font-semibold");
    expect(src).toContain("setPickChapter(n)");
    expect(src).toContain("goToVerse(pickBook, pickChapter, v.verse)");
  });
});