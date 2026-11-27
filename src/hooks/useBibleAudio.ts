import { useCallback, useEffect, useRef, useState } from "react";
import { isMeditationActive } from "@/lib/meditation-audio";
import logo from "@/assets/bible-light-logo.png.asset.json";

const KEY = "bible-light.audio";
type Saved = { id: string; index: number; rate: number; continuous: boolean };

function load(): Partial<Saved> {
  try {
    return JSON.parse(localStorage.getItem(KEY) ?? "{}");
  } catch {
    return {};
  }
}

/**
 * Device text-to-speech reader for a chapter, verse by verse.
 * Resumes at the last verse, supports speed, continuous reading and a sleep timer.
 */
export function useBibleAudio(opts: { id: string; texts: string[]; lang: string; title: string; onChapterEnd: () => void }) {
  const [playing, setPlaying] = useState(false);
  const [index, setIndex] = useState(0);
  const [rate, setRateState] = useState(1);
  const [continuous, setContinuousState] = useState(true);
  const [sleepAt, setSleepAt] = useState<number | null>(null);
  const token = useRef(0);
  const optsRef = useRef(opts);
  optsRef.current = opts;
  const continuousRef = useRef(continuous);
  continuousRef.current = continuous;

  useEffect(() => {
    const s = load();
    if (s.rate) setRateState(s.rate);
    if (typeof s.continuous === "boolean") setContinuousState(s.continuous);
  }, []);

  const save = (patch: Partial<Saved>) => localStorage.setItem(KEY, JSON.stringify({ ...load(), ...patch }));

  const stop = useCallback(() => {
    token.current++;
    if (typeof window !== "undefined") window.speechSynthesis?.cancel();
    setPlaying(false);
  }, []);

  const speakFrom = useCallback((i: number, r = rate, cont = continuous) => {
    const o = optsRef.current;
    if (!("speechSynthesis" in window) || !o.texts.length) {
      if (typeof window !== "undefined" && !("speechSynthesis" in window)) globalThis.alert("La lecture vocale n'est pas disponible sur cet appareil. Installez ou activez une voix (Paramètres > Synthèse vocale).");
      return;
    }
    speechSynthesis.cancel();
    // Android/Chrome can leave the engine paused; wake it before speaking.
    try { speechSynthesis.resume(); } catch { /* optional */ }
    const my = ++token.current;
    setPlaying(true);
    let failures = 0;
    const step = (k: number) => {
      if (my !== token.current) return;
      if (sleepRef.current && Date.now() >= sleepRef.current) {
        setSleepAt(null);
        sleepRef.current = null;
        setPlaying(false);
        return;
      }
      const cur = optsRef.current;
      if (k >= cur.texts.length) {
        save({ id: "", index: 0 });
        setPlaying(false);
        if (cont && continuousRef.current) cur.onChapterEnd();
        return;
      }
      setIndex(k);
      save({ id: cur.id, index: k });
      const u = new SpeechSynthesisUtterance(cur.texts[k]);
      u.lang = cur.lang;
      // Prefer a voice installed on the device so reading works without connection.
      const voices = speechSynthesis.getVoices();
      const base = cur.lang.slice(0, 2).toLowerCase();
      const v = failures > 0 ? undefined : (voices.find((x) => x.localService && x.lang.toLowerCase().startsWith(base))
        ?? voices.find((x) => x.lang.toLowerCase().startsWith(base))
        ?? (!navigator.onLine ? voices.find((x) => x.localService) : undefined));
      if (v) u.voice = v;
      u.rate = r;
      u.onend = () => { failures = 0; step(k + 1); };
      u.onerror = (e) => {
        if (my !== token.current || e.error === "interrupted" || e.error === "canceled") return;
        // Retry once with the system default voice before giving up.
        if (failures++ === 0) { setTimeout(() => step(k), 150); return; }
        setPlaying(false);
        window.alert("La voix de lecture de votre téléphone ne répond pas. Vérifiez Paramètres > Synthèse vocale (moteur Google) et installez la voix de la langue.");
      };
      try { speechSynthesis.resume(); } catch { /* optional */ }
      speechSynthesis.speak(u);
    };
    if ("mediaSession" in navigator && !isMeditationActive()) {
      navigator.mediaSession.metadata = new MediaMetadata({
        title: o.title,
        artist: "Bible Light",
        artwork: [{ src: new URL(logo.url, window.location.origin).href, sizes: "1254x1254", type: "image/png" }],
      });
      navigator.mediaSession.setActionHandler("pause", () => stop());
    }
    // Voices load asynchronously on first use; wait briefly for them.
    if (speechSynthesis.getVoices().length === 0) {
      let started = false;
      const go = () => { if (started) return; started = true; speechSynthesis.removeEventListener?.("voiceschanged", go); step(i); };
      speechSynthesis.addEventListener?.("voiceschanged", go);
      setTimeout(go, 800);
    } else step(i);
  }, [rate, continuous, stop]);

  const sleepRef = useRef<number | null>(null);
  const setSleep = (minutes: number | null) => {
    const at = minutes ? Date.now() + minutes * 60000 : null;
    sleepRef.current = at;
    setSleepAt(at);
  };
  useEffect(() => {
    if (!sleepAt) return;
    const t = setTimeout(() => { stop(); setSleepAt(null); sleepRef.current = null; }, sleepAt - Date.now());
    return () => clearTimeout(t);
  }, [sleepAt, stop]);

  /** Start: resumes at the saved verse when it is the same chapter. */
  const play = () => {
    const s = load();
    speakFrom(s.id === opts.id && s.index ? s.index : 0);
  };
  const setRate = (r: number) => {
    setRateState(r);
    save({ rate: r });
    if (playing) speakFrom(index, r);
  };
  const setContinuous = (c: boolean) => {
    continuousRef.current = c;
    setContinuousState(c);
    save({ continuous: c });
  };

  // Stop when the chapter changes (unless continuous mode restarts it).
  useEffect(() => () => stop(), [opts.id, stop]);

  return { playing, index, rate, continuous, sleepAt, play, stop, speakFrom, setRate, setContinuous, setSleep };
}
