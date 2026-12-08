import { describe, expect, it } from "vitest";
import { EMPTY_LIVE_SCENE, liveSceneFrame, takeLiveScene, type LiveScene } from "./live-scene";

const verse: LiveScene = {
  ...EMPTY_LIVE_SCENE,
  kind: "lower",
  text: "Car Dieu a tant aimé le monde",
  reference: "Jean 3:16",
  translation: "LSG",
};

describe("live control room", () => {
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
});
