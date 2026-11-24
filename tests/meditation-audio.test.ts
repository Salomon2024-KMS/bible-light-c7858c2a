import { afterEach, describe, expect, mock, test } from "bun:test";

let linkRequests = 0;
let currentAudio: FakeAudio | undefined;
class FakeAudio extends EventTarget {
  preload = "";
  loop = false;
  volume = 0;
  paused = true;
  src = "";
  currentTime = 0;
  duration = 300;
  error: { code: number } | null = null;
  constructor() { super(); currentAudio = this; }
  play() { this.paused = false; return Promise.resolve(); }
  pause() { this.paused = true; this.dispatchEvent(new Event("pause")); }
  load() {}
  removeAttribute() { this.src = ""; }
  fail(code: number) { this.error = { code }; this.paused = true; this.dispatchEvent(new Event("error")); }
}
mock.module("react", () => ({ useSyncExternalStore: (_subscribe: unknown, getSnapshot: () => unknown) => getSnapshot() }));
mock.module("../src/lib/meditation-admin.functions", () => ({
  getMeditationAudioUrl: async () => ({ url: `https://example.test/audio?attempt=${++linkRequests}` }),
}));
Object.assign(globalThis, { Audio: FakeAudio, navigator: {}, setInterval: () => 0 });
const player = await import("../src/lib/meditation-audio");
player.setMeditationUnlimited(true);
player.applyTrackRows([{ id: "private", title: "Private track", artist: "BIBLE LIGHT", url: "storage:broken.mp3", minutes: 60, sort: 0, active: true, builtin: false }]);
const flush = () => new Promise((resolve) => setTimeout(resolve, 0));
function audio() {
  if (!currentAudio) throw new Error("Audio was not created");
  return currentAudio;
}
afterEach(() => { player.stopMeditation(); linkRequests = 0; });

describe("private meditation error recovery", () => {
  test("corrupt audio stops loading without requesting another link", async () => {
    player.playTrack("private", "Private track"); await flush();
    audio().fail(3); await flush();
    expect(linkRequests).toBe(1);
    expect(player.useMeditation()).toMatchObject({ loading: false, playing: false });
  });
  for (const code of [2, 4]) {
    test(`persistent error ${code} retries once then stops`, async () => {
      player.playTrack("private", "Private track"); await flush();
      audio().fail(code); await flush();
      expect(linkRequests).toBe(2);
      audio().fail(code); await flush();
      audio().fail(code); await flush();
      expect(linkRequests).toBe(2);
      expect(player.useMeditation()).toMatchObject({ loading: false, playing: false });
    });
  }
  test("a refreshed link restores the position once and continues playing", async () => {
    player.playTrack("private", "Private track"); await flush();
    audio().currentTime = 125;
    audio().fail(2); await flush();
    audio().currentTime = 0;
    audio().dispatchEvent(new Event("loadedmetadata"));
    audio().dispatchEvent(new Event("playing"));
    expect(audio().currentTime).toBe(125);
    expect(player.useMeditation()).toMatchObject({ playing: true, loading: false });
    audio().currentTime = 150;
    audio().dispatchEvent(new Event("loadedmetadata"));
    expect(audio().currentTime).toBe(150);
  });
  test("switching tracks clears a pending recovery seek", async () => {
    player.playTrack("private", "Private track"); await flush();
    audio().currentTime = 125; audio().fail(2); await flush();
    player.playTrack("adoration", "Adoration");
    audio().currentTime = 0; audio().dispatchEvent(new Event("loadedmetadata"));
    expect(audio().currentTime).toBe(0);
  });
  test("an explicit user retry gets a new recovery budget", async () => {
    player.playTrack("private", "Private track"); await flush();
    audio().fail(4); await flush(); audio().fail(4); await flush();
    player.playTrack("private", "Private track");
    audio().fail(4); await flush();
    expect(linkRequests).toBe(3);
    audio().fail(4); await flush();
    expect(linkRequests).toBe(3);
  });
});