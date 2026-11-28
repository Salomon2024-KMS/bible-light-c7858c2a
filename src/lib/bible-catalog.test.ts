import { describe, expect, it } from "vitest";
import { filterCatalogBibles, formatLangName, type CatalogBible } from "./bible-catalog";

const SAMPLE: CatalogBible[] = [
  {
    id: "yv_21",
    name: "La Bible du Semeur (BDS)",
    abbreviation: "BDS",
    language: "fr",
    languageName: "Français",
    license: "Biblica",
    source: "youversion",
    sourceUrl: "https://www.bible.com/versions/21",
    booksCount: 66,
    youversionId: 21,
  },
  {
    id: "yv_1964",
    name: "Mokanda na Bomoi (LCV)",
    abbreviation: "LCV",
    language: "ln",
    languageName: "Lingala",
    license: "Biblica",
    source: "youversion",
    sourceUrl: "https://www.bible.com/versions/1964",
    booksCount: 66,
    youversionId: 1964,
  },
  {
    id: "lat_clv",
    name: "Biblia Vulgata Clementina",
    abbreviation: "VUL",
    language: "la",
    languageName: "Latin",
    license: "Domaine public",
    source: "helloao",
    sourceUrl: "https://bible.helloao.org",
    booksCount: 66,
  },
];

describe("bible-catalog", () => {
  it("filters by French, African, Classic and Installed categories", () => {
    const installed = new Set(["yv_21"]);
    expect(filterCatalogBibles(SAMPLE, "", "fr", "all", installed).map((b) => b.id)).toEqual(["yv_21"]);
    expect(filterCatalogBibles(SAMPLE, "", "africa", "all", installed).map((b) => b.id)).toEqual(["yv_1964"]);
    expect(filterCatalogBibles(SAMPLE, "", "classic", "all", installed).map((b) => b.id)).toEqual(["lat_clv"]);
    expect(filterCatalogBibles(SAMPLE, "", "installed", "all", installed).map((b) => b.id)).toEqual(["yv_21"]);
  });

  it("searches by name, abbreviation and language name", () => {
    const empty = new Set<string>();
    expect(filterCatalogBibles(SAMPLE, "lingala", "all", "all", empty).map((b) => b.id)).toEqual(["yv_1964"]);
    expect(filterCatalogBibles(SAMPLE, "BDS", "all", "all", empty).map((b) => b.id)).toEqual(["yv_21"]);
    expect(formatLangName("sw")).toBe("Swahili");
  });
});