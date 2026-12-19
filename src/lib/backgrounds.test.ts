import { describe, expect, it } from "vitest";
import cdnCollection from "./bg-collection.json";
import onlineCollection from "./bg-online.json";
import { BG_CATEGORIES, projectionBackgrounds, shareBackgrounds, SHARE_BLACK_PANEL_IDS } from "./backgrounds";

const collection = [...cdnCollection, ...onlineCollection];

describe("existing background catalog", () => {
  it("keeps all existing collections available for projection without thumbnail duplicates", () => {
    const images = projectionBackgrounds();
    expect(images).toHaveLength(188 + collection.length);
    expect(new Set(images.map((image) => image.id)).size).toBe(188 + collection.length);
    for (const image of collection) {
      expect(images.find((candidate) => candidate.id === image.id)?.full).toBe(image.full);
    }
    expect(images.filter((image) => image.source === "bibleshow")).toHaveLength(174);
  });

  it("excludes only reviewed black-panel compositions from sharing, not projection", () => {
    const ids = shareBackgrounds().map((image) => image.id);
    expect(ids).toHaveLength(177 + collection.length);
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

  it("separates embedded and online images without losing any projection resource", () => {
    const embedded = projectionBackgrounds(undefined, "embedded");
    const online = projectionBackgrounds(undefined, "online");
    expect(embedded).toHaveLength(188);
    expect(online).toHaveLength(collection.length);
    expect(online.map((image) => image.id).sort()).toEqual(collection.map((image) => image.id).sort());
    expect(new Set([...embedded, ...online].map((image) => image.id)).size).toBe(188 + collection.length);
    expect(embedded.every((image) => !online.some((other) => other.id === image.id))).toBe(true);
  });

  it("retains source separation and sharing exclusions in every category", () => {
    for (const source of ["embedded", "online"] as const) {
      const categorized = BG_CATEGORIES.flatMap((category) => projectionBackgrounds(category.id, source));
      expect(categorized.map((image) => image.id).sort()).toEqual(projectionBackgrounds(undefined, source).map((image) => image.id).sort());
      for (const image of shareBackgrounds(undefined, source)) {
        expect(projectionBackgrounds(undefined, source).some((candidate) => candidate.id === image.id)).toBe(true);
        expect(SHARE_BLACK_PANEL_IDS).not.toContain(image.id);
      }
    }
    expect(shareBackgrounds(undefined, "embedded")).toHaveLength(177);
    expect(shareBackgrounds(undefined, "online")).toHaveLength(collection.length);
  });

  it("serves every repository-hosted online visual from a relative project path", () => {
    expect(onlineCollection.length).toBeGreaterThan(0);
    for (const image of onlineCollection) {
      expect(image.full).toBe(`/bg-online/${image.id}.webp`);
      expect(image.thumb).toBe(`/bg-online/${image.id}-t.webp`);
      expect(BG_CATEGORIES.some((category) => category.id === image.cat)).toBe(true);
    }
  });
});
