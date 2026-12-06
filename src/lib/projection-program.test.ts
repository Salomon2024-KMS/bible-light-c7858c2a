import { describe, expect, it } from "vitest";
import { DEFAULT_PROJECTION_SETTINGS } from "./projection";
import {
  mediaInUse,
  moveProgramItem,
  resolveProgramFrame,
  snapshotItem,
} from "./projection-program";
const frame = {
  text: "Bienvenue au culte\nChantons ensemble",
  secondText: "",
  reference: "Accueil",
  translation: "",
  secondTranslation: "",
  blackout: false,
  clearText: false,
  settings: {
    ...DEFAULT_PROJECTION_SETTINGS,
    bgId: "custom-test",
    bgUrl: "data:image/webp;base64,AA",
  },
};
describe("Programme de culte", () => {
  it("captures text and its dedicated backdrop/style independently of later changes", () => {
    const item = snapshotItem("text", "Accueil", frame);
    frame.settings.fontSize = 64;
    expect(item.frame.text).toBe("Bienvenue au culte\nChantons ensemble");
    expect(item.frame.settings.fontSize).toBe(48);
    expect(item.frame.settings.bgId).toBe("custom-test");
    frame.settings.fontSize = 48;
  });
  it("resolves imported media without copying image data into program entries", () => {
    const item = snapshotItem("text", "Accueil", frame);
    expect(item.frame.settings.bgUrl).toBe("");
    expect(
      resolveProgramFrame(item, [{ id: "custom-test", name: "Visuel", url: frame.settings.bgUrl }])
        .settings.bgUrl,
    ).toBe("data:image/webp;base64,AA");
  });
  it("reorders mixed verse and text entries while preserving their backgrounds", () => {
    const verse = snapshotItem("verse", "Jean 3:16", { ...frame, reference: "Jean 3:16" });
    const text = snapshotItem("text", "Accueil", frame);
    expect(moveProgramItem([verse, text], text.id, -1)).toEqual([text, verse]);
    expect(moveProgramItem([verse, text], verse.id, -1)).toEqual([verse, text]);
  });
  it("prevents removing an imported background referenced by a program or current projection", () => {
    const program = { name: "Culte", items: [snapshotItem("text", "Accueil", frame)] };
    expect(mediaInUse("custom-test", program, "bs-004")).toBe(true);
    expect(mediaInUse("custom-active", program, "custom-active")).toBe(true);
    expect(mediaInUse("custom-unused", program, "bs-004")).toBe(false);
  });
  it("preserves the precise Bible source for navigation after playing a scheduled verse", () => {
    const source = { book: 43, chapter: 3, verse: 16, tr: "s21" };
    expect(snapshotItem("verse", "Jean 3:16", frame, source).source).toEqual(source);
  });
  it("never schedules blackout or backdrop-only commands with a content item", () => {
    const item = snapshotItem("text", "Accueil", { ...frame, blackout: true, clearText: true });
    expect(item.frame.blackout).toBe(false);
    expect(item.frame.clearText).toBe(false);
  });
});
