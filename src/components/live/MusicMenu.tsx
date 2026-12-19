import { useRef } from "react";
import { FolderOpen, Headphones, ListMusic, LoaderCircle, Music, Pause, Play, SkipBack, SkipForward, Square, X } from "lucide-react";
import { Button } from "@/components/ui/button";
import { Popover, PopoverContent, PopoverTrigger } from "@/components/ui/popover";
import { useI18n } from "@/i18n/I18nProvider";
import type { AudioBus, AudioBusState, BusTrack } from "@/lib/live-audio-bus";
import { meditationTrackUrl, meditationTracks, useMeditation, type MeditationTrack } from "@/lib/meditation-audio";

/** Background music for a live service or a call: the meditation catalogue or a file from the device, with its own volume. */
export function MusicMenu({ bus, state, compact = false }: { bus: AudioBus; state: AudioBusState; compact?: boolean }) {
  const { t } = useI18n();
  useMeditation(); // the catalogue list refreshes when the administrator changes it
  const file = useRef<HTMLInputElement>(null);
  const title = (track: MeditationTrack) => track.title || t((track.titleKey ?? "med.title") as never);
  const percent = Math.round(state.volume * 100);
  // A meditation theme repeats without end; it has no length to show.
  const themes: BusTrack[] = meditationTracks.map((track) => ({ id: `meditation-${track.id}`, name: title(track), retry: true, resolve: () => meditationTrackUrl(track) }));
  const row = (active: boolean) => `min-w-0 truncate rounded-md px-2 py-2 text-left text-sm hover:bg-accent focus-visible:outline-2 focus-visible:outline-primary ${active ? "font-semibold text-gold" : ""}`;
  return (
    <Popover>
      <PopoverTrigger asChild>
        {compact
          ? <Button size="icon" variant={state.playing ? "default" : "outline"} className="size-12 rounded-full" aria-label={t("music.button")}><Music /></Button>
          : <Button variant={state.playing ? "secondary" : "outline"}><Music className={state.playing ? "text-gold" : ""} />{t("music.button")}</Button>}
      </PopoverTrigger>
      <PopoverContent align="end" side={compact ? "top" : "bottom"} className="w-80 max-w-[calc(100vw-2rem)] max-h-[calc(100dvh-8rem)] space-y-3 overflow-y-auto">
        <p className="text-xs text-muted-foreground">{t("music.help")}</p>
        <div className="rounded-lg bg-muted px-3 py-2">
          <p className="truncate text-sm font-medium" role="status">{state.error ? t("music.error") : state.name || t("music.none")}</p>
          <div className="mt-1 flex items-center justify-center gap-1">
            <Button size="icon" variant="ghost" disabled={!state.skippable} aria-label={t("music.previous")} onClick={() => bus.skip(-1)}><SkipBack /></Button>
            <Button size="icon" variant="ghost" disabled={!state.name} aria-label={t(state.playing ? "music.pause" : "music.play")} onClick={() => bus.toggle()}>
              {state.loading ? <LoaderCircle className="animate-spin" /> : state.playing ? <Pause /> : <Play />}
            </Button>
            <Button size="icon" variant="ghost" disabled={!state.skippable} aria-label={t("music.next")} onClick={() => bus.skip(1)}><SkipForward /></Button>
            <Button size="icon" variant="ghost" disabled={!state.name} aria-label={t("music.stop")} onClick={() => bus.stop()}><Square /></Button>
          </div>
        </div>
        <label className="grid gap-1 text-sm font-medium">
          <span className="flex items-center justify-between"><span>{t("music.volume")}</span><span className="tabular-nums text-muted-foreground">{percent} %</span></span>
          <input type="range" min={0} max={100} step={1} value={percent} onChange={(event) => bus.setVolume(Number(event.target.value) / 100)} className="accent-gold" />
          <span className="text-xs font-normal text-muted-foreground">{t("music.volumeHint")}</span>
        </label>
        <details className="rounded-lg border border-border">
          <summary className="flex cursor-pointer items-center gap-2 px-3 py-2 text-sm font-semibold"><Headphones className="size-4 text-gold" />{t("music.meditation")}</summary>
          <ul className="grid max-h-52 overflow-y-auto border-t border-border p-1">
            {themes.map((track, i) => (
              <li key={track.id} className="grid">
                <button type="button" aria-pressed={state.id === track.id} className={row(state.id === track.id)} onClick={() => void bus.play(themes, i, true)}>{track.name}</button>
              </li>
            ))}
          </ul>
        </details>
        {state.imported.length > 0 && (
          <details open className="rounded-lg border border-border">
            <summary className="flex cursor-pointer items-center gap-2 px-3 py-2 text-sm font-semibold"><ListMusic className="size-4 text-gold" />{t("music.mine")} ({state.imported.length})</summary>
            <ul className="grid max-h-52 overflow-y-auto border-t border-border p-1">
              {state.imported.map((track) => (
                <li key={track.id} className="grid grid-cols-[minmax(0,1fr)_auto] items-center gap-1">
                  <button type="button" aria-pressed={state.id === track.id} className={row(state.id === track.id)} onClick={() => void bus.playImported(track.id)}>{track.name}</button>
                  <Button size="icon" variant="ghost" className="size-8 shrink-0" aria-label={t("music.remove").replace("{name}", track.name)} onClick={() => bus.removeImported(track.id)}><X /></Button>
                </li>
              ))}
            </ul>
          </details>
        )}
        <Button variant="outline" className="w-full justify-start" onClick={() => file.current?.click()}><FolderOpen />{t("music.import")}</Button>
        <input ref={file} type="file" accept="audio/*" multiple className="sr-only" aria-label={t("music.import")}
          onChange={(event) => { const picked = Array.from(event.target.files ?? []); event.target.value = ""; if (picked.length) void bus.addFiles(picked); }} />
      </PopoverContent>
    </Popover>
  );
}
