import { describe, expect, it } from "vitest";
import collection from "./bg-collection.json";
import { BG_CATEGORIES, projectionBackgrounds, shareBackgrounds, SHARE_BLACK_PANEL_IDS } from "./backgrounds";

describe("existing background catalog", () => {
  it("keeps all existing collections available for projection without thumbnail duplicates", () => {
    const images = projectionBackgrounds();
    expect(images).toHaveLength(298);
    expect(new Set(images.map((image) => image.id)).size).toBe(298);
    for (const image of collection) {
      expect(images.find((candidate) => candidate.id === image.id)?.full).toBe(image.full);
    }
    expect(images.filter((image) => image.source === "bibleshow")).toHaveLength(174);
  });

  it("excludes only reviewed black-panel compositions from sharing, not projection", () => {
    const ids = shareBackgrounds().map((image) => image.id);
    expect(ids).toHaveLength(287);
    for (const id of SHARE_BLACK_PANEL_IDS) {
      expect(ids).not.toContain(id);
      expect(projectionBackgrounds().some((image) => image.id === id)).toBe(true);
    }
    expect(ids).toContain("bs-029");
    expect(ids).toContain("bs-032");
    expect(ids).toContain("bs-033");
  });

  it("keeps the complete category union equal to the all-images catalog", () => {
    const categorized = BG_CATEGORIES.flatMap((category) => projectionBackgrounds(category.id));
    expect(categorized.map((image) => image.id).sort()).toEqual(projectionBackgrounds().map((image) => image.id).sort());
    expect(shareBackgrounds("light").some((image) => image.id === "bs-157")).toBe(false);
    expect(shareBackgrounds("light").some((image) => image.id === "bl-light")).toBe(true);
  });
});