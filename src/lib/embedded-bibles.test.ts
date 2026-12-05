import { describe, expect, it } from "vitest";
import { readFileSync } from "node:fs";
import { resolve } from "node:path";
import {
  EMBEDDED_TRANSLATIONS,
  FIRST_NT_BOOK,
  filterBooksForTranslation,
  isEmbeddedTranslation,
  isNtOnlyTranslation,
  normalizeBookForTranslation,
} from "@/lib/embedded-bibles";

const ALL_66_BOOKS = Array.from({ length: 66 }, (_, i) => ({
  num: i + 1,
  testament: i + 1 < FIRST_NT_BOOK ? "OT" : "NT",
}));

describe("Parole Vivante (PVI) — embedded offline NT", () => {
  it("registers pvi as an offline French embedded translation", () => {
    const pvi = EMBEDDED_TRANSLATIONS.find((t) => t.id === "pvi");
    expect(pvi).toBeDefined();
    expect(pvi?.language).toBe("fr");
    expect(pvi?.online).toBeUndefined();
    expect(isEmbeddedTranslation("pvi")).toBe(true);
    expect(isNtOnlyTranslation("pvi")).toBe(true);
    expect(isNtOnlyTranslation("ls1910")).toBe(false);
  });

  it("masks the 39 Old Testament books and keeps only the 27 New Testament books", () => {
    const filtered = filterBooksForTranslation(ALL_66_BOOKS, "pvi");
    expect(filtered).toHaveLength(27);
    expect(filtered[0]?.num).toBe(40);
    expect(filtered[filtered.length - 1]?.num).toBe(66);
    expect(filtered.every((b) => b.testament === "NT")).toBe(true);

    expect(filterBooksForTranslation(ALL_66_BOOKS, "ls1910")).toHaveLength(66);
  });

  it("redirects an Old Testament position to Matthew 1 when switching to pvi", () => {
    expect(normalizeBookForTranslation("pvi", 1, 1)).toEqual({ book: 40, chapter: 1 });
    expect(normalizeBookForTranslation("pvi", 19, 23)).toEqual({ book: 40, chapter: 1 });
    expect(normalizeBookForTranslation("pvi", 43, 3)).toEqual({ book: 43, chapter: 3 });
    expect(normalizeBookForTranslation("ls1910", 1, 1)).toEqual({ book: 1, chapter: 1 });
  });

  it("bundles all 27 NT books, 260 chapters, authentic Matthew 1:5 text and French headings", () => {
    const raw = readFileSync(resolve(process.cwd(), "public/data/bibles/pvi.json"), "utf8");
    const parsed = JSON.parse(raw) as {
      bible: Record<string, Record<string, string[]>>;
      headings: Record<string, Record<string, Record<string, string>>>;
    };
    const bookKeys = Object.keys(parsed.bible).map(Number).sort((a, b) => a - b);
    expect(bookKeys).toHaveLength(27);
    expect(bookKeys[0]).toBe(40);
    expect(bookKeys[26]).toBe(66);

    const totalChapters = Object.values(parsed.bible).reduce(
      (sum, chs) => sum + Object.keys(chs).length,
      0,
    );
    expect(totalChapters).toBe(260);
    expect(parsed.bible["40"]?.["1"]?.[4]).toContain("Par Rahab, Salma eut pour descendant Booz");
    expect(parsed.headings["40"]?.["1"]?.["1"]).toBe("Les ancêtres de Jésus");
  });
});