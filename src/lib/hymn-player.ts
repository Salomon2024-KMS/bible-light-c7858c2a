import { useSyncExternalStore } from "react";
import { hymnPlaybackSource } from "@/lib/hymn-audio-delivery";
import { isBundledApp } from "@/lib/mobile-app";
import { claimMusicChannel, ownsMusicChannel, registerMusicChannel, releaseMusicChannel } from "@/lib/music-channel";

/** Global hymn player: one audio element shared by every page, so music keeps playing during navigation and in the background. */
export type HymnState = { src: string | null; title: string; album: string; status: "idle" | "loading" | "playing" | "paused" | "error"; cur: number; dur: number };
let state: HymnState = { src: null, title: "", album: "", status: "idle", cur: 0, dur: 0 };
const subs = new Set<() => void>();
let audio: HTMLAudioElement | null = null;
const set = (p: Partial<HymnState>) => { state = { ...state, ...p }; subs.forEach((f) => f()); syncSession(); };

function syncSession() {
  if (!ownsMusicChannel("hymn") || typeof navigator === "undefined" || !("mediaSession" in navigator)) return;
  const ms = navigator.mediaSession;
  if (state.status === "playing") ms.playbackState = "playing";
  else if (state.status === "paused" || state.status === "loading") ms.playbackState = "paused";
  if (state.dur > 0 && ms.setPositionState) { try { ms.setPositionState({ duration: state.dur, position: Math.min(state.cur, state.dur), playbackRate: 1 }); } catch { /* ignore */ } }
}

function claimSession() {
  if (!("mediaSession" in navigator)) return;
  const ms = navigator.mediaSession;
  ms.metadata = new MediaMetadata({ title: state.title, artist: "Bible Light", album: state.album, artwork: [{ src: "/icon-512.png", sizes: "512x512", type: "image/png" }] });
  const h = (a: MediaSessionAction, fn: MediaSessionActionHandler | null) => { try { ms.setActionHandler(a, fn); } catch { /* unsupported */ } };
  h("play", () => resume()); h("pause", () => pause()); h("stop", () => stop());
  h("seekto", (d) => { if (audio && d.seekTime != null) audio.currentTime = d.seekTime; });
  h("seekbackward", () => { if (audio) audio.currentTime = Math.max(0, audio.currentTime - 10); });
  h("seekforward", () => { if (audio) audio.currentTime += 10; });
}

function ensureAudio(): HTMLAudioElement {
  if (audio) return audio;
  const a = new Audio(); a.preload = "auto";
  a.addEventListener("playing", () => { if (!ownsMusicChannel("hymn")) { a.pause(); return; } set({ status: "playing" }); });
  a.addEventListener("pause", () => { if (state.status !== "idle") set({ status: "paused" }); });
  a.addEventListener("waiting", () => { if (ownsMusicChannel("hymn")) set({ status: "loading" }); });
  a.addEventListener("ended", () => set({ status: "idle", cur: 0 }));
  a.addEventListener("timeupdate", () => set({ cur: a.currentTime, dur: Number.isFinite(a.duration) ? a.duration : 0 }));
  a.addEventListener("error", () => { if (a.getAttribute("src")) set({ status: "error" }); });
  audio = a; return a;
}

export async function playHymn(src: string, title: string, album: string): Promise<void> {
  const claim = claimMusicChannel("hymn");
  const a = ensureAudio();
  if (state.src !== src) { a.src = hymnPlaybackSource(src, isBundledApp); set({ src, title, album, cur: 0, dur: 0 }); }
  set({ status: "loading" });
  await claim.ready;
  if (!claim.current()) return;
  claimSession();
  try { await a.play(); } catch { if (claim.current()) { set({ status: "error" }); throw new Error("play failed"); } }
}
export function resume() { if (audio && state.src) void playHymn(state.src, state.title, state.album).catch(() => {}); }
export function pause() { audio?.pause(); }
export function seek(t: number) { if (audio) audio.currentTime = t; }
export function stop() {
  const owned = ownsMusicChannel("hymn");
  releaseMusicChannel("hymn");
  if (audio) { audio.pause(); audio.removeAttribute("src"); audio.load(); }
  set({ src: null, title: "", album: "", status: "idle", cur: 0, dur: 0 });
  if (owned && "mediaSession" in navigator) { navigator.mediaSession.playbackState = "none"; navigator.mediaSession.metadata = null; }
}
registerMusicChannel("hymn", stop);
const server: HymnState = state;
export function useHymnPlayer(): HymnState {
  return useSyncExternalStore((f) => { subs.add(f); return () => subs.delete(f); }, () => state, () => server);
}
