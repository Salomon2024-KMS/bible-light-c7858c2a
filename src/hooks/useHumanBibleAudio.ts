import { useCallback, useEffect, useRef, useState } from "react";
import { isMeditationActive } from "@/lib/meditation-audio";
import { clampAudioVolume, DEFAULT_VOICE_VOLUME, getHumanAudioUrl } from "@/lib/human-audio";
import logo from "@/assets/bible-light-logo.png.asset.json";

const PREFS_KEY = "bible-light.human-audio";
type SavedPrefs = { rate: number; volume: number; continuous: boolean };

function loadPrefs(): Partial<SavedPrefs> {
  try {
    return JSON.parse(localStorage.getItem(PREFS_KEY) ?? "{}") as Partial<SavedPrefs>;
  } catch {
    return {};
  }
}

function savePrefs(patch: Partial<SavedPrefs>) {
  try {
    localStorage.setItem(PREFS_KEY, JSON.stringify({ ...loadPrefs(), ...patch }));
  } catch { /* storage unavailable */ }
}

/**
 * Dedicated HTMLAudioElement channel for human-voice Bible chapters.
 * Runs completely independently of meditation background music so both can
 * play together, or either can be muted/paused on its own.
 */
export function useHumanBibleAudio(opts: {
  lang: string;
  book: number;
  chapter: number;
  title: string;
  onChapterEnd: () => { b: number; c: number } | null;
}) {
  const url = getHumanAudioUrl(opts.lang, opts.book, opts.chapter);
  const [playing, setPlaying] = useState(false);
  const [loading, setLoading] = useState(false);
  const [error, setError] = useState<string | null>(null);
  const [currentTime, setCurrentTime] = useState(0);
  const [duration, setDuration] = useState(0);
  const [rate, setRateState] = useState(1);
  const [volume, setVolumeState] = useState(DEFAULT_VOICE_VOLUME);
  const [continuous, setContinuousState] = useState(true);
  const [sleepAt, setSleepAt] = useState<number | null>(null);
  const [sleepMinutes, setSleepMinutes] = useState<number | null>(null);

  const audioRef = useRef<HTMLAudioElement | null>(null);
  const optsRef = useRef(opts);
  optsRef.current = opts;
  const continuousRef = useRef(continuous);
  continuousRef.current = continuous;
  const sleepRef = useRef<number | null>(null);
  const continuationTarget = useRef<string | null>(null);
  const sleepTimer = useRef<ReturnType<typeof setTimeout> | null>(null);
  const loadedUrlRef = useRef<string | null>(null);

  useEffect(() => {
    const p = loadPrefs();
    if (typeof p.rate === "number" && p.rate >= 0.5 && p.rate <= 2) setRateState(p.rate);
    if (typeof p.volume === "number") setVolumeState(clampAudioVolume(p.volume));
    if (typeof p.continuous === "boolean") setContinuousState(p.continuous);
  }, []);

  const getAudio = useCallback(() => {
    if (audioRef.current) return audioRef.current;
    const a = new Audio();
    a.preload = "none";
    a.addEventListener("playing", () => { setPlaying(true); setLoading(false); setError(null); });
    a.addEventListener("pause", () => { setPlaying(false); setLoading(false); });
    a.addEventListener("waiting", () => setLoading(true));
    a.addEventListener("loadedmetadata", () => {
      setDuration(Number.isFinite(a.duration) ? a.duration : 0);
    });
    a.addEventListener("timeupdate", () => {
      setCurrentTime(a.currentTime);
      if (sleepRef.current && Date.now() >= sleepRef.current) {
        a.pause();
        sleepRef.current = null;
        setSleepAt(null);
      }
    });
    a.addEventListener("ended", () => {
      setPlaying(false);
      if (continuousRef.current) {
        const following = optsRef.current.onChapterEnd();
        continuationTarget.current = following ? getHumanAudioUrl(optsRef.current.lang, following.b, following.c) : null;
      }
    });
    a.addEventListener("error", () => {
      setPlaying(false);
      setLoading(false);
      continuationTarget.current = null;
      setError(typeof navigator !== "undefined" && navigator.onLine === false ? "offline" : "failed");
    });
    audioRef.current = a;
    return a;
  }, []);

  const play = useCallback(() => {
    if (!url) return;
    if (typeof navigator !== "undefined" && navigator.onLine === false) {
      setError("offline");
      return;
    }
    const a = getAudio();
    setError(null);
    if (loadedUrlRef.current !== url) {
      loadedUrlRef.current = url;
      a.src = url;
      setCurrentTime(0);
      setDuration(0);
    }
    a.playbackRate = rate;
    a.volume = volume;
    setLoading(true);
    if ("mediaSession" in navigator && !isMeditationActive()) {
      navigator.mediaSession.metadata = new MediaMetadata({
        title: optsRef.current.title,
        artist: "Bible Light",
        artwork: [{ src: new URL(logo.url, window.location.origin).href, sizes: "1254x1254", type: "image/png" }],
      });
      navigator.mediaSession.setActionHandler("pause", () => a.pause());
      navigator.mediaSession.setActionHandler("play", () => { void a.play().catch(() => {}); });
    }
    void a.play().catch(() => { setLoading(false); setPlaying(false); setError("failed"); });
  }, [url, getAudio, rate, volume]);

  const pause = useCallback(() => {
    continuationTarget.current = null;
    audioRef.current?.pause();
  }, []);

  const stop = useCallback(() => {
    continuationTarget.current = null;
    const a = audioRef.current;
    if (a) {
      a.pause();
      a.currentTime = 0;
    }
    setPlaying(false);
    setLoading(false);
    setCurrentTime(0);
  }, []);

  const toggle = useCallback(() => {
    if (playing || loading) pause();
    else play();
  }, [playing, loading, pause, play]);

  const seek = useCallback((seconds: number) => {
    const a = audioRef.current;
    if (!a || !Number.isFinite(seconds)) return;
    const clamped = Math.max(0, Math.min(seconds, Number.isFinite(a.duration) ? a.duration : seconds));
    a.currentTime = clamped;
    setCurrentTime(clamped);
  }, []);

  const setRate = useCallback((r: number) => {
    if (!Number.isFinite(r) || r < 0.5 || r > 2) return;
    setRateState(r);
    savePrefs({ rate: r });
    if (audioRef.current) audioRef.current.playbackRate = r;
  }, []);

  const setVolume = useCallback((v: number) => {
    const clamped = clampAudioVolume(v);
    setVolumeState(clamped);
    savePrefs({ volume: clamped });
    if (audioRef.current) audioRef.current.volume = clamped;
  }, []);

  const setContinuous = useCallback((c: boolean) => {
    continuousRef.current = c;
    if (!c) continuationTarget.current = null;
    setContinuousState(c);
    savePrefs({ continuous: c });
  }, []);

  const setSleep = useCallback((minutes: number | null) => {
    if (sleepTimer.current) clearTimeout(sleepTimer.current);
    const at = minutes ? Date.now() + minutes * 60_000 : null;
    sleepRef.current = at;
    setSleepAt(at);
    setSleepMinutes(minutes);
    sleepTimer.current = minutes ? setTimeout(() => {
      continuationTarget.current = null;
      audioRef.current?.pause();
      sleepRef.current = null;
      setSleepAt(null);
      setSleepMinutes(null);
    }, minutes * 60_000) : null;
  }, []);

  // When the user navigates to another chapter, stop or seamlessly continue if auto-advancing.
  useEffect(() => {
    const a = audioRef.current;
    if (continuationTarget.current === url && url) {
      continuationTarget.current = null;
      play();
      return;
    }
    if (url !== loadedUrlRef.current) continuationTarget.current = null;
    if (a && loadedUrlRef.current !== url) {
      a.pause();
      loadedUrlRef.current = null;
      setPlaying(false);
      setLoading(false);
      setCurrentTime(0);
      setDuration(0);
      setError(null);
    }
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [url]);

  useEffect(() => () => {
    if (sleepTimer.current) clearTimeout(sleepTimer.current);
    audioRef.current?.pause();
    audioRef.current = null;
  }, []);

  return {
    available: !!url,
    playing,
    loading,
    error,
    currentTime,
    duration,
    rate,
    volume,
    continuous,
    sleepAt,
    sleepMinutes,
    play,
    pause,
    stop,
    toggle,
    seek,
    setRate,
    setVolume,
    setContinuous,
    setSleep,
  };
}