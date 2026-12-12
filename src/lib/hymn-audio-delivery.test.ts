import { describe, expect, it, vi } from "vitest";
import { deliverHymnAudio, HYMN_AUDIO_BASE, hymnPlaybackSource } from "./hymn-audio-delivery";

const file = "1VIROrGqEW52GcAUGskSuEPE9xdtQjopN.m4a";

describe("published hymn audio delivery", () => {
  it("uses the running web app for playback, including its preview", () => {
    expect(hymnPlaybackSource(HYMN_AUDIO_BASE + file, false)).toBe(`/api/public/hymn-audio/${file}`);
  });

  it("keeps the hosted playback address in installed applications", () => {
    expect(hymnPlaybackSource(HYMN_AUDIO_BASE + file, true)).toBe(HYMN_AUDIO_BASE + file);
  });

  it("leaves existing audio sources unchanged", () => {
    const src = "https://storage.example/existing-audio.m4a";
    expect(hymnPlaybackSource(src, false)).toBe(src);
  });

  it("opens only recordings associated with a published text, with a short-lived link", async () => {
    const isPublished = vi.fn().mockResolvedValue(true);
    const sign = vi.fn().mockResolvedValue("https://storage.example/audio");
    const response = await deliverHymnAudio(file, { isPublished, sign });
    expect(isPublished).toHaveBeenCalledWith(HYMN_AUDIO_BASE + file);
    expect(sign).toHaveBeenCalledWith(`drive-20261212/${file}`, 60);
    expect(response.status).toBe(302);
    expect(response.headers.get("Location")).toBe("https://storage.example/audio");
    expect(response.headers.get("Cache-Control")).toBe("no-store");
  });

  it("never signs an unpublished or unassociated recording", async () => {
    const sign = vi.fn();
    const response = await deliverHymnAudio(file, { isPublished: async () => false, sign });
    expect(response.status).toBe(404);
    expect(sign).not.toHaveBeenCalled();
  });

  it.each(["../../private.mp3", "secret.wav", "a/b.m4a", "1VIROrGqEW52GcAUGskSuEPE9xdtQjopN.m4a?x=1"])("rejects invalid filenames: %s", async (input) => {
    const isPublished = vi.fn();
    const sign = vi.fn();
    expect((await deliverHymnAudio(input, { isPublished, sign })).status).toBe(404);
    expect(isPublished).not.toHaveBeenCalled();
    expect(sign).not.toHaveBeenCalled();
  });

  it("reports unavailable storage without redirecting", async () => {
    const response = await deliverHymnAudio(file, { isPublished: async () => true, sign: async () => null });
    expect(response.status).toBe(503);
    expect(response.headers.get("Location")).toBeNull();
  });
});