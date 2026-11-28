import { describe, expect, it } from "vitest";
import {
  normalizeStrongId,
  padStrongId,
  parseInterlinearChapter,
  parseStepLexiconEntry,
  parseThematicVerses,
} from "@/lib/helloao-datasets";

describe("HelloAO datasets helpers", () => {
  it("normalizes and pads Strong IDs between Bible Light and STEPBible formats", () => {
    expect(normalizeStrongId("H0430")).toBe("H430");
    expect(normalizeStrongId("g0026")).toBe("G26");
    expect(normalizeStrongId("H7225")).toBe("H7225");
    expect(normalizeStrongId("invalid")).toBeNull();

    expect(padStrongId("H430")).toBe("H0430");
    expect(padStrongId("G26")).toBe("G0026");
    expect(padStrongId("H7225")).toBe("H7225");
    expect(padStrongId("")).toBeNull();
  });

  it("parses BSB interlinear Hebrew and Greek words with normalized Strong codes", () => {
    const raw = {
      chapter: {
        number: 1,
        content: [
          {
            verse: 1,
            words: [
              {
                pos: 1,
                language: "hebrew",
                text: "בְּרֵאשִׁ֖ית",
                transliteration: "bə·rê·šîṯ",
                parsing: "Prep-b | N-fs",
                parsingFull: "Preposition-b | Noun - feminine singular",
                strongs: "H7225",
                gloss: "In the beginning",
              },
              {
                pos: 2,
                language: "hebrew",
                text: "אֱלֹהִ֑ים",
                transliteration: "’ĕ·lō·hîm",
                parsing: "N-mp",
                parsingFull: "Noun - masculine plural",
                strongs: "H0430",
                gloss: "God",
              },
            ],
          },
        ],
      },
    };
    const parsed = parseInterlinearChapter(raw);
    expect(parsed).toHaveLength(1);
    expect(parsed[0]?.verse).toBe(1);
    expect(parsed[0]?.words[0]?.strongs).toBe("H7225");
    expect(parsed[0]?.words[1]?.strongs).toBe("H430");
    expect(parsed[0]?.words[1]?.gloss).toBe("God");
  });

  it("parses STEPBible lexicon entries with multiple contextual senses", () => {
    const raw = {
      entry: {
        id: "G0026",
        language: "greek",
        senses: [
          {
            id: "G0026",
            language: "greek",
            lemma: "ἀγάπη",
            transliteration: "agapē",
            partOfSpeech: "N-F",
            gloss: "love",
            definition: "love, goodwill, esteem.",
          },
        ],
      },
    };
    const entry = parseStepLexiconEntry(raw);
    expect(entry?.id).toBe("G0026");
    expect(entry?.senses).toHaveLength(1);
    expect(entry?.senses[0]?.gloss).toBe("love");
  });

  it("parses thematic verse references including ranges and HelloAO book codes", () => {
    const raw = {
      category: {
        id: "peace",
        verses: [
          { book: "EXO", chapter: 14, verse: 14 },
          { book: "NUM", chapter: 6, verse: 24, endVerse: 26 },
          { book: "UNKNOWN", chapter: 1, verse: 1 },
        ],
      },
    };
    const refs = parseThematicVerses(raw);
    expect(refs).toEqual([
      { book: 2, chapter: 14, verse: 14 },
      { book: 4, chapter: 6, verse: 24, endVerse: 26 },
    ]);
  });
});