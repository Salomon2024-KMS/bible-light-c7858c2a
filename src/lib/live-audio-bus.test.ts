import { describe, expect, it } from "vitest";
import { clampVolume, MUSIC_DEFAULT_VOLUME, wrapIndex } from "./live-audio-bus";

describe("background music volume", () => {
  it("starts low so it stays under the preacher's voice", () => {
    expect(MUSIC_DEFAULT_VOLUME).toBeLessThanOrEqual(0.3);
    expect(MUSIC_DEFAULT_VOLUME).toBeGreaterThan(0);
  });
  it("can be lowered to silence and raised to full, never beyond", () => {
    expect(clampVolume(0)).toBe(0);
    expect(clampVolume(0.8)).toBe(0.8);
    expect(clampVolume(3)).toBe(1);
    expect(clampVolume(-1)).toBe(0);
    expect(clampVolume(Number.NaN)).toBe(0);
  });
});

describe("music list", () => {
  it("never ends: the last title is followed by the first, and the first is preceded by the last", () => {
    expect(wrapIndex(0, 1, 3)).toBe(1);
    expect(wrapIndex(2, 1, 3)).toBe(0);
    expect(wrapIndex(0, -1, 3)).toBe(2);
    expect(wrapIndex(0, 1, 0)).toBe(-1);
  });
});
