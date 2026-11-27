import { describe, expect, it } from "vitest";
import { readFileSync } from "node:fs";
import { resolve } from "node:path";
import { buildReadingPosition } from "@/lib/bible-reading";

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

  it("persists clicked verse, highlights it in bold, and chains book-chapter-verse picking", () => {
    const src = readFileSync(resolve(process.cwd(), "src/routes/bible.tsx"), "utf8");
    expect(src).toContain("onClick={() => selectVerse(v)}");
    expect(src).toContain("localStorage.setItem(LAST_READ_KEY, JSON.stringify(pos))");
    expect(src).toContain("font-semibold");
    expect(src).toContain("setPickChapter(n)");
    expect(src).toContain("goToVerse(pickBook, pickChapter, v.verse)");
  });
});