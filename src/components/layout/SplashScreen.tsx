import { useEffect, useRef, useState, type CSSProperties } from "react";
import logo from "@/assets/bible-light-logo.png.asset.json";
import soundtrack from "@/assets/bible-light-intro.m4a.asset.json";
import { useI18n } from "@/i18n/I18nProvider";
import { openingCaption, openingCompleted, openingProgress, SPLASH_DURATION, SPLASH_KEY } from "./splash-policy";

/** One-time introduction, driven by the media clock rather than independent CSS timers. */
export function SplashScreen() {
  const { t } = useI18n();
  const [phase, setPhase] = useState<"hidden" | "show" | "leave">("show");
  const [seconds, setSeconds] = useState(0);
  const [playing, setPlaying] = useState(false);
  const [ready, setReady] = useState(false);
  const [needsTouch, setNeedsTouch] = useState(false);
  const [unavailable, setUnavailable] = useState(false);
  const audio = useRef<HTMLAudioElement>(null);
  const fallback = useRef(false);
  const finished = useRef(false);
  const clock = useRef(0);
  const finish = useRef(() => {});
  finish.current = () => {
    if (finished.current) return;
    finished.current = true;
    setSeconds(SPLASH_DURATION);
    setPlaying(false);
    try { localStorage.setItem(SPLASH_KEY, "1"); } catch { /* Storage can be disabled by the visitor. */ }
    setPhase("leave");
  };

  useEffect(() => {
    if (openingCompleted(localStorage)) { setPhase("hidden"); return; }
    const element = audio.current;
    if (!element) return;
    setReady(true);
    const reduced = window.matchMedia("(prefers-reduced-motion: reduce)").matches;
    if (reduced) setNeedsTouch(true);
    else void element.play().catch(() => setNeedsTouch(true));
    return () => element.pause();
  }, []);

  useEffect(() => {
    if (!playing || phase !== "show") return;
    let frame = 0;
    clock.current = performance.now();
    const tick = (now: number) => {
      if (fallback.current) {
        setSeconds(previous => Math.min(SPLASH_DURATION, previous + (now - clock.current) / 1000));
      } else if (audio.current) setSeconds(audio.current.currentTime);
      clock.current = now;
      frame = requestAnimationFrame(tick);
    };
    frame = requestAnimationFrame(tick);
    return () => cancelAnimationFrame(frame);
  }, [playing, phase]);

  useEffect(() => {
    if (seconds >= SPLASH_DURATION) finish.current();
  }, [seconds]);

  useEffect(() => {
    if (phase !== "leave") return;
    const timeout = setTimeout(() => { document.documentElement.setAttribute("data-splash-seen", "1"); setPhase("hidden"); }, 650);
    return () => clearTimeout(timeout);
  }, [phase]);

  const toggle = () => {
    if (!ready) return;
    if (playing) {
      audio.current?.pause();
      setPlaying(false);
    } else if (fallback.current) { setNeedsTouch(false); setPlaying(true); }
    else void audio.current?.play().then(() => setNeedsTouch(false)).catch(() => setNeedsTouch(true));
  };

  if (phase === "hidden") return null;
  const progress = openingProgress(seconds);
  const style = { "--opening-time": `${seconds}s`, "--opening-progress": `${progress}%` } as CSSProperties;

  return (
    <div role="dialog" aria-modal="true" aria-label={t("splash.title")} data-testid="opening" style={style}
      className={`splash opening ${phase === "leave" ? "splash-leave" : ""}`}>
      <audio ref={audio} src={soundtrack.url} preload="auto" onPlaying={() => { setPlaying(true); setNeedsTouch(false); }}
        onPause={() => setPlaying(false)} onWaiting={() => setPlaying(false)} onEnded={() => finish.current()}
        onError={() => { fallback.current = true; setUnavailable(true); setNeedsTouch(true); setPlaying(false); }} />
      <div className="opening-aura" aria-hidden="true" />
      <div className="opening-orbit" aria-hidden="true" />
      <div className="opening-content">
        <p className="opening-eyebrow">{t("splash.signature")}</p>
        <div className="opening-emblem">
          <div className="opening-halo" aria-hidden="true" />
          <img src={logo.url} alt="Bible Light" fetchPriority="high" className="opening-brand" />
        </div>
        <div className="opening-letters" aria-hidden="true">
          {"BIBLE LIGHT".split("").map((letter, index) => <span key={index} style={{
            "--letter-delay": `${index * 0.24}s`, "--letter-x": `${(index % 2 ? 1 : -1) * (45 + index * 8)}px`,
            "--letter-y": `${index % 3 === 0 ? -85 : 65}px`, "--letter-turn": `${index % 2 ? 38 : -38}deg`,
          } as CSSProperties}>{letter === " " ? "\u00a0" : letter}</span>)}
        </div>
        <p className="opening-tagline">{t("app.tagline")}</p>
        <div className="opening-track" role="progressbar" aria-label={t("splash.initializing")} aria-valuemin={0} aria-valuemax={100} aria-valuenow={Math.floor(progress)} aria-valuetext={t(openingCaption(seconds))}>
          <div className="opening-fill" />
          <span className="opening-caption">{t(openingCaption(seconds))}</span>
        </div>
        <div className="opening-meta"><span>{t("splash.firstVisit")}</span><span>{Math.floor(progress)} %</span></div>
        <button type="button" className="opening-control" onClick={toggle} disabled={!ready || phase === "leave"}>
          {needsTouch ? t(unavailable ? "splash.continueSilent" : "splash.start") : t(playing ? "splash.pause" : "splash.resume")}
        </button>
        {unavailable && <p className="opening-notice" role="status">{t("splash.unavailable")}</p>}
      </div>
    </div>
  );
}
