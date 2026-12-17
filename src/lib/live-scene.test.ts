import { describe, expect, it } from "vitest";
import { EMPTY_LIVE_SCENE, liveSceneFrame, liveScreenScene, prepareLiveVisual, resolveLiveScene, takeLiveScene, type LiveScene } from "./live-scene";

const verse: LiveScene = {
  ...EMPTY_LIVE_SCENE,
  kind: "lower",
  text: "Car Dieu a tant aimé le monde",
  reference: "Jean 3:16",
  translation: "LSG",
};

describe("live control room", () => {
  it("shows a prepared verse even with the camera off, never the standby title", () => {
    const prepared = prepareLiveVisual(EMPTY_LIVE_SCENE, { text: verse.text });
    const standby = { ...EMPTY_LIVE_SCENE, kind: "slide" as const, text: "Réunion précédente" };
    expect(liveScreenScene(prepared, false, standby, true).text).toBe(verse.text);
    expect(liveScreenScene(EMPTY_LIVE_SCENE, false, standby).text).toBe("Réunion précédente");
  });
  it("activates the visual for a background or colour edit without changing Program", () => {
    const prepared = prepareLiveVisual(EMPTY_LIVE_SCENE, { settings: { ...EMPTY_LIVE_SCENE.settings, bgId: "solid-blue" } });
    expect(prepared.kind).toBe("slide");
    expect(liveSceneFrame(prepared).settings.bgId).toBe("solid-blue");
    expect(EMPTY_LIVE_SCENE.kind).toBe("camera");
  });
  it.each(["fade", "cut"] as const)("sends the prepared visual only on %s and allows camera return", (transition) => {
    const prepared = prepareLiveVisual(EMPTY_LIVE_SCENE, { text: verse.text });
    const program = takeLiveScene(prepared, { scene: EMPTY_LIVE_SCENE, version: 0 }, transition);
    const changed = prepareLiveVisual(prepared, { text: "Suivant" });
    expect(program.scene.text).toBe(verse.text);
    expect(program.transition).toBe(transition);
    expect(changed.text).toBe("Suivant");
    const returned = takeLiveScene({ ...program.scene, kind: "camera" }, program, "fade");
    expect(liveSceneFrame(returned.scene).clearText).toBe(true);
  });
  it("keeps the direct unchanged while the preview is edited", () => {
    const program = takeLiveScene(verse, { scene: EMPTY_LIVE_SCENE, version: 0 }, "fade");
    const editedPreview = { ...verse, text: "Texte suivant", settings: { ...verse.settings, fontSize: 80 } };
    expect(editedPreview.text).toBe("Texte suivant");
    expect(program.scene.text).toBe("Car Dieu a tant aimé le monde");
    expect(program.scene.settings.fontSize).toBe(verse.settings.fontSize);
    expect(program.version).toBe(1);
  });

  it("shows the camera only when the camera scene goes live", () => {
    expect(liveSceneFrame({ ...verse, kind: "camera" }).clearText).toBe(true);
  });

  it("draws a lower third on a transparent background over the camera", () => {
    const frame = liveSceneFrame(verse);
    expect(frame.settings.bgId).toBe("transparent");
    expect(frame.settings.layout).toBe("lower-third");
    expect(frame.clearText).toBe(false);
  });

  it("keeps both Bible versions and the chosen backdrop in a full screen visual", () => {
    const frame = liveSceneFrame({ ...verse, kind: "slide", secondText: "For God so loved the world", secondTranslation: "KJV",
      settings: { ...verse.settings, bgId: "bs-004", secondTr: "kjv", layout: "lower-third" } });
    expect(frame.secondText).toBe("For God so loved the world");
    expect(frame.secondTranslation).toBe("KJV");
    expect(frame.settings.bgId).toBe("bs-004");
    expect(frame.settings.secondTr).toBe("kjv");
    expect(frame.settings.layout).toBe("full");
  });

  it("uses the meeting visual when the camera is disabled without changing the program", () => {
    const standby = { ...EMPTY_LIVE_SCENE, text: "Culte en direct" };
    expect(resolveLiveScene(verse, false, standby)).toEqual({ ...standby, kind: "slide" });
    expect(resolveLiveScene(verse, true, standby)).toBe(verse);
    expect(verse.kind).toBe("lower");
  });

  it("does not replace a full-screen verse when the camera is disabled", () => {
    const slide = { ...verse, kind: "slide" as const };
    expect(resolveLiveScene(slide, false, EMPTY_LIVE_SCENE)).toBe(slide);
  });
});

describe("inserted video with camera off", () => {
  it("keeps the inserted video over the meeting visual", async () => {
    const { resolveLiveScene, EMPTY_LIVE_SCENE } = await import("./live-scene");
    const scene = { ...EMPTY_LIVE_SCENE, video: "full" as const };
    expect(resolveLiveScene(scene, false, { ...EMPTY_LIVE_SCENE, kind: "slide" }).video).toBe("full");
  });
});
