import { useEffect } from "react";
import { toast } from "sonner";
import { Loader2, Pause, Play } from "lucide-react";
import { useI18n } from "@/i18n/I18nProvider";
import { pause, playHymn, useHymnPlayer } from "@/lib/hymn-player";

type Props = { src: string | null; title: string; album: string; className?: string };

/** Play button for hymns: drives the global hymn player so music continues across pages and in the background. */
export function HymnPlayButton({ src, title, album }: Props) {
  const { t } = useI18n();
  const p = useHymnPlayer();
  const mine = !!src && p.src === src;
  const state = mine ? p.status : "idle";
  useEffect(() => { if (mine && p.status === "error") toast.error(t("hymn.error"), { id: "hymn-audio", position: "top-center", className: "mt-14" }); }, [mine, p.status, t]);

  const toggle = () => {
    if (!src?.trim()) { toast(t("hymn.unavailable"), { id: "hymn-audio", position: "top-center", className: "mt-14", duration: 4000 }); return; }
    if (state === "playing") { pause(); return; }
    void playHymn(src, title, album).catch(() => undefined);
  };
  const active = state === "playing" || state === "loading" || state === "paused";
  return (
    <button type="button" onClick={toggle} aria-label={state === "playing" ? t("hymn.pause") : t("hymn.play")} className={`inline-flex h-9 shrink-0 items-center gap-1.5 whitespace-nowrap rounded-full border border-gold/50 px-3 text-xs font-semibold text-gold transition-colors hover:bg-accent ${active ? "bg-gold/15" : ""} ${!src ? "opacity-70" : ""}`}>
      {state === "loading" ? <Loader2 className="h-4 w-4 animate-spin" /> : state === "playing" ? <Pause className="h-4 w-4" /> : <Play className="h-4 w-4" />}
      <span>{state === "playing" ? t("hymn.pause") : t("hymn.play")}</span>
    </button>
  );
}
