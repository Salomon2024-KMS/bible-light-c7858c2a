/** Background meditation music: one persistent <audio> element shared by the whole app. */
import { useSyncExternalStore } from "react";
import { isMobileApp } from "@/lib/mobile-app";
import { meditationNative, nativeMeditation, type NativeAudioState } from "@/lib/meditation-native";
import adoration from "@/assets/audio/adoration-prophetique.mp3.asset.json";
import supplication from "@/assets/audio/supplication-consecration.mp3.asset.json";
import x0 from "@/assets/audio/xender/liziba.mp3.asset.json";
import x1 from "@/assets/audio/xender/mayi-ya-miso.mp3.asset.json";
import x2 from "@/assets/audio/xender/nkolo-yo-olingi-nga.mp3.asset.json";
import x3 from "@/assets/audio/xender/yonde-nioso.mp3.asset.json";
import x4 from "@/assets/audio/xender/shilo-nanga.mp3.asset.json";
import x5 from "@/assets/audio/xender/ekwueme.mp3.asset.json";
import x6 from "@/assets/audio/xender/pianiste-des-ames.mp3.asset.json";
import x7 from "@/assets/audio/xender/salela-nga.mp3.asset.json";
import x8 from "@/assets/audio/xender/prie-avec-moi.mp3.asset.json";
import x9 from "@/assets/audio/xender/prions-ensemble-1.mp3.asset.json";
import x10 from "@/assets/audio/xender/prions-ensemble-2.mp3.asset.json";
import x11 from "@/assets/audio/xender/prions-ensemble-4.mp3.asset.json";
import x12 from "@/assets/audio/xender/atmosphere-01.mp3.asset.json";
import x13 from "@/assets/audio/xender/atmosphere-02.mp3.asset.json";
import x14 from "@/assets/audio/xender/atmosphere-03.mp3.asset.json";
import x15 from "@/assets/audio/xender/atmosphere-06.mp3.asset.json";
import x16 from "@/assets/audio/xender/atmosphere-07.mp3.asset.json";
import x17 from "@/assets/audio/xender/atmosphere-09.mp3.asset.json";
import x18 from "@/assets/audio/xender/atmosphere-10.mp3.asset.json";
import x19 from "@/assets/audio/xender/atmosphere-12.mp3.asset.json";
import logo from "@/assets/bible-light-logo.png.asset.json";

const builtinTracks = [
  { id: "adoration", titleKey: "med.track.adoration", url: adoration.url, artist: "BIBLE LIGHT", minutes: 180 },
  { id: "supplication", titleKey: "med.track.supplication", url: supplication.url, artist: "BIBLE LIGHT", minutes: 180 },
  { id: "x-liziba", titleKey: "med.track.x.liziba", url: x0.url, artist: "BIBLE LIGHT", minutes: 7 },
  { id: "x-mayi-ya-miso", titleKey: "med.track.x.mayi-ya-miso", url: x1.url, artist: "BIBLE LIGHT", minutes: 5 },
  { id: "x-nkolo-yo-olingi-nga", titleKey: "med.track.x.nkolo-yo-olingi-nga", url: x2.url, artist: "BIBLE LIGHT", minutes: 6 },
  { id: "x-yonde-nioso", titleKey: "med.track.x.yonde-nioso", url: x3.url, artist: "BIBLE LIGHT", minutes: 7 },
  { id: "x-shilo-nanga", titleKey: "med.track.x.shilo-nanga", url: x4.url, artist: "BIBLE LIGHT", minutes: 7 },
  { id: "x-ekwueme", titleKey: "med.track.x.ekwueme", url: x5.url, artist: "BIBLE LIGHT", minutes: 7 },
  { id: "x-pianiste-des-ames", titleKey: "med.track.x.pianiste-des-ames", url: x6.url, artist: "BIBLE LIGHT", minutes: 15 },
  { id: "x-salela-nga", titleKey: "med.track.x.salela-nga", url: x7.url, artist: "BIBLE LIGHT", minutes: 24 },
  { id: "x-prie-avec-moi", titleKey: "med.track.x.prie-avec-moi", url: x8.url, artist: "BIBLE LIGHT", minutes: 32 },
  { id: "x-prions-ensemble-1", titleKey: "med.track.x.prions-ensemble-1", url: x9.url, artist: "BIBLE LIGHT", minutes: 17 },
  { id: "x-prions-ensemble-2", titleKey: "med.track.x.prions-ensemble-2", url: x10.url, artist: "BIBLE LIGHT", minutes: 21 },
  { id: "x-prions-ensemble-4", titleKey: "med.track.x.prions-ensemble-4", url: x11.url, artist: "BIBLE LIGHT", minutes: 11 },
  { id: "x-atmosphere-01", titleKey: "med.track.x.atmosphere-01", url: x12.url, artist: "BIBLE LIGHT", minutes: 29 },
  { id: "x-atmosphere-02", titleKey: "med.track.x.atmosphere-02", url: x13.url, artist: "BIBLE LIGHT", minutes: 30 },
  { id: "x-atmosphere-03", titleKey: "med.track.x.atmosphere-03", url: x14.url, artist: "BIBLE LIGHT", minutes: 31 },
  { id: "x-atmosphere-06", titleKey: "med.track.x.atmosphere-06", url: x15.url, artist: "BIBLE LIGHT", minutes: 23 },
  { id: "x-atmosphere-07", titleKey: "med.track.x.atmosphere-07", url: x16.url, artist: "BIBLE LIGHT", minutes: 29 },
  { id: "x-atmosphere-09", titleKey: "med.track.x.atmosphere-09", url: x17.url, artist: "BIBLE LIGHT", minutes: 30 },
  { id: "x-atmosphere-10", titleKey: "med.track.x.atmosphere-10", url: x18.url, artist: "BIBLE LIGHT", minutes: 28 },
  { id: "x-atmosphere-12", titleKey: "med.track.x.atmosphere-12", url: x19.url, artist: "BIBLE LIGHT", minutes: 20 },
] as const;

