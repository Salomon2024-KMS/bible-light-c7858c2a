import { describe, expect, test } from "bun:test";
import { canResumeChapter, nextReadingChapter } from "../src/lib/bible-reading";

describe("continuous Bible reading", () => {
  test("Jean 1 continues to Jean 2", () => {
    expect(nextReadingChapter(43, 1, 21)).toEqual({ b: 43, c: 2 });
  });
  test("Genèse 50 continues to Exode 1", () => {
    expect(nextReadingChapter(1, 50, 50)).toEqual({ b: 2, c: 1 });
  });
  test("Matthieu 28 continues to Marc 1", () => {
    expect(nextReadingChapter(40, 28, 28)).toEqual({ b: 41, c: 1 });
  });
  test("Apocalypse 22 stops at the end of the Bible", () => {
    expect(nextReadingChapter(66, 22, 22)).toBeNull();
  });
  test("only the requested chapter with loaded verses resumes", () => {
    expect(canResumeChapter("ls1910.43.2", "ls1910.43.1", 51, true)).toBe(false);
    expect(canResumeChapter("ls1910.43.2", "ls1910.43.2", 0, true)).toBe(false);
    expect(canResumeChapter("ls1910.43.2", "ls1910.43.2", 25, true)).toBe(true);
  });
  test("stopping or disabling continuous reading cancels resumption", () => {
    expect(canResumeChapter(null, "ls1910.43.2", 25, true)).toBe(false);
    expect(canResumeChapter("ls1910.43.2", "ls1910.43.2", 25, false)).toBe(false);
  });
});