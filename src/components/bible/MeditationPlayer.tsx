import { useEffect, useState } from "react";
import { useQuery } from "@tanstack/react-query";
import { supabase } from "@/integrations/supabase/client";
import { usePremium } from "@/lib/premium";
import { AdBreak } from "@/components/premium/AdBreak";
import { PremiumOfferCard } from "@/components/premium/PremiumOfferCard";
import { Headphones, Loader2, Moon, Pause, Play, X } from "lucide-react";
import { useI18n } from "@/i18n/I18nProvider";
import { Sheet, SheetContent, SheetHeader, SheetTitle } from "@/components/ui/sheet";
import { Slider } from "@/components/ui/slider";
import { Button } from "@/components/ui/button";
import {
  meditationTracks,
  applyTrackRows,
  grantListeningHour,
  setMeditationUnlimited,
  type MeditationTrack,
  playTrack,
  setMeditationOpen,
  setSleep,
  setVolume,
  stopMeditation,
  togglePlay,
  useMeditation,
  initializeNativeMeditation,
} from "@/lib/meditation-audio";

const trackTitle = (t: (k: never) => string, tr?: MeditationTrack) => (tr ? tr.title || t((tr.titleKey ?? "med.title") as never) : t("med.title" as never));

const sleepOptions = [15, 30, 45, 60] as const;

/** Button for toolbars that opens the meditation drawer. */
export function MeditationButton({ className = "" }: { className?: string }) {
  const { t } = useI18n();
  const m = useMeditation();
  return (
    <Button variant="ghost" size="icon" type="button" onClick={() => setMeditationOpen(true)} aria-label={t("med.title")} title={trackTitle(t as never, meditationTracks.find((tr) => tr.id === m.trackId))} className={`${className} ${m.playing ? "text-gold" : ""}`}>
      <Headphones className="h-[18px] w-[18px]" />
    </Button>
  );
}

