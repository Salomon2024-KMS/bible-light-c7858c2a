import { Loader2, Pause, Play, X } from "lucide-react";
import { useI18n } from "@/i18n/I18nProvider";
import { pause, resume, seek, stop, useHymnPlayer } from "@/lib/hymn-player";
import { useMusicChannel } from "@/lib/music-channel";

const fmt = (s: number) => `${Math.floor(s / 60)}:${String(Math.floor(s % 60)).padStart(2, "0")}`;

/** Persistent mini-player shown on every page while a hymn plays or is paused. */
export function HymnMiniPlayer() {
  const { t } = useI18n();
  const p = useHymnPlayer();
  const channel = useMusicChannel();
  if (channel !== "hymn" || !p.src || p.status === "idle") return null;
  return (
    <div data-testid="hymn-mini-player" className="fixed inset-x-0 bottom-20 z-40 mx-auto grid w-[min(94vw,30rem)] grid-cols-[auto_minmax(0,1fr)_auto] items-center gap-3 rounded-2xl border border-border bg-card/95 px-3 py-2 text-xs shadow-lg backdrop-blur">
      <button type="button" onClick={() => (p.status === "playing" ? pause() : resume())} aria-label={p.status === "playing" ? t("hymn.pause") : t("hymn.play")} className="flex h-9 w-9 items-center justify-center rounded-full bg-gold/15 text-gold">
        {p.status === "loading" ? <Loader2 className="h-4 w-4 animate-spin" /> : p.status === "playing" ? <Pause className="h-4 w-4" /> : <Play className="h-4 w-4" />}
      </button>
      <div className="min-w-0">
        <p className="truncate font-medium">{p.title}</p>
        <div className="flex items-center gap-2">
          <input type="range" aria-label={t("audio.position")} min={0} max={p.dur || 1} step={1} value={p.cur} onChange={(e) => seek(Number(e.target.value))} className="min-w-0 flex-1 accent-[var(--gold)]" />
          <span className="shrink-0 tabular-nums text-muted-foreground">{fmt(p.cur)} / {fmt(p.dur)}</span>
        </div>
      </div>
      <button type="button" onClick={stop} aria-label={t("common.close")} className="flex h-8 w-8 items-center justify-center rounded-full text-muted-foreground hover:bg-accent"><X className="h-4 w-4" /></button>
    </div>
  );
}
