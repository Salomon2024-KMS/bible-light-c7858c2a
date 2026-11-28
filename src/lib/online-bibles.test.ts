import { describe, expect, it } from "vitest";
import {
  BOOK_NUM_TO_HELLOAO,
  HELLOAO_TO_BOOK_NUM,
  ONLINE_TRANSLATIONS,
  isOnlineTranslation,
  parseHelloAoChapter,
} from "@/lib/online-bibles";

describe("online-bibles", () => {
  it("includes all 15 requested HelloAO online translations", () => {
    expect(ONLINE_TRANSLATIONS).toHaveLength(15);
    const expectedIds = [
      "eng_web", "eng_asv", "eng_bbe", "eng_gnv", "eng_dra",
      "eng_ylt", "eng_fbv", "eng_leb", "eng_net", "eng_wyc2017",
      "lat_clv", "grc_gtr", "eng_oke", "cop_bhc", "cop_shc",
    ];
    for (const id of expectedIds) {
      expect(isOnlineTranslation(id)).toBe(true);
    }
    expect(isOnlineTranslation("ls1910")).toBe(false);
  });

  it("maps canonical book numbers 1..66 symmetrically to HelloAO codes", () => {
    expect(BOOK_NUM_TO_HELLOAO[1]).toBe("GEN");
    expect(BOOK_NUM_TO_HELLOAO[40]).toBe("MAT");
    expect(BOOK_NUM_TO_HELLOAO[43]).toBe("JHN");
    expect(BOOK_NUM_TO_HELLOAO[66]).toBe("REV");
    expect(HELLOAO_TO_BOOK_NUM["GEN"]).toBe(1);
    expect(HELLOAO_TO_BOOK_NUM["MAT"]).toBe(40);
    expect(HELLOAO_TO_BOOK_NUM["JHN"]).toBe(43);
    expect(HELLOAO_TO_BOOK_NUM["REV"]).toBe(66);
  });

  it("parses HelloAO simple.json and content-array chapter items into verses", () => {
    const verses = parseHelloAoChapter(
      [
        { type: "line_break", paragraph: "p" },
        { type: "verse", number: 1, text: "In the beginning was the Word." },
        { type: "verse", number: 2, content: ["The same was in the beginning", { text: "with God." }] },
        { type: "heading", content: ["Ignored heading"] },
      ],
      43,
      1,
    );
    expect(verses).toEqual([
      { book: 43, chapter: 1, verse: 1, text: "In the beginning was the Word." },
      { book: 43, chapter: 1, verse: 2, text: "The same was in the beginning with God." },
    ]);
  });
});