import { Headphones, Loader2, Pause, Play, Square } from "lucide-react";
import { Button } from "@/components/ui/button";
import { Slider } from "@/components/ui/slider";
import { Switch } from "@/components/ui/switch";
import { useI18n } from "@/i18n/I18nProvider";
import type { useHumanBibleAudio } from "@/hooks/useHumanBibleAudio";
import { formatAudioTime } from "@/lib/human-audio";
import { meditationTracks, playTrack, setMeditationOpen, setVolume, togglePlay, useMeditation } from "@/lib/meditation-audio";

export function HumanAudioControls({ audio, onPlay }: {
  audio: ReturnType<typeof useHumanBibleAudio>;
  onPlay: () => void;
}) {
  const { t } = useI18n();
  const music = useMeditation();
  const toggleMusic = () => {
    if (music.trackId) togglePlay();
    else {
      const first = meditationTracks[0];
      if (first) playTrack(first.id, first.title ?? t("med.title"));
    }
  };
  return (
    <div className="space-y-4">
      {!audio.available ? <p className="text-sm text-muted-foreground">{t("audio.human_unavailable")}</p> : (
        <>
          <div className="flex items-center gap-3">
            <Button size="icon" className="h-12 w-12 shrink-0 rounded-full" onClick={audio.playing || audio.loading ? audio.pause : onPlay} aria-label={audio.playing || audio.loading ? t("audio.voice_pause") : t("audio.voice_play")}>
              {audio.loading ? <Loader2 className="animate-spin" /> : audio.playing ? <Pause /> : <Play />}
            </Button>
            <div className="min-w-0 flex-1">
              <p className="text-sm font-medium">{t("audio.human")}</p>
              <p className="text-xs tabular-nums text-muted-foreground">{formatAudioTime(audio.currentTime)} / {formatAudioTime(audio.duration)}</p>
            </div>
            <Button variant="ghost" size="icon" onClick={audio.stop} aria-label={t("audio.voice_stop")} title={t("audio.voice_stop")}><Square /></Button>
          </div>
          <Slider aria-label={t("audio.position")} value={[audio.currentTime]} max={audio.duration || 1} step={1} disabled={!audio.duration} onValueChange={([v]) => audio.seek(v ?? 0)} />
          {audio.error && <p role="alert" className="text-sm text-destructive">{t(audio.error === "offline" ? "audio.human_offline" : "audio.human_error")}</p>}
          <label className="block space-y-2 text-sm">{t("audio.voice_volume")} · {Math.round(audio.volume * 100)} %
            <Slider aria-label={t("audio.voice_volume")} value={[Math.round(audio.volume * 100)]} max={100} onValueChange={([v]) => audio.setVolume((v ?? 0) / 100)} />
          </label>
          <div className="flex items-center justify-between gap-2 text-sm">
            <span>{t("audio.speed")}</span>
            <select aria-label={t("audio.speed")} className="rounded-md border border-input bg-background p-2" value={audio.rate} onChange={(e) => audio.setRate(Number(e.target.value))}>
              {[0.75, 0.9, 1, 1.15, 1.3, 1.5].map((rate) => <option key={rate} value={rate}>{rate}×</option>)}
            </select>
          </div>
          <label className="flex items-center justify-between gap-3 text-sm">{t("audio.continuous")}<Switch checked={audio.continuous} onCheckedChange={audio.setContinuous} /></label>
          <div className="flex items-center justify-between gap-2 text-sm">
            <span>{t("audio.sleep")}</span>
            <select aria-label={t("audio.sleep")} className="rounded-md border border-input bg-background p-2" value={audio.sleepMinutes ?? 0} onChange={(e) => audio.setSleep(Number(e.target.value) || null)}>
              <option value={0}>{t("audio.off")}</option>
              {[10, 20, 30, 60].map((minutes) => <option key={minutes} value={minutes}>{minutes} min</option>)}
            </select>
          </div>
          <p className="text-xs text-muted-foreground">{t("audio.human_source")}</p>
        </>
      )}
      <div className="space-y-3 border-t border-border pt-4">
        <div className="flex items-center gap-3">
          <Button size="icon" variant="outline" onClick={toggleMusic} aria-label={music.playing || music.loading ? t("med.pause") : t("med.play")}>
            {music.loading ? <Loader2 className="animate-spin" /> : music.playing ? <Pause /> : <Play />}
          </Button>
          <span className="min-w-0 flex-1 text-sm">{music.title || t("audio.background_music")}</span>
          <Button variant="ghost" size="icon" onClick={() => setMeditationOpen(true)} aria-label={t("med.title")} title={t("med.title")}><Headphones /></Button>
        </div>
        <label className="block space-y-2 text-sm">{t("med.volume")} · {Math.round(music.volume * 100)} %
          <Slider aria-label={t("med.volume")} value={[Math.round(music.volume * 100)]} max={100} onValueChange={([v]) => setVolume((v ?? 0) / 100)} />
        </label>
      </div>
    </div>
  );
}