import * as Dialog from "@radix-ui/react-dialog";
import { ChevronLeft, ChevronRight, X } from "lucide-react";
import { useI18n } from "@/i18n/I18nProvider";
import { filmEmbed, filmThumb } from "@/lib/films";
import { playlistNeighbor, type PlaylistVideo } from "@/lib/film-playlists";

export function FilmPlaylistPlayer<T extends PlaylistVideo>({ playing, items, label, displayTitle, onSelect, onClose }: {
  playing: T; items: readonly T[]; label: string; displayTitle?: (item: T) => string; onSelect: (item: T) => void; onClose: () => void;
}) {
  const { t } = useI18n();
  const previous = playlistNeighbor(items, playing.id, -1);
  const next = playlistNeighbor(items, playing.id, 1);
  const position = items.findIndex((item) => item.id === playing.id) + 1;
  const buttonClass = "flex items-center gap-1 rounded-lg border px-3 py-2 text-sm disabled:opacity-40 focus-visible:outline-2 focus-visible:outline-ring";
  return (
    <Dialog.Root open onOpenChange={(open) => { if (!open) onClose(); }}>
      <Dialog.Portal>
        <Dialog.Overlay className="fixed inset-0 z-[200] bg-background" />
        <Dialog.Content aria-describedby={undefined} className="fixed inset-0 z-[201] flex min-h-0 flex-col bg-background text-foreground">
          <header className="grid grid-cols-[minmax(0,1fr)_auto] items-center gap-2 border-b p-3">
            <div className="min-w-0">
              <p className="truncate text-xs text-muted-foreground">{label} · {position} / {items.length}</p>
              <Dialog.Title className="truncate font-semibold">{playing.title}</Dialog.Title>
            </div>
            <Dialog.Close aria-label={t("films.close")} className="rounded-full p-2 focus-visible:outline-2 focus-visible:outline-ring"><X className="size-5" /></Dialog.Close>
          </header>
          <div className="flex min-h-0 flex-1 items-center justify-center">
            <iframe key={playing.id} src={filmEmbed(playing.id, playing.drive)} title={playing.title}
              referrerPolicy="strict-origin-when-cross-origin" className="aspect-video max-h-full w-full" allow="autoplay; encrypted-media; picture-in-picture; fullscreen" allowFullScreen />
          </div>
          <footer className="shrink-0 border-t p-3">
            <div className="flex items-center justify-between gap-2">
              <button type="button" className={buttonClass} disabled={!previous} onClick={() => { if (previous) onSelect(previous); }}><ChevronLeft className="size-4" />{t("films.previous")}</button>
              <p className="truncate text-xs text-muted-foreground">{t("films.playlist")}</p>
              <button type="button" className={buttonClass} disabled={!next} onClick={() => { if (next) onSelect(next); }}>{t("films.next")}<ChevronRight className="size-4" /></button>
            </div>
            <p className="mt-2 text-xs text-muted-foreground">{t("films.sequenceHint")}</p>
            <nav aria-label={t("films.playlist")} className="mt-2 flex gap-2 overflow-x-auto pb-1">
              {items.map((item, index) => (
                <button key={item.id} type="button" onClick={() => onSelect(item)} aria-label={`${t("films.watch")} : ${item.title}`} aria-current={item.id === playing.id ? "true" : undefined}
                  className={`w-36 shrink-0 overflow-hidden rounded-lg border text-left focus-visible:outline-2 focus-visible:outline-ring ${item.id === playing.id ? "border-primary bg-accent" : "border-border"}`}>
                  <img src={filmThumb(item.id, item.drive)} referrerPolicy="no-referrer" alt="" loading="lazy" width={160} height={90} className="aspect-video w-full object-cover" />
                  <span className="block p-1.5"><span className="preaching-card-title text-xs">{index + 1}. {displayTitle ? displayTitle(item) : item.title}</span></span>
                </button>
              ))}
            </nav>
          </footer>
        </Dialog.Content>
      </Dialog.Portal>
    </Dialog.Root>
  );
}