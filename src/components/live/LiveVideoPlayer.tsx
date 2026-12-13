import { useEffect, useRef, useState } from "react";
import { Pause, Play, Smartphone, Volume2, VolumeX } from "lucide-react";
import { useI18n } from "@/i18n/I18nProvider";
import { formatLiveDelay, pauseSeconds } from "@/lib/live-playback";

export function LiveVideoPlayer({ stream }: { stream: MediaStream | null }) {
  const { t } = useI18n();
  const video = useRef<HTMLVideoElement>(null);
  const container = useRef<HTMLDivElement>(null);
  const pausedAt = useRef<number | null>(null);
  const [paused, setPaused] = useState(false);
  const [delay, setDelay] = useState(0);
  const [playing, setPlaying] = useState(false);
  const [muted, setMuted] = useState(false);
  const [fullscreen, setFullscreen] = useState(false);
  const [error, setError] = useState(false);

  useEffect(() => {
    const el = video.current;
    if (!el) return;
    el.srcObject = stream;
    pausedAt.current = null;
    setDelay(0); setPaused(false); setPlaying(false); setError(false);
    if (stream) void el.play().catch(() => { setPaused(true); });
    return () => { el.srcObject = null; };
  }, [stream]);

  useEffect(() => {
    if (!paused || pausedAt.current === null) return;
    const tick = () => setDelay(pauseSeconds(pausedAt.current, performance.now()));
    tick();
    const timer = window.setInterval(tick, 250);
    return () => window.clearInterval(timer);
  }, [paused]);

  useEffect(() => {
    const update = () => setFullscreen(document.fullscreenElement === container.current);
    document.addEventListener("fullscreenchange", update);
    return () => document.removeEventListener("fullscreenchange", update);
  }, []);

  const returnLive = async () => {
    const el = video.current;
    if (!el || !stream) return;
    setError(false);
    // Reattach the live source rather than seeking in a nonexistent DVR window.
    el.srcObject = null;
    el.srcObject = stream;
    try { await el.play(); } catch { setError(true); }
  };
  const togglePause = () => {
    if (!video.current) return;
    if (paused || !playing) void returnLive();
    else video.current.pause();
  };
  // Rotates the player to landscape; browsers require fullscreen before locking orientation.
  const toggleLandscape = async () => {
    const orientation = screen.orientation as ScreenOrientation & { lock?: (o: string) => Promise<void> };
    try {
      if (document.fullscreenElement === container.current) {
        orientation.unlock?.();
        await document.exitFullscreen();
        return;
      }
      if (container.current?.requestFullscreen) await container.current.requestFullscreen();
      else { (video.current as (HTMLVideoElement & { webkitEnterFullscreen?: () => void }) | null)?.webkitEnterFullscreen?.(); return; }
      await orientation.lock?.("landscape").catch(() => undefined);
    } catch { setError(true); }
  };
  const live = playing && !paused;
  const behind = paused && pausedAt.current !== null;
  const buttonClass = "grid size-10 shrink-0 place-items-center rounded-md focus-visible:outline-2 focus-visible:outline-live-foreground hover:bg-live-foreground/10 disabled:opacity-40";
  return (
    <div ref={container} className="relative overflow-hidden rounded-xl bg-background" data-testid="live-player">
      <video ref={video} autoPlay playsInline muted={muted} className="aspect-video w-full object-contain" data-testid="live-video"
        onPause={() => { if (!stream) return; if (playing && pausedAt.current === null) pausedAt.current = performance.now(); setPaused(true); setPlaying(false); }}
        onPlaying={() => { pausedAt.current = null; setPaused(false); setDelay(0); setPlaying(true); setError(false); }}
        onWaiting={() => setPlaying(false)} />
      <div className="flex items-center gap-1 bg-sidebar px-1 py-1 text-live-foreground sm:gap-2 sm:px-2">
        <button type="button" className={buttonClass} disabled={!stream} onClick={togglePause} aria-label={t(live ? "live.playerPause" : "live.playerPlay")}>
          {live ? <Pause size={20} /> : <Play size={20} />}
        </button>
        {behind ? <>
          <span className="min-w-12 text-sm tabular-nums" title={t("live.pauseDuration")} data-testid="live-delay">{formatLiveDelay(delay)}</span>
          <button type="button" className="relative flex h-10 min-w-8 flex-1 items-center focus-visible:outline-2 focus-visible:outline-live-foreground" onClick={() => void returnLive()} aria-label={t("live.returnLive")}>
            <span className="h-1 w-full rounded-full bg-live-foreground/30" />
            <span className="absolute right-0 size-3 rounded-full bg-live-foreground/60" />
          </button>
          <button type="button" onClick={() => void returnLive()} aria-label={t("live.returnLive")} className="flex min-h-10 shrink-0 items-center gap-1 rounded-md px-1 text-xs font-semibold focus-visible:outline-2 focus-visible:outline-live-foreground sm:text-sm">
            <span className="size-2 rounded-full bg-live-foreground/40" />{t("live.onAir")}
          </button>
        </> : <span className="flex-1" />}
        <button type="button" className={buttonClass} onClick={() => setMuted(!muted)} aria-label={t(muted ? "live.playerUnmute" : "live.playerMute")}>{muted ? <VolumeX size={18} /> : <Volume2 size={18} />}</button>
        <button type="button" className={buttonClass} onClick={() => void toggleLandscape()} aria-label={t(fullscreen ? "live.playerExitFullscreen" : "live.playerFullscreen")}><Smartphone size={18} className={fullscreen ? "" : "rotate-90"} /></button>
      </div>
      {behind && <p className="px-3 py-2 text-left text-xs text-muted-foreground" role="status">{t("live.pauseHelp").replace("{time}", formatLiveDelay(delay))}</p>}
      {error && <p className="px-3 py-2 text-sm text-destructive" role="alert">{t("live.playerError")}</p>}
    </div>
  );
}