export type MeditationTrack = { id: string; titleKey?: string; title?: string; url: string; artist: string; minutes: number };
/** Live list: built-in tracks merged with admin overrides/additions from the `meditation_tracks` table. */
export let meditationTracks: MeditationTrack[] = builtinTracks.map((t) => ({ ...t }));
type TrackRow = { id: string; title: string; artist: string; url: string; minutes: number; sort: number; active: boolean; builtin: boolean };
export function applyTrackRows(rows: TrackRow[], hiddenIds: string[] = []) {
  const hide = new Set(hiddenIds);
  const byId = new Map(rows.map((r) => [r.id, r]));
  const base: (MeditationTrack & { sort: number })[] = builtinTracks.map((t, i) => {
    const r = byId.get(t.id);
    return { ...t, sort: r?.sort ?? i, title: r?.title || undefined, artist: r?.artist || t.artist, minutes: r?.minutes || t.minutes, hidden: hide.has(t.id) || (r ? !r.active : false) } as MeditationTrack & { sort: number; hidden: boolean };
  }).filter((t) => !(t as { hidden?: boolean }).hidden);
  const extra = rows.filter((r) => !r.builtin && r.active && r.url).map((r) => ({ id: r.id, title: r.title, url: r.url, artist: r.artist || "BIBLE LIGHT", minutes: r.minutes, sort: r.sort }));
  meditationTracks = [...base, ...extra].sort((a, b) => a.sort - b.sort);
  set({ version: state.version + 1 });
}
export const builtinTrackList = builtinTracks;

/** Free listeners get 1 h of continuous listening, renewed by watching an ad. Premium/staff are unlimited. */
export const FREE_LISTEN_MS = 60 * 60_000;
let unlimited = false;
let creditTimer: ReturnType<typeof setInterval> | null = null;
function creditUntil() {
  if (typeof sessionStorage === "undefined") return 0;
  return Number(sessionStorage.getItem("bl-med-credit") ?? 0);
}
export function setMeditationUnlimited(v: boolean) {
  unlimited = v;
  if (v && state.needsUnlock) set({ needsUnlock: false });
  if (nativeMeditation && state.trackId) void meditationNative.limits(nativeLimits()).catch(() => {});
}
export function grantListeningHour() {
  sessionStorage.setItem("bl-med-credit", String(Date.now() + FREE_LISTEN_MS));
  set({ needsUnlock: false, creditEndsAt: Date.now() + FREE_LISTEN_MS });
  if (state.trackId) playTrack(state.trackId, state.title);
}
function hasCredit() {
  if (unlimited) return true;
  let until = creditUntil();
  if (!until) { until = Date.now() + FREE_LISTEN_MS; sessionStorage.setItem("bl-med-credit", String(until)); }
  set({ creditEndsAt: until });
  return until > Date.now();
}
function watchCredit() {
  if (creditTimer) return;
  creditTimer = setInterval(() => {
    if (unlimited || !audio || audio.paused) return;
    if (creditUntil() <= Date.now()) { audio.pause(); set({ needsUnlock: true, open: true }); }
  }, 15_000);
}

