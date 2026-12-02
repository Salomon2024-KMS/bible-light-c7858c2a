import { act, cleanup, renderHook } from "@testing-library/react";
import { afterEach, beforeEach, describe, expect, it, vi } from "vitest";
import { useHumanBibleAudio } from "./useHumanBibleAudio";
import { playTrack, setVolume, stopMeditation, togglePlay, useMeditation } from "@/lib/meditation-audio";

class TestAudio extends EventTarget {
  static instances: TestAudio[] = [];
  src = "";
  preload = "none";
  currentTime = 0;
  duration = 200;
  volume = 1;
  playbackRate = 1;
  paused = true;
  loop = false;
  constructor() { super(); TestAudio.instances.push(this); }
  play = vi.fn(async () => { this.paused = false; this.dispatchEvent(new Event("playing")); });
  pause = vi.fn(() => { this.paused = true; this.dispatchEvent(new Event("pause")); });
  load() {}
  removeAttribute() { this.src = ""; }
}

const options = { lang: "fr", book: 43, chapter: 1, title: "Jean 1", onChapterEnd: () => ({ b: 43, c: 2 }) };

beforeEach(() => {
  vi.useFakeTimers();
  vi.stubGlobal("Audio", TestAudio);
  localStorage.clear();
});
afterEach(() => {
  cleanup();
  stopMeditation();
  vi.clearAllTimers();
  vi.useRealTimers();
  vi.unstubAllGlobals();
});

describe("independent human voice and music", () => {
  it("plays both channels and pauses voice without stopping music", () => {
    const { result } = renderHook(() => ({ voice: useHumanBibleAudio(options), music: useMeditation() }));
    act(() => { playTrack("adoration", "Adoration"); result.current.voice.play(); });
    expect(result.current.voice.playing).toBe(true);
    expect(result.current.music.playing).toBe(true);
    act(() => result.current.voice.pause());
    expect(result.current.voice.playing).toBe(false);
    expect(result.current.music.playing).toBe(true);
  });

  it("pauses music without stopping voice", () => {
    const { result } = renderHook(() => ({ voice: useHumanBibleAudio(options), music: useMeditation() }));
    act(() => { playTrack("adoration", "Adoration"); result.current.voice.play(); });
    act(() => togglePlay());
    expect(result.current.music.playing).toBe(false);
    expect(result.current.voice.playing).toBe(true);
  });

  it("keeps separate volumes, including muting either channel", () => {
    const { result } = renderHook(() => ({ voice: useHumanBibleAudio(options), music: useMeditation() }));
    act(() => { playTrack("adoration", "Adoration"); result.current.voice.play(); setVolume(0.25); result.current.voice.setVolume(0); });
    expect(result.current.voice.volume).toBe(0);
    expect(result.current.music.volume).toBe(0.25);
    act(() => { setVolume(0); result.current.voice.setVolume(0.8); });
    expect(result.current.voice.volume).toBe(0.8);
    expect(result.current.music.volume).toBe(0);
  });

  it("continues only into the explicitly expected chapter", () => {
    const { result, rerender } = renderHook((props) => useHumanBibleAudio(props), { initialProps: options });
    act(() => result.current.play());
    const audio = TestAudio.instances.at(-1);
    if (!audio) throw new Error("Voice channel missing");
    act(() => audio.dispatchEvent(new Event("ended")));
    rerender({ ...options, chapter: 2 });
    expect(result.current.playing).toBe(true);
    expect(audio.src).toContain("/43/2.mp3");
    act(() => audio.dispatchEvent(new Event("ended")));
    rerender({ ...options, chapter: 4 });
    expect(result.current.playing).toBe(false);
  });

  it("explicit pause cancels automatic continuation", () => {
    const { result, rerender } = renderHook((props) => useHumanBibleAudio(props), { initialProps: options });
    act(() => result.current.play());
    const audio = TestAudio.instances.at(-1);
    if (!audio) throw new Error("Voice channel missing");
    act(() => { audio.dispatchEvent(new Event("ended")); result.current.pause(); });
    rerender({ ...options, chapter: 2 });
    expect(result.current.playing).toBe(false);
    expect(audio.play).toHaveBeenCalledTimes(1);
  });

  it("sleep timer pauses only voice, even without timeupdate events", () => {
    const { result } = renderHook(() => ({ voice: useHumanBibleAudio(options), music: useMeditation() }));
    act(() => { playTrack("adoration", "Adoration"); result.current.voice.play(); result.current.voice.setSleep(10); });
    act(() => vi.advanceTimersByTime(600_000));
    expect(result.current.voice.playing).toBe(false);
    expect(result.current.voice.sleepAt).toBeNull();
    expect(result.current.music.playing).toBe(true);
  });
});