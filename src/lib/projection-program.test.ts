import { describe, expect, it } from "vitest";
import { DEFAULT_PROJECTION_SETTINGS } from "./projection";
import {
  mediaInUse,
  moveProgramItem,
  resolveProgramFrame,
  snapshotItem,
  updateProgramPresentation,
  upsertProgramItem,
} from "./projection-program";
import { projectionFrameSchema } from "./projection-sync";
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
  it("saves a verse's individual font and color under its stable ID without changing other slides", () => {
    const verse = snapshotItem("verse", "Jean 3:16", frame, {
      tr: "s21",
      book: 43,
      chapter: 3,
      verse: 16,
    });
    const other = snapshotItem("text", "Accueil", frame);
    const edited = {
      ...verse,
      frame: {
        ...verse.frame,
        settings: {
          ...verse.frame.settings,
          font: "montserrat" as const,
          textColor: "#fff176",
          blur: 6,
        },
      },
    };
    const next = upsertProgramItem({ name: "Culte", items: [verse, other] }, edited);
    expect(next.items).toHaveLength(2);
    expect(next.items[0]?.id).toBe(verse.id);
    expect(next.items[0]?.source).toEqual({ tr: "s21", book: 43, chapter: 3, verse: 16 });
    expect(next.items[0]?.frame.settings.font).toBe("montserrat");
    expect(next.items[0]?.frame.settings.textColor).toBe("#fff176");
    expect(next.items[0]?.frame.settings.blur).toBe(6);
    expect(next.items[1]).toBe(other);
  });
  it("appends a separately prepared verse without mutating the current program item", () => {
    const live = snapshotItem("verse", "Jean 3:16", frame, {
      tr: "s21",
      book: 43,
      chapter: 3,
      verse: 16,
    });
    const prepared = snapshotItem(
      "verse",
      "Psaumes 23:1",
      { ...frame, settings: { ...frame.settings, font: "garamond" } },
      { tr: "lsg", book: 19, chapter: 23, verse: 1 },
    );
    const next = upsertProgramItem({ name: "Culte", items: [live] }, prepared);
    expect(next.items[0]).toBe(live);
    expect(next.items[1]?.source).toEqual({ tr: "lsg", book: 19, chapter: 23, verse: 1 });
    expect(next.items[1]?.frame.settings.font).toBe("garamond");
  });
  it("updates only the active item's backdrop and text color without changing its content", () => {
    const active = snapshotItem("text", "Rythme cardiaque", { ...frame, text: "Rythme cardiaque" });
    const other = snapshotItem("text", "Annonces", frame);
    const next = updateProgramPresentation({ name: "Culte", items: [active, other] }, active.id, {
      ...DEFAULT_PROJECTION_SETTINGS,
      bgId: "solid-black",
      bgUrl: "",
      textColor: "#fff176",
      blur: 4,
    });
    const updated = next.items.find((item) => item.id === active.id);
    expect(updated?.frame.text).toBe("Rythme cardiaque");
    expect(updated?.frame.settings.bgId).toBe("solid-black");
    expect(updated?.frame.settings.textColor).toBe("#fff176");
    expect(updated?.frame.settings.blur).toBe(4);
    expect(next.items.find((item) => item.id === other.id)).toBe(other);
  });
  it("transmits chosen text colors while accepting previously saved frames without a color", () => {
    expect(
      projectionFrameSchema.parse({
        ...frame,
        settings: { ...frame.settings, textColor: "#f5c542" },
      }).settings.textColor,
    ).toBe("#f5c542");
    expect(projectionFrameSchema.safeParse(frame).success).toBe(true);
    expect(
      projectionFrameSchema.safeParse({
        ...frame,
        settings: { ...frame.settings, textColor: "url(unsafe)" },
      }).success,
    ).toBe(false);
  });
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
describe("Paragraphe d'un livre projeté", () => {
  it("becomes a free-text item signed with its source, cut on a word to fit the screen", async () => {
    const { PASSAGE_PROJECTION_MAX, passageProgramItem } = await import("./projection-program");
    const source = "Les Généraux de Dieu · Chapitre 2 — Roberts Liardon";
    const short = passageProgramItem("Ils sont  allés.", source, { ...DEFAULT_PROJECTION_SETTINGS, secondTr: "kjv" });
    expect(short.kind).toBe("text");
    expect(short.source).toBeUndefined();
    expect(short.frame.text).toBe("Ils sont allés.");
    expect(short.frame.reference).toBe(source);
    expect(short.frame.settings.secondTr).toBe("");
    const long = passageProgramItem("parole ".repeat(400), source, DEFAULT_PROJECTION_SETTINGS);
    expect(long.frame.text.length).toBeLessThanOrEqual(PASSAGE_PROJECTION_MAX);
    expect(long.frame.text.endsWith("parole…")).toBe(true);
  });
});
