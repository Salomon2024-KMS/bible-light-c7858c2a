import { useEffect, useRef, useState } from "react";
import { Loader2, Pause, Play } from "lucide-react";

type Props = { src: string | null; title: string; album: string; className?: string };

/** Play button for hymns and songs: plays the recorded audio of the displayed chant. */
export function HymnPlayButton({ src, title, album, className = "" }: Props) {
  const ref = useRef<HTMLAudioElement | null>(null);
  const [state, setState] = useState<"idle" | "loading" | "playing" | "paused">("idle");
  const [note, setNote] = useState("");
  const [time, setTime] = useState({ cur: 0, dur: 0 });

  useEffect(() => () => { ref.current?.pause(); ref.current = null; }, []);

  const toggle = () => {
    if (!src) { setNote("Audio bientôt disponible pour ce chant"); window.setTimeout(() => setNote(""), 2500); return; }
    let a = ref.current;
    if (!a) {
      a = new Audio(src);
      a.preload = "auto";
      a.addEventListener("playing", () => setState("playing"));
      a.addEventListener("pause", () => setState((s) => (s === "idle" ? s : "paused")));
      a.addEventListener("waiting", () => setState("loading"));
      a.addEventListener("ended", () => setState("idle"));
      a.addEventListener("timeupdate", () => setTime({ cur: a!.currentTime, dur: Number.isFinite(a!.duration) ? a!.duration : 0 }));
      a.addEventListener("error", () => { setState("idle"); setNote("Lecture impossible pour le moment"); });
      ref.current = a;
    }
    if (a.paused) {
      setState("loading");
      if ("mediaSession" in navigator) navigator.mediaSession.metadata = new MediaMetadata({ title, artist: "Bible Light", album });
      void a.play().catch(() => setState("idle"));
    } else a.pause();
  };

  const fmt = (s: number) => `${Math.floor(s / 60)}:${String(Math.floor(s % 60)).padStart(2, "0")}`;
  const active = state === "playing" || state === "loading" || state === "paused";
  return (
    <>
      <button type="button" onClick={toggle} aria-label={state === "playing" ? "Pause" : "Écouter le chant"} className={`${className} ${active ? "text-gold" : ""} ${!src ? "opacity-60" : ""}`}>
        {state === "loading" ? <Loader2 className="h-[18px] w-[18px] animate-spin" /> : state === "playing" ? <Pause className="h-[18px] w-[18px]" /> : <Play className="h-[18px] w-[18px]" />}
      </button>
      {note ? <p role="status" className="fixed bottom-24 left-1/2 z-40 -translate-x-1/2 rounded-full bg-card px-4 py-2 text-sm text-foreground shadow-md">{note}</p> : null}
      {active && time.dur > 0 ? (
        <div className="fixed inset-x-0 bottom-20 z-40 mx-auto flex w-[min(92vw,28rem)] items-center gap-3 rounded-full border border-border bg-card/95 px-4 py-2 text-xs backdrop-blur">
          <span className="min-w-0 flex-1 truncate font-medium">{title}</span>
          <input type="range" aria-label="Position" min={0} max={time.dur} step={1} value={time.cur} onChange={(e) => { if (ref.current) ref.current.currentTime = Number(e.target.value); }} className="w-28 accent-[var(--gold)]" />
          <span className="shrink-0 tabular-nums text-muted-foreground">{fmt(time.cur)} / {fmt(time.dur)}</span>
        </div>
      ) : null}
    </>
  );
}
