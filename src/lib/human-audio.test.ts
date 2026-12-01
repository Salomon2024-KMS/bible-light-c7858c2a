import { describe, expect, it } from "vitest";
import {
  clampAudioVolume,
  computeBackgroundMusicVolume,
  DEFAULT_MUSIC_DUCK_VOLUME,
  formatAudioTime,
  getHumanAudioUrl,
  hasHumanAudio,
} from "./human-audio";

describe("human Bible audio resolver", () => {
  it("resolves verified MP3 URLs for French, English and Swahili chapters", () => {
    expect(getHumanAudioUrl("fr", 43, 1)).toBe("https://www.wordproaudio.net/bibles/app/audio/7/43/1.mp3");
    expect(getHumanAudioUrl("fr-FR", 1, 1)).toBe("https://www.wordproaudio.net/bibles/app/audio/7/1/1.mp3");
    expect(getHumanAudioUrl("en", 66, 22)).toBe("https://www.wordproaudio.net/bibles/app/audio/1/66/22.mp3");
    expect(getHumanAudioUrl("sw", 19, 23)).toBe("https://www.wordproaudio.net/bibles/app/audio/5/19/23.mp3");
  });

  it("returns null for unsupported languages or out-of-range book/chapter values", () => {
    expect(hasHumanAudio("ln")).toBe(false);
    expect(getHumanAudioUrl("ln", 43, 1)).toBeNull();
    expect(getHumanAudioUrl("fr", 0, 1)).toBeNull();
    expect(getHumanAudioUrl("fr", -1, 1)).toBeNull();
    expect(getHumanAudioUrl("fr", 67, 1)).toBeNull();
    expect(getHumanAudioUrl("fr", 1, 0)).toBeNull();
    expect(getHumanAudioUrl("fr", 1, 151)).toBeNull();
    expect(getHumanAudioUrl("fr", Number.NaN, 1)).toBeNull();
  });

  it("softens loud background music when paired with human voice, while preserving quiet custom levels", () => {
    expect(computeBackgroundMusicVolume(0.6, true)).toBe(DEFAULT_MUSIC_DUCK_VOLUME);
    expect(computeBackgroundMusicVolume(0.2, true)).toBe(0.2);
    expect(computeBackgroundMusicVolume(0.6, false)).toBe(0.6);
    expect(clampAudioVolume(-0.5)).toBe(0);
    expect(clampAudioVolume(1.8)).toBe(1);
  });

  it("formats playback duration cleanly", () => {
    expect(formatAudioTime(0)).toBe("0:00");
    expect(formatAudioTime(65)).toBe("1:05");
    expect(formatAudioTime(3661)).toBe("1:01:01");
    expect(formatAudioTime(-5)).toBe("0:00");
  });
});