import { useEffect, useRef, useState } from "react";
import { createPortal } from "react-dom";
import { toast } from "sonner";
import { Loader2, Pause, Play } from "lucide-react";
import { useI18n } from "@/i18n/I18nProvider";
import { hymnPlaybackSource } from "@/lib/hymn-audio-delivery";
import { isBundledApp } from "@/lib/mobile-app";

type Props = { src: string | null; title: string; album: string; className?: string };

/** Play button for hymns and songs: plays the recorded audio of the displayed chant. */
export function HymnPlayButton({ src, title, album, className = "" }: Props) {
  const { t } = useI18n();
  const ref = useRef<HTMLAudioElement | null>(null);
  const [state, setState] = useState<"idle" | "loading" | "playing" | "paused">("idle");
  const [time, setTime] = useState({ cur: 0, dur: 0 });

  useEffect(() => () => { ref.current?.pause(); ref.current = null; }, []);

  const toggle = () => {
    if (!src?.trim()) { toast(t("hymn.unavailable"), { id: "hymn-audio", position: "top-center", className: "mt-14", duration: 4000 }); return; }
    let a = ref.current;
    if (!a) {
      a = new Audio(hymnPlaybackSource(src, isBundledApp));
      const player = a;
      a.preload = "auto";
      a.addEventListener("playing", () => setState("playing"));
      a.addEventListener("pause", () => setState((s) => (s === "idle" ? s : "paused")));
      a.addEventListener("waiting", () => setState("loading"));
      a.addEventListener("ended", () => setState("idle"));
      a.addEventListener("timeupdate", () => setTime({ cur: player.currentTime, dur: Number.isFinite(player.duration) ? player.duration : 0 }));
      a.addEventListener("error", () => { setState("idle"); toast.error(t("hymn.error"), { id: "hymn-audio", position: "top-center", className: "mt-14" }); });
      ref.current = a;
    }
    if (a.paused) {
      setState("loading");
      if ("mediaSession" in navigator) navigator.mediaSession.metadata = new MediaMetadata({ title, artist: "Bible Light", album });
      void a.play().catch(() => { setState("idle"); toast.error(t("hymn.error"), { id: "hymn-audio", position: "top-center", className: "mt-14" }); });
    } else a.pause();
  };

  const fmt = (s: number) => `${Math.floor(s / 60)}:${String(Math.floor(s % 60)).padStart(2, "0")}`;
  const active = state === "playing" || state === "loading" || state === "paused";
  return (
    <>
      <button type="button" onClick={toggle} aria-label={state === "playing" ? t("hymn.pause") : t("hymn.play")} className={`inline-flex h-9 shrink-0 items-center gap-1.5 whitespace-nowrap rounded-full border border-gold/50 px-3 text-xs font-semibold text-gold transition-colors hover:bg-accent ${active ? "bg-gold/15" : ""} ${!src ? "opacity-70" : ""}`}>
        {state === "loading" ? <Loader2 className="h-4 w-4 animate-spin" /> : state === "playing" ? <Pause className="h-4 w-4" /> : <Play className="h-4 w-4" />}
        <span>{state === "playing" ? t("hymn.pause") : t("hymn.play")}</span>
      </button>
      {active && time.dur > 0 ? createPortal(
        <div className="fixed inset-x-0 bottom-20 z-40 mx-auto flex w-[min(92vw,28rem)] items-center gap-3 rounded-full border border-border bg-card/95 px-4 py-2 text-xs backdrop-blur">
          <span className="min-w-0 flex-1 truncate font-medium">{title}</span>
          <input type="range" aria-label={t("audio.position")} min={0} max={time.dur} step={1} value={time.cur} onChange={(e) => { if (ref.current) ref.current.currentTime = Number(e.target.value); }} className="w-28 shrink-0 accent-[var(--gold)]" />
          <span className="shrink-0 tabular-nums text-muted-foreground">{fmt(time.cur)} / {fmt(time.dur)}</span>
        </div>, document.body
      ) : null}
    </>
  );
}
