import { describe, expect, it } from "vitest";
import { defaultStandby, standbyForTitle, standbyForStorage, standbySchema } from "./live-standby";
import { resolveLiveScene, EMPTY_LIVE_SCENE } from "./live-scene";

describe("operator camera-off visual", () => {
  it("starts with the saved room title instead of a generic service title", () => {
    expect(defaultStandby("Le vainqueur à la croix").scene.text).toBe("Le vainqueur à la croix");
  });
  it("follows room renames without losing the selected background", () => {
    const value = defaultStandby("Ancien titre");
    value.scene.settings = { ...value.scene.settings, bgId: "bs-004", bgUrl: "https://example.org/image.webp" };
    const renamed = standbyForTitle(value, "Le vainqueur à la croix");
    expect(renamed.scene.text).toBe("Le vainqueur à la croix");
    expect(renamed.scene.settings.bgId).toBe("bs-004");
  });
  it("retains independently edited text on restoration", () => {
    const value = { ...defaultStandby("Mon message"), followsTitle: false };
    expect(standbyForTitle(value, "Nom de salle").scene.text).toBe("Mon message");
  });
  it("persists imported image references, never temporary URLs or image bytes", () => {
    const value = defaultStandby("Mon thème");
    value.scene.settings = { ...value.scene.settings, bgId: "custom-123", bgUrl: "data:image/webp;base64,AAA" };
    value.scene.poster = true;
    const saved = standbyForStorage(value.scene, true, "owner/room/123.webp");
    const restored = standbySchema.parse(JSON.parse(JSON.stringify(saved)));
    expect(restored.imagePath).toBe("owner/room/123.webp");
    expect(restored.scene.settings.bgUrl).toBe("");
    expect(restored.scene.poster).toBe(true);
    expect(() => standbyForStorage(value.scene, true)).toThrow("Missing stored image");
  });
  it("immediately uses the personalized visual on camera off and restores the camera scene on camera on", () => {
    const value = defaultStandby("Le vainqueur à la croix");
    value.scene.settings = { ...value.scene.settings, bgId: "bs-004" };
    expect(resolveLiveScene(EMPTY_LIVE_SCENE, false, value.scene).text).toBe("Le vainqueur à la croix");
    expect(resolveLiveScene(EMPTY_LIVE_SCENE, false, value.scene).settings.bgId).toBe("bs-004");
    expect(resolveLiveScene(EMPTY_LIVE_SCENE, true, value.scene)).toBe(EMPTY_LIVE_SCENE);
  });
});