export type MeditationState = {
  trackId: string | null;
  title: string;
  playing: boolean;
  loading: boolean;
  volume: number;
  sleepEndsAt: number | null;
  open: boolean;
  needsUnlock: boolean;
  creditEndsAt: number | null;
  version: number;
};

let state: MeditationState = { trackId: null, title: "", playing: false, loading: false, volume: 0.6, sleepEndsAt: null, open: false, needsUnlock: false, creditEndsAt: null, version: 0 };
const listeners = new Set<() => void>();
let audio: HTMLAudioElement | null = null;
let sleepTimer: ReturnType<typeof setTimeout> | null = null;
let recoveryAttempted = false;
let resumePosition: number | null = null;
let nativeUrl = "";
let nativePosition = 0;
let nativeReady = false;
let nativeAttempt = 0;

function nativeLimits() {
  return { creditDeadline: unlimited ? 0 : creditUntil(), sleepDeadline: state.sleepEndsAt ?? 0 };
}

/** Restore notification controls and player state when Android resumes the WebView. */
export function initializeNativeMeditation() {
  if (!nativeMeditation || nativeReady) return;
  nativeReady = true;
  const receive = (value: NativeAudioState) => {
    nativePosition = value.position;
    const expired = !unlimited && creditUntil() > 0 && creditUntil() <= Date.now();
    set({ trackId: value.trackId || null, title: value.title, playing: value.playing, loading: value.loading,
      needsUnlock: expired && Boolean(value.trackId), ...(expired && value.trackId ? { open: true } : {}) });
    const tr = meditationTracks.find((t) => t.id === value.trackId);
    // Private link refresh is bounded, and never attempts to fix decoder errors.
    if (tr?.url.startsWith("storage:") && value.errorCode === 2004 && !recoveryAttempted) {
      recoveryAttempted = true;
      nativeUrl = "";
      void startNativeTrack(tr, value.title, true);
    }
  };
  void meditationNative.addListener("state", receive).catch(() => { nativeReady = false; });
  const refresh = () => { if (state.trackId) void meditationNative.getState().then(receive).catch(() => {}); };
  document.addEventListener("visibilitychange", () => { if (!document.hidden) refresh(); });
  window.addEventListener("online", () => {
    if (state.trackId && (state.playing || state.loading)) refresh();
  });
  setInterval(() => { if (state.playing && state.trackId) void logListen(state.trackId); }, 60_000);
}

async function startNativeTrack(track: MeditationTrack, title: string, replace = false) {
  initializeNativeMeditation();
  const attempt = ++nativeAttempt;
  const same = state.trackId === track.id;
  set({ trackId: track.id, title, loading: true });
  try {
    let url = same ? nativeUrl : "";
    if (!url) {
      if (track.url.startsWith("storage:")) {
        const { getMeditationAudioUrl } = await import("@/lib/meditation-admin.functions");
        const result = await getMeditationAudioUrl({ data: { path: track.url.slice(8) } });
        if (!result.url) throw new Error("Audio unavailable");
        url = result.url;
      } else url = resolveAudioUrl(track.url);
    }
    if (attempt !== nativeAttempt) return;
    nativeUrl = url;
    await meditationNative.play({ id: track.id, title, url, volume: state.volume, replace,
      position: replace && same ? nativePosition : 0, ...nativeLimits() });
  } catch {
    if (attempt === nativeAttempt) set({ loading: false, playing: false });
  }
}

function set(p: Partial<MeditationState>) {
  state = { ...state, ...p };
  listeners.forEach((l) => l());
}

