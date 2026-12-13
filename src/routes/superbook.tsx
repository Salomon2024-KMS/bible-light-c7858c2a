import { createFileRoute } from "@tanstack/react-router";
import { AppScreen } from "@/components/layout/AppScreen";
import { useState } from "react";
import { Play } from "lucide-react";
import { FilmPlaylistPlayer } from "@/components/FilmPlaylistPlayer";
import { useI18n } from "@/i18n/I18nProvider";
import { FILMS, filmThumb } from "@/lib/films";
import { SUPERBOOK_EPISODES, SUPERBOOK_MARATHONS } from "@/lib/superbook";

type Item = { id: string; title: string; duration: string; label?: string };

export const Route = createFileRoute("/superbook")({
  staticData: { sitemap: true },
  head: () => ({
    meta: [
      { title: "Superbook pour enfants | Bible Light" },
      { name: "description", content: "Espace Superbook pour les enfants." },
      { property: "og:title", content: "Superbook pour enfants | Bible Light" },
      { property: "og:description", content: "Espace Superbook pour les enfants." },
      { property: "og:type", content: "website" },
      { name: "twitter:card", content: "summary" },
    ],
  }),
  component: SuperbookPage,
});

function SuperbookPage() {
  const { t } = useI18n();
  const [playing, setPlaying] = useState<Item | null>(null);
  const [playlist, setPlaylist] = useState<Item[]>([]);
  const [playlistLabel, setPlaylistLabel] = useState("");
  const seasons = [1, 2, 3];
  const childrenFilms = FILMS.filter((film) => film.section === "kids");
  const card = (item: Item, items: Item[], label: string) => (
    <button key={item.id} type="button" onClick={() => { setPlaying(item); setPlaylist(items); setPlaylistLabel(label); }} aria-label={`${t("films.watch")} : ${item.title}`} className="card-premium overflow-hidden text-left">
      <span className="relative block aspect-video bg-muted">
        <img src={filmThumb(item.id)} alt="" loading="lazy" className="size-full object-cover" />
        <span className="absolute inset-0 flex items-center justify-center">
          <span className="rounded-full bg-black/60 p-3 text-white"><Play className="size-5 fill-current" /></span>
        </span>
        <span className="absolute bottom-1 right-1 rounded bg-black/70 px-1.5 text-xs text-white">{item.duration}</span>
      </span>
      <span className="block p-2">
        {item.label && <span className="block text-xs text-muted-foreground">{item.label}</span>}
        <span className="line-clamp-2 block text-sm font-semibold">{item.title}</span>
      </span>
    </button>
  );
  return (
    <AppScreen title={t("tile.superbook")} subtitle={t("space.superbook.hint")}>
      {playing && (
        <FilmPlaylistPlayer playing={playing} items={playlist} label={playlistLabel} onSelect={setPlaying} onClose={() => setPlaying(null)} />
      )}
      <p className="mb-4 text-xs text-muted-foreground">{t("films.online")}</p>
      <section className="mb-6">
        <h2 className="mb-3 font-display text-lg font-semibold">{t("superbook.films")}</h2>
        <div className="grid grid-cols-2 gap-3 sm:grid-cols-3">{childrenFilms.map((film) => card(film, childrenFilms, t("superbook.films")))}</div>
      </section>
      {seasons.map((s) => (
        <section key={s} className="mb-6">
          <h2 className="mb-3 font-display text-lg font-semibold">{t("superbook.season")} {s}</h2>
          <div className="grid grid-cols-2 gap-3 sm:grid-cols-3">
            {SUPERBOOK_EPISODES.filter((e) => e.season === s).map((e) => card({ ...e, label: `${t("superbook.episode")} ${e.episode}` }, SUPERBOOK_EPISODES.filter((e) => e.season === s), `${t("superbook.season")} ${s}`))}
          </div>
        </section>
      ))}
      <section className="mb-6">
        <h2 className="mb-3 font-display text-lg font-semibold">{t("superbook.marathons")}</h2>
        <div className="grid grid-cols-2 gap-3 sm:grid-cols-3">{SUPERBOOK_MARATHONS.map((m) => card(m, SUPERBOOK_MARATHONS, t("superbook.marathons")))}</div>
      </section>
    </AppScreen>
  );
}