/** Global drawer + mini-player, mounted once in the root shell. */
export function MeditationPlayer() {
  const { t } = useI18n();
  const m = useMeditation();
  const { adFree } = usePremium();
  const [ad, setAd] = useState(false);
  useEffect(() => { initializeNativeMeditation(); }, []);
  useEffect(() => { setMeditationUnlimited(adFree); }, [adFree]);
  const rows = useQuery({ queryKey: ["meditation-tracks"], staleTime: 10 * 60_000, queryFn: async () => {
    const [tracks, hidden] = await Promise.all([supabase.from("meditation_tracks").select("*"), supabase.rpc("hidden_builtin_tracks")]);
    return { rows: tracks.data ?? [], hidden: (hidden.data ?? []).map((h) => h.id) };
  } });
  useEffect(() => { if (rows.data) applyTrackRows(rows.data.rows, rows.data.hidden); }, [rows.data]);

  return (
    <>
      <AdBreak open={ad} reward={t("med.unlock.reward")} onDone={() => { setAd(false); grantListeningHour(); }} onClose={() => setAd(false)} />
      <Sheet open={m.open} onOpenChange={setMeditationOpen}>
        <SheetContent side="bottom" className="rounded-t-3xl">
          <SheetHeader>
             <SheetTitle className="pr-8 font-display text-xl">{trackTitle(t as never, meditationTracks.find((tr) => tr.id === m.trackId))}</SheetTitle>
            <p className="text-sm text-muted-foreground">{t("med.hint")}</p>
          </SheetHeader>
          {m.needsUnlock && !adFree && (
            <div className="mt-4 space-y-3 rounded-2xl border border-gold/50 bg-accent p-4">
              <p className="text-sm font-medium">{t("med.unlock.title")}</p>
              <Button onClick={() => setAd(true)} className="w-full">{t("med.unlock.cta")}</Button>
              <PremiumOfferCard compact />
            </div>
          )}
          {!adFree && m.creditEndsAt && !m.needsUnlock && m.creditEndsAt > Date.now() && (
            <p className="mt-2 text-xs text-muted-foreground">{t("med.unlock.until")} {new Date(m.creditEndsAt).toLocaleTimeString([], { hour: "2-digit", minute: "2-digit" })}</p>
          )}
          <div className="mt-4 max-h-[50vh] space-y-2 overflow-y-auto pr-1">
            {meditationTracks.map((tr) => {
              const active = m.trackId === tr.id;
              return (
                <Button variant="ghost"
                  key={tr.id}
                  type="button"
                  onClick={() => (active ? togglePlay() : playTrack(tr.id, trackTitle(t as never, tr)))}
                  className={`flex h-auto w-full items-center gap-3 whitespace-normal rounded-2xl border p-4 text-left transition-colors ${active ? "border-gold bg-accent" : "border-border bg-card hover:bg-accent"}`}
                >
                  <span className="grid h-10 w-10 place-items-center rounded-full bg-primary text-primary-foreground">
                    {active && m.loading ? <Loader2 className="h-4 w-4 animate-spin" /> : active && m.playing ? <Pause className="h-4 w-4" /> : <Play className="h-4 w-4" />}
                  </span>
                  <span className="flex-1">
                    <span className="block font-medium">{trackTitle(t as never, tr)}</span>
                    <span className="block text-xs text-muted-foreground">{tr.artist} · {tr.minutes >= 60 ? `${Math.round(tr.minutes / 60)} h` : `${tr.minutes} min`} · {t("med.loop")}</span>
                  </span>
                </Button>
              );
            })}
          </div>
          <div className="mt-5">
            <p className="mb-2 text-sm font-medium">{t("med.volume")}</p>
            <Slider value={[Math.round(m.volume * 100)]} max={100} step={1} onValueChange={([v]) => setVolume((v ?? 0) / 100)} />
          </div>
          <div className="mt-5">
            <p className="mb-2 flex items-center gap-2 text-sm font-medium"><Moon className="h-4 w-4" />{t("med.sleep")}</p>
            <div className="flex flex-wrap gap-2">
              <Button variant="outline" type="button" onClick={() => setSleep(null)} className={`rounded-full border px-3 py-1.5 text-sm ${!m.sleepEndsAt ? "border-gold text-gold" : "border-border"}`}>{t("med.sleep.off")}</Button>
              {sleepOptions.map((min) => (
                <Button variant="outline" key={min} type="button" onClick={() => setSleep(min)} className="rounded-full border border-border px-3 py-1.5 text-sm hover:border-gold">{min} min</Button>
              ))}
            </div>
            {m.sleepEndsAt && (
              <p className="mt-2 text-xs text-muted-foreground">{t("med.sleep.until")} {new Date(m.sleepEndsAt).toLocaleTimeString([], { hour: "2-digit", minute: "2-digit" })}</p>
            )}
          </div>
        </SheetContent>
      </Sheet>

      {m.trackId && !m.open && (
        <div className="fixed inset-x-3 bottom-20 z-40 mx-auto flex max-w-md items-center gap-3 rounded-full border border-border bg-card/95 px-3 py-2 shadow-lg backdrop-blur">
          <Button size="icon" type="button" onClick={togglePlay} aria-label={m.playing ? t("med.pause") : t("med.play")} className="grid h-9 w-9 shrink-0 place-items-center rounded-full bg-primary text-primary-foreground">
            {m.loading ? <Loader2 className="h-4 w-4 animate-spin" /> : m.playing ? <Pause className="h-4 w-4" /> : <Play className="h-4 w-4" />}
          </Button>
          <Button variant="ghost" type="button" onClick={() => setMeditationOpen(true)} className="h-auto min-w-0 flex-1 justify-start whitespace-normal px-0 text-left text-sm font-medium">
            <Headphones className="shrink-0 text-gold" /><span className="min-w-0 break-words">{trackTitle(t as never, meditationTracks.find((tr) => tr.id === m.trackId))}</span>
          </Button>
          <Button variant="ghost" size="icon" type="button" onClick={stopMeditation} aria-label={t("med.stop")} className="grid h-8 w-8 shrink-0 place-items-center rounded-full text-muted-foreground hover:bg-accent">
            <X className="h-4 w-4" />
          </Button>
        </div>
      )}
    </>
  );
}