function el() {
  if (audio) return audio;
  audio = new Audio();
  audio.preload = "none";
  audio.loop = true;
  audio.volume = state.volume;
  audio.addEventListener("playing", () => {
    set({ playing: true, loading: false });
    mediaSession(state.title);
    updateMediaPosition();
  });
  audio.addEventListener("pause", () => {
    set({ playing: false });
    if ("mediaSession" in navigator) navigator.mediaSession.playbackState = "paused";
  });
  audio.addEventListener("loadedmetadata", () => {
    if (audio && resumePosition !== null) {
      audio.currentTime = resumePosition;
      resumePosition = null;
    }
    updateMediaPosition();
  });
  audio.addEventListener("timeupdate", updateMediaPosition);
  setInterval(() => { if (audio && !audio.paused && state.trackId) void logListen(state.trackId); }, 60_000);
  audio.addEventListener("waiting", () => set({ loading: true }));
  audio.addEventListener("error", () => {
    // A fresh link can recover a network/source error, but cannot repair corrupt audio.
    const tr = meditationTracks.find((t) => t.id === state.trackId);
    const code = audio?.error?.code;
    if (tr?.url.startsWith("storage:") && state.trackId && !recoveryAttempted && (code === 2 || code === 4)) {
      const at = audio?.currentTime ?? 0, id = state.trackId, title = state.title;
      recoveryAttempted = true;
      resumePosition = at;
      state = { ...state, trackId: null };
      startTrack(id, title);
      return;
    }
    resumePosition = null;
    set({ playing: false, loading: false });
  });
  return audio;
}

function updateMediaPosition() {
  if (!("mediaSession" in navigator) || !navigator.mediaSession.setPositionState || !audio || !Number.isFinite(audio.duration) || audio.duration <= 0) return;
  try {
    navigator.mediaSession.setPositionState({ duration: audio.duration, playbackRate: audio.playbackRate, position: Math.min(audio.currentTime, audio.duration) });
  } catch { /* Position controls are optional on older devices. */ }
}

export function isMeditationActive() {
  return Boolean(state.trackId && (state.playing || state.loading));
}

function mediaSession(title: string) {
  if (nativeMeditation) return;
  const artist = meditationTracks.find((t) => t.id === state.trackId)?.artist ?? "BIBLE LIGHT";
  if (!("mediaSession" in navigator) || typeof MediaMetadata === "undefined") return;
  navigator.mediaSession.metadata = new MediaMetadata({
    title,
    artist,
    album: "Méditation BIBLE LIGHT",
    artwork: [{ src: new URL(logo.url, window.location.origin).href, sizes: "1254x1254", type: "image/png" }],
  });
  navigator.mediaSession.playbackState = state.playing ? "playing" : "paused";
  const handlers: Partial<Record<MediaSessionAction, MediaSessionActionHandler>> = {
    play: () => { if (state.trackId) playTrack(state.trackId, state.title); },
    pause: () => el().pause(),
    stop: stopMeditation,
    seekto: (details) => { if (audio && details.seekTime !== undefined) { audio.currentTime = details.seekTime; updateMediaPosition(); } },
    seekbackward: (details) => { if (audio) { audio.currentTime = Math.max(0, audio.currentTime - (details.seekOffset ?? 10)); updateMediaPosition(); } },
    seekforward: (details) => { if (audio && Number.isFinite(audio.duration)) { audio.currentTime = Math.min(audio.duration, audio.currentTime + (details.seekOffset ?? 10)); updateMediaPosition(); } },
  };
  for (const [action, handler] of Object.entries(handlers)) {
    try { navigator.mediaSession.setActionHandler(action as MediaSessionAction, handler); }
    catch { /* Unsupported notification controls must not interrupt playback. */ }
  }
}

export function playTrack(id: string, title: string) {
  recoveryAttempted = false;
  resumePosition = null;
  startTrack(id, title);
}

/** The Android app serves the UI from localhost; music is streamed from the live site, never bundled. */
function resolveAudioUrl(url: string): string {
  if (!url.startsWith("/")) return url;
  if (isMobileApp) return `https://bible-light.lovable.app${url}`;
  return url;
}

