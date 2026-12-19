import { describe, expect, it } from "vitest";
import cdnCollection from "./bg-collection.json";
import onlineCollection from "./bg-online.json";
import { BG_CATEGORIES, backgroundSource, projectionBackgrounds, shareBackgrounds, SHARE_BLACK_PANEL_IDS } from "./backgrounds";
import { hostedVisualUrl, VISUALS_ORIGIN } from "./visual-url";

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

  it("puts every catalog picture online and keeps only colors and imports on the device", () => {
    expect(projectionBackgrounds(undefined, "embedded")).toHaveLength(0);
    expect(shareBackgrounds(undefined, "embedded")).toHaveLength(0);
    const online = projectionBackgrounds(undefined, "online");
    expect(online).toHaveLength(188 + collection.length);
    expect(shareBackgrounds(undefined, "online")).toHaveLength(177 + collection.length);
    for (const id of ["bs-004", "bl-light", "wp-001", "on-001", "px-12", "us-abc"]) expect(backgroundSource(id)).toBe("online");
    for (const id of ["solid-black", "custom-1f2e", "media-3"]) expect(backgroundSource(id)).toBe("embedded");
    for (const category of BG_CATEGORIES) {
      expect(projectionBackgrounds(category.id, "embedded")).toHaveLength(0);
    }
  });

  it("loads catalog pictures from the public site inside the Android app only", () => {
    expect(hostedVisualUrl("/bg-online/on-001.webp", true)).toBe(`${VISUALS_ORIGIN}/bg-online/on-001.webp`);
    expect(hostedVisualUrl("/bg-bibleshow/bs-004.webp", true)).toBe(`${VISUALS_ORIGIN}/bg-bibleshow/bs-004.webp`);
    expect(hostedVisualUrl("/bg-exclusive/light.jpg", true)).toBe(`${VISUALS_ORIGIN}/bg-exclusive/light.jpg`);
    expect(hostedVisualUrl("/__l5e/assets-v1/abc/wp-001.jpg", true)).toBe(`${VISUALS_ORIGIN}/__l5e/assets-v1/abc/wp-001.jpg`);
    expect(hostedVisualUrl("/bg-online/on-001.webp", false)).toBe("/bg-online/on-001.webp");
    for (const own of ["data:image/png;base64,AAAA", "blob:https://localhost/1", "https://images.pexels.com/a.jpg", ""]) {
      expect(hostedVisualUrl(own, true)).toBe(own);
    }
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
