import { describe, expect, it } from "vitest";
import {
  YOUVERSION_TRANSLATIONS,
  getYouVersionTranslation,
  isYouVersionTranslation,
  parseYouVersionHtml,
} from "./youversion";

describe("youversion translations", () => {
  it("registers BDS (fr), LCV (ln) and NEN (sw) in the offline section with Biblica copyright", () => {
    expect(YOUVERSION_TRANSLATIONS.map((t) => t.id)).toEqual(["yv_bds", "yv_lcv", "yv_nen"]);
    for (const tr of YOUVERSION_TRANSLATIONS) {
      expect(tr.online).toBe(false);
      expect(tr.license).toContain("Biblica");
      expect(isYouVersionTranslation(tr.id)).toBe(true);
    }
    expect(getYouVersionTranslation("yv_bds")?.youversionId).toBe(21);
    expect(getYouVersionTranslation("yv_bds")?.language).toBe("fr");
    expect(getYouVersionTranslation("yv_lcv")?.youversionId).toBe(1964);
    expect(getYouVersionTranslation("yv_lcv")?.language).toBe("ln");
    expect(getYouVersionTranslation("yv_nen")?.youversionId).toBe(1627);
    expect(getYouVersionTranslation("yv_nen")?.language).toBe("sw");
    expect(isYouVersionTranslation("ls1910")).toBe(false);
  });

  it("parses prose HTML verses cleanly and decodes entities", () => {
    const html =
      '<div><div class="p"><span class="yv-v" v="1"></span><span class="yv-vlbl">1</span>Au commencement,&nbsp;Dieu créa le ciel. <span class="yv-v" v="2"></span><span class="yv-vlbl">2</span>Or, la terre &amp; l&#39;abîme.</div></div>';
    const verses = parseYouVersionHtml(html, 1, 1);
    expect(verses).toEqual([
      { book: 1, chapter: 1, verse: 1, text: "Au commencement, Dieu créa le ciel." },
      { book: 1, chapter: 1, verse: 2, text: "Or, la terre & l'abîme." },
    ]);
  });

  it("parses poetry split across multiple div blocks and strips half-line markers", () => {
    const html =
      '<div><div class="d"><span class="yv-v" v="1"></span><span class="yv-vlbl">1</span>Psaume de David.</div><div class="q1">L’Eternel est mon berger.</div><div class="q1">Je ne manquerai de rien.</div><div class="q1"><span class="yv-v" v="2"></span><span class="yv-vlbl">2</span>Grâce à lui, je me repose ╵dans des prairies verdoyantes,</div></div>';
    const verses = parseYouVersionHtml(html, 19, 23);
    expect(verses).toEqual([
      {
        book: 19,
        chapter: 23,
        verse: 1,
        text: "Psaume de David. L’Eternel est mon berger. Je ne manquerai de rien.",
      },
      {
        book: 19,
        chapter: 23,
        verse: 2,
        text: "Grâce à lui, je me repose dans des prairies verdoyantes,",
      },
    ]);
  });

  it("returns an empty array for empty or non-verse HTML", () => {
    expect(parseYouVersionHtml("", 43, 3)).toEqual([]);
    expect(parseYouVersionHtml("<div>Pas de versets</div>", 43, 3)).toEqual([]);
  });
});