function startTrack(id: string, title: string) {
  const track = meditationTracks.find((t) => t.id === id);
  if (!track) return;
  if (typeof navigator !== "undefined" && navigator.onLine === false && !(nativeMeditation && state.trackId === id)) {
    set({ playing: false, loading: false });
    if (typeof window !== "undefined") window.alert("Connexion Internet requise pour écouter les musiques de méditation.");
    return;
  }
  if (!hasCredit()) { set({ trackId: id, title, needsUnlock: true, open: true }); return; }
  if (nativeMeditation) { void startNativeTrack(track, title); return; }
  const a = el();
  watchCredit();
  if (state.trackId !== id) {
    if (track.url.startsWith("storage:")) {
      set({ trackId: id, title, loading: true });
      void import("@/lib/meditation-admin.functions").then(async ({ getMeditationAudioUrl }) => {
        const { url } = await getMeditationAudioUrl({ data: { path: track.url.slice(8) } }).catch(() => ({ url: null }));
        if (state.trackId !== id) return;
        if (!url) { resumePosition = null; return set({ loading: false, playing: false }); }
        a.src = url;
        mediaSession(title);
        void a.play().catch(() => set({ loading: false, playing: false }));
      });
      return;
    }
    a.src = resolveAudioUrl(track.url);
    set({ trackId: id, title, loading: true });
  }
  mediaSession(title);
  void a.play().catch(() => set({ loading: false, playing: false }));
}

export function togglePlay() {
  if (!state.trackId) return;
  if (nativeMeditation) {
    if (state.playing || state.loading) void meditationNative.pause().catch(() => set({ loading: false, playing: false }));
    else playTrack(state.trackId, state.title);
    return;
  }
  const a = el();
  if (a.paused) playTrack(state.trackId, state.title);
  else a.pause();
}

export function stopMeditation() {
  resumePosition = null;
  recoveryAttempted = false;
  if (nativeMeditation) {
    ++nativeAttempt;
    nativeUrl = ""; nativePosition = 0;
    void meditationNative.stop().catch(() => {});
    if (sleepTimer) clearTimeout(sleepTimer);
    sleepTimer = null;
    set({ trackId: null, title: "", playing: false, loading: false, sleepEndsAt: null });
    return;
  }
  const a = el();
  a.pause();
  a.removeAttribute("src");
  a.load();
  setSleep(null);
  set({ trackId: null, title: "", playing: false, loading: false });
  if ("mediaSession" in navigator) {
    navigator.mediaSession.metadata = null;
    navigator.mediaSession.playbackState = "none";
    if (navigator.mediaSession.setPositionState) navigator.mediaSession.setPositionState();
  }
}

export function setVolume(v: number) {
  if (nativeMeditation) void meditationNative.volume({ value: v }).catch(() => {});
  else el().volume = v;
  set({ volume: v });
}

export function setSleep(minutes: number | null) {
  if (sleepTimer) clearTimeout(sleepTimer);
  sleepTimer = null;
  if (nativeMeditation) {
    set({ sleepEndsAt: minutes ? Date.now() + minutes * 60_000 : null });
    if (state.trackId) void meditationNative.limits(nativeLimits()).catch(() => {});
    return;
  }
  if (!minutes) return set({ sleepEndsAt: null });
  sleepTimer = setTimeout(() => {
    el().pause();
    set({ sleepEndsAt: null });
  }, minutes * 60_000);
  set({ sleepEndsAt: Date.now() + minutes * 60_000 });
}

export function setMeditationOpen(open: boolean) {
  set({ open });
}

const server: MeditationState = state;
export function useMeditation() {
  return useSyncExternalStore(
    (l) => (listeners.add(l), () => listeners.delete(l)),
    () => state,
    () => server,
  );
}

/** Adds one minute of listening to the signed-in user's daily log (feeds community statistics). */
async function logListen(trackId: string) {
  try {
    const { supabase } = await import("@/integrations/supabase/client");
    const { data: s } = await supabase.auth.getSession();
    if (!s.session) return;
    const day = new Date().toISOString().slice(0, 10);
    const db = supabase as unknown as { from: (t: string) => any };
    const { data } = await db.from("meditation_log").select("id,seconds").match({ day, track_id: trackId }).maybeSingle();
    if (data) await db.from("meditation_log").update({ seconds: data.seconds + 60 }).eq("id", data.id);
    else await db.from("meditation_log").insert({ day, track_id: trackId, seconds: 60 });
  } catch { /* offline: skip */ }
}
