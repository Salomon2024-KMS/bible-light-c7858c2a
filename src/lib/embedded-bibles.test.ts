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

describe("Android — nouvelles Bibles embarquées", () => {
  it.each(["pvi", "s21", "bds", "bfc", "pdv", "bj", "bjc"])(
    "%s conserve le même contenu sur web, dans le shell et dans Android",
    (id) => {
      const source = readFileSync(resolve(process.cwd(), `public/data/bibles/${id}.json`));
      for (const directory of ["capacitor-shell", "android/app/src/main/assets/public"]) {
        const bundled = readFileSync(resolve(process.cwd(), `${directory}/data/bibles/${id}.json`));
        expect(bundled.equals(source)).toBe(true);
      }
    },
  );

  it("embarque le catalogue actuel dans Android", () => {
    const shell = readFileSync(resolve(process.cwd(), "capacitor-shell/data/bibles/index.json"));
    const android = readFileSync(resolve(process.cwd(), "android/app/src/main/assets/public/data/bibles/index.json"));
    expect(android.equals(shell)).toBe(true);
  });
});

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

describe("Versions françaises BibleShow — embedded offline (66 livres)", () => {
  const FULL_FRENCH = [
    { id: "s21", gen1: "Au commencement, Dieu créa le ciel et la terre.", jhn316: "En effet, Dieu a tant aimé le monde", hasHeadings: false },
    { id: "bds", gen1: "Au commencement, Dieu créa le ciel et la terre.", jhn316: "Oui, Dieu a tant aimé le monde", hasHeadings: true },
    { id: "bfc", gen1: "Au commencement Dieu créa le ciel et la terre", jhn316: "Car Dieu a tellement aimé le monde", hasHeadings: true },
    { id: "pdv", gen1: "Au commencement, Dieu crée le ciel et la terre.", jhn316: "Dieu a tellement aimé le monde", hasHeadings: true },
    { id: "bj",  gen1: "Au commencement, Dieu créa le ciel et la terre.", jhn316: "Car Dieu a tant aimé le monde", hasHeadings: false },
  ] as const;

  it("registers all 5 missing French BibleShow versions as offline full Bibles", () => {
    for (const v of FULL_FRENCH) {
      const tr = EMBEDDED_TRANSLATIONS.find((t) => t.id === v.id);
      expect(tr).toBeDefined();
      expect(tr?.language).toBe("fr");
      expect(tr?.online).toBeUndefined();
      expect(isEmbeddedTranslation(v.id)).toBe(true);
      expect(isNtOnlyTranslation(v.id)).toBe(false);
      expect(filterBooksForTranslation(ALL_66_BOOKS, v.id)).toHaveLength(66);
    }
  });

  it("bundles all 66 books and authentic French verses for each version", () => {
    for (const v of FULL_FRENCH) {
      const raw = readFileSync(resolve(process.cwd(), `public/data/bibles/${v.id}.json`), "utf8");
      const parsed = JSON.parse(raw) as {
        bible: Record<string, Record<string, string[]>>;
        headings?: Record<string, Record<string, Record<string, string>>>;
      };
      const books = Object.keys(parsed.bible).map(Number).sort((a, b) => a - b);
      expect(books).toHaveLength(66);
      expect(books[0]).toBe(1);
      expect(books[65]).toBe(66);
      expect(parsed.bible["1"]?.["1"]?.[0]).toContain(v.gen1);
      expect(parsed.bible["43"]?.["3"]?.[15]).toContain(v.jhn316);
      if (v.hasHeadings) {
        expect(Object.keys(parsed.headings ?? {}).length).toBeGreaterThan(50);
      }
    }
  });
});
describe("Bible de Yéhoshoua ha Mashiah (BJC) — embarquée hors ligne", () => {
  const bjc = JSON.parse(readFileSync(resolve(process.cwd(), "public/data/bibles/bjc.json"), "utf8")) as {
    bible: Record<string, Record<string, string[]>>;
    headings: Record<string, Record<string, Record<string, string>>>;
    notes: Record<string, Record<string, [number, string][]>>;
    intros: Record<string, string>;
  };

  it("is registered as a complete offline translation, not NT-only", () => {
    expect(isEmbeddedTranslation("bjc")).toBe(true);
    expect(isNtOnlyTranslation("bjc")).toBe(false);
    expect(EMBEDDED_TRANSLATIONS.find((t) => t.id === "bjc")?.online).toBeUndefined();
  });

  it("carries the 66 books and 1 189 chapters without any empty verse", () => {
    expect(Object.keys(bjc.bible)).toHaveLength(66);
    const chapters = Object.values(bjc.bible).flatMap((c) => Object.values(c));
    expect(chapters).toHaveLength(1189);
    expect(chapters.every((verses) => verses.length > 0 && verses.every((text) => text.length > 0))).toBe(true);
    expect(bjc.bible["43"]?.["3"]?.[15]).toContain("Elohîm a tant aimé le monde");
  });

  it("ships an introduction for every book, section headings and study notes", () => {
    expect(Object.keys(bjc.intros)).toHaveLength(66);
    expect(bjc.headings["1"]?.["1"]?.["1"]).toBe("La Terre devint informe et vide");
    expect(bjc.notes["1"]?.["1"]?.[0]?.[0]).toBe(1);
    expect(bjc.bible["1"]?.["1"]?.[0]).toBe("Au commencement Elohîm créa les cieux et la Terre.");
  });
});
