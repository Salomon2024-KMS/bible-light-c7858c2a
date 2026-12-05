import { describe, expect, it, beforeEach } from "vitest";
import { bibleshowBackgrounds } from "@/lib/backgrounds";
import {
  DEFAULT_PROJECTION_SETTINGS,
  loadProjectionSettings,
  parseQuickRef,
  saveProjectionSettings,
  stepVerse,
  projectionPresentation,
} from "@/lib/projection";
import type { Book } from "@/lib/bible";

const SAMPLE_BOOKS: Book[] = [
  { num: 1, osis: "Gen", name_fr: "Genèse", name_en: "Genesis", testament: "OT", chapters: 50 },
  { num: 19, osis: "Ps", name_fr: "Psaumes", name_en: "Psalms", testament: "OT", chapters: 150 },
  { num: 43, osis: "John", name_fr: "Jean", name_en: "John", testament: "NT", chapters: 21 },
  { num: 44, osis: "Acts", name_fr: "Actes", name_en: "Acts", testament: "NT", chapters: 28 },
];

describe("BibleShow projection", () => {
  beforeEach(() => {
    window.localStorage.clear();
  });

  it("exposes all 174 official text-free BibleShow backgrounds", () => {
    const bgs = bibleshowBackgrounds();
    expect(bgs.length).toBe(174);
    expect(bgs[0]?.source).toBe("bibleshow");
    expect(bgs[0]?.full).toMatch(/^\/bg-bibleshow\/bs-\d{3}\.webp$/);
  });

  it("parses quick French and English references", () => {
    expect(parseQuickRef("Jean 3:16", SAMPLE_BOOKS)).toEqual({ book: 43, chapter: 3, verse: 16 });
    expect(parseQuickRef("Ps 23 1", SAMPLE_BOOKS)).toEqual({ book: 19, chapter: 23, verse: 1 });
    expect(parseQuickRef("genese 1.2", SAMPLE_BOOKS)).toEqual({ book: 1, chapter: 1, verse: 2 });
    expect(parseQuickRef("inexistant 1:1", SAMPLE_BOOKS)).toBeNull();
  });

  it("steps forward and backward cleanly across chapters and books", () => {
    expect(stepVerse(SAMPLE_BOOKS, 43, 3, 16, 36, 1)).toEqual({ book: 43, chapter: 3, verse: 17 });
    expect(stepVerse(SAMPLE_BOOKS, 43, 3, 36, 36, 1)).toEqual({ book: 43, chapter: 4, verse: 1 });
    expect(stepVerse(SAMPLE_BOOKS, 43, 21, 25, 25, 1)).toEqual({ book: 44, chapter: 1, verse: 1 });
    expect(stepVerse(SAMPLE_BOOKS, 43, 4, 1, 54, -1)).toEqual({
      book: 43,
      chapter: 3,
      verse: 1,
      toLastVerse: true,
    });
  });

  it("persists and clamps projection settings safely", () => {
    saveProjectionSettings({ ...DEFAULT_PROJECTION_SETTINGS, fontSize: 200, overlay: 5, blur: -4 });
    const loaded = loadProjectionSettings();
    expect(loaded.fontSize).toBe(96);
    expect(loaded.overlay).toBe(0.9);
    expect(loaded.blur).toBe(0);
  });
  it("keeps transparent output free of backgrounds and dimming", () => {
    expect(projectionPresentation({ ...DEFAULT_PROJECTION_SETTINGS, bgId: "transparent" }, false)).toMatchObject({ backdrop: "transparent", overlay: 0 });
  });
  it("keeps chroma output undimmed for keying", () => {
    expect(projectionPresentation({ ...DEFAULT_PROJECTION_SETTINGS, bgId: "chroma-green", overlay: 0.9 }, false)).toMatchObject({ backdrop: "chroma", overlay: 0 });
  });
  it("retains explicit blackout even for transparent output", () => {
    expect(projectionPresentation({ ...DEFAULT_PROJECTION_SETTINGS, bgId: "transparent" }, true).overlay).toBe(1);
  });
  it("persists lower-third layout while keeping full screen as the default", () => {
    expect(loadProjectionSettings().layout).toBe("full");
    saveProjectionSettings({ ...DEFAULT_PROJECTION_SETTINGS, layout: "lower-third" });
    expect(loadProjectionSettings().layout).toBe("lower-third");
    expect(projectionPresentation(loadProjectionSettings(), false).lowerThird).toBe(true);
  });
});