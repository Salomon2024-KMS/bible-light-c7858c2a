import { act, cleanup, renderHook } from "@testing-library/react";
import { afterEach, beforeEach, describe, expect, it, vi } from "vitest";
import { pause, playHymn, resume, stop, useHymnPlayer } from "./hymn-player";
import { playTrack, stopMeditation, togglePlay, useMeditation } from "./meditation-audio";
import { claimMusicChannel, registerMusicChannel, useMusicChannel } from "./music-channel";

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
  getAttribute() { return this.src || null; }
}

const players = () => renderHook(() => ({ hymn: useHymnPlayer(), meditation: useMeditation(), channel: useMusicChannel() }));
beforeEach(() => { vi.useFakeTimers(); vi.stubGlobal("Audio", TestAudio); });
afterEach(() => { cleanup(); stop(); stopMeditation(); vi.clearAllTimers(); vi.useRealTimers(); vi.unstubAllGlobals(); });

describe("exclusive music", () => {
  it("starting a hymn stops meditation and removes its selected track", async () => {
    const { result } = players();
    act(() => playTrack("adoration", "Adoration"));
    expect(result.current.meditation.playing).toBe(true);
    await act(() => playHymn("/hymn.mp3", "Cantique", "GAEL"));
    expect(result.current.meditation.trackId).toBeNull();
    expect(result.current.meditation.playing).toBe(false);
    expect(result.current.hymn.status).toBe("playing");
    expect(result.current.channel).toBe("hymn");
    expect(TestAudio.instances.filter((a) => !a.paused)).toHaveLength(1);
  });
  it("starting meditation stops a paused hymn and leaves no hymn player", async () => {
    const { result } = players();
    await act(() => playHymn("/hymn.mp3", "Cantique", "GAEL"));
    act(pause);
    act(() => playTrack("adoration", "Adoration"));
    expect(result.current.hymn.src).toBeNull();
    expect(result.current.hymn.status).toBe("idle");
    expect(result.current.meditation.playing).toBe(true);
    expect(result.current.channel).toBe("meditation");
    expect(TestAudio.instances.filter((a) => !a.paused)).toHaveLength(1);
  });
  it("resume uses the same ownership rule and interrupted music never resumes automatically", async () => {
    const { result } = players();
    act(() => playTrack("adoration", "Adoration"));
    act(togglePlay);
    await act(() => playHymn("/hymn.mp3", "Cantique", "GAEL"));
    act(pause);
    await act(async () => { resume(); await Promise.resolve(); });
    expect(result.current.hymn.status).toBe("playing");
    expect(result.current.meditation.trackId).toBeNull();
    act(stop);
    expect(result.current.channel).toBeNull();
    expect(result.current.meditation.playing).toBe(false);
  });
  it("the last selection wins even before pending hymn playback starts", async () => {
    const { result } = players();
    await act(async () => {
      const pending = playHymn("/hymn.mp3", "Cantique", "GAEL");
      playTrack("adoration", "Adoration");
      await pending;
    });
    expect(result.current.hymn.src).toBeNull();
    expect(result.current.meditation.playing).toBe(true);
    expect(result.current.channel).toBe("meditation");
    expect(TestAudio.instances.filter((a) => !a.paused)).toHaveLength(1);
  });
  it("late playing events cannot restart the interrupted engine", async () => {
    const { result } = players();
    act(() => playTrack("adoration", "Adoration"));
    const old = TestAudio.instances.find((a) => !a.paused);
    if (!old) throw new Error("Missing meditation audio");
    await act(() => playHymn("/hymn.mp3", "Cantique", "GAEL"));
    act(() => { old.paused = false; old.dispatchEvent(new Event("playing")); });
    expect(old.paused).toBe(true);
    expect(result.current.meditation.trackId).toBeNull();
    expect(result.current.channel).toBe("hymn");
  });
  it("invalidates previous attempts, including repeated requests on the same channel", () => {
    const first = claimMusicChannel("hymn");
    const second = claimMusicChannel("hymn");
    expect(first.current()).toBe(false);
    expect(second.current()).toBe(true);
    claimMusicChannel("meditation");
    expect(second.current()).toBe(false);
  });
  it("waits for asynchronous meditation shutdown before playing a hymn", async () => {
    const { result } = players();
    let finish: (() => void) | undefined;
    const stopped = new Promise<void>((resolve) => { finish = resolve; });
    registerMusicChannel("meditation", () => { stopMeditation(); return stopped; });
    try {
      act(() => playTrack("adoration", "Adoration"));
      let pending: Promise<void> | undefined;
      act(() => { pending = playHymn("/hymn.mp3", "Cantique", "GAEL"); });
      expect(result.current.hymn.status).toBe("loading");
      expect(result.current.meditation.trackId).toBeNull();
      expect(TestAudio.instances.filter((a) => !a.paused)).toHaveLength(0);
      await act(async () => { finish?.(); await pending; });
      expect(result.current.hymn.status).toBe("playing");
      expect(TestAudio.instances.filter((a) => !a.paused)).toHaveLength(1);
    } finally {
      registerMusicChannel("meditation", stopMeditation);
    }
  });
});