import { createFileRoute, Link, notFound } from "@tanstack/react-router";
import { useState } from "react";
import { ArrowLeft, Play } from "lucide-react";
import { AppScreen } from "@/components/layout/AppScreen";
import { FilmPlaylistPlayer } from "@/components/FilmPlaylistPlayer";
import { useI18n } from "@/i18n/I18nProvider";
import { FILMS, FILM_SECTIONS, filmThumb, playlistCover, type Film } from "@/lib/films";

export const Route = createFileRoute("/films_/$playlist")({
  staticData: { sitemap: false },
  loader: ({ params }) => {
    const section = FILM_SECTIONS.find((item) => item === params.playlist);
    if (!section) throw notFound();
    return { section, items: FILMS.filter((film) => film.section === section) };
  },
  head: ({ loaderData }) => {
    const title = `${loaderData?.items[0]?.title ?? "Playlist"} | Light Films`;
    return { meta: [
      { title }, { name: "description", content: "Les vidéos de cette playlist biblique dans l’ordre." },
      { property: "og:title", content: title },
      { property: "og:description", content: "Les vidéos de cette playlist biblique dans l’ordre." },
      { property: "og:type", content: "website" }, { name: "twitter:card", content: "summary" },
    ] };
  },
  component: PlaylistPage,
  notFoundComponent: PlaylistMissing,
  errorComponent: PlaylistMissing,
});

function PlaylistMissing() {
  const { t } = useI18n();
  return <AppScreen title={t("films.playlists")}><Link to="/films/series" className="text-primary underline">{t("films.backPlaylists")}</Link></AppScreen>;
}

function PlaylistPage() {
  const { t } = useI18n();
  const { section, items } = Route.useLoaderData();
  const [playing, setPlaying] = useState<Film | null>(null);
  const cover = playlistCover(items);
  const title = t(`films.section.${section}`);
  return (
    <AppScreen title={title} subtitle={`${items.length} ${t("films.videos")}`}>
      {playing && <FilmPlaylistPlayer playing={playing} items={items} label={title} onSelect={setPlaying} onClose={() => setPlaying(null)} />}
      <Link to="/films/series" className="inline-flex items-center gap-2 rounded-lg text-sm text-primary focus-visible:outline-2 focus-visible:outline-ring">
        <ArrowLeft className="size-4" />{t("films.backPlaylists")}
      </Link>
      {cover && <section className="card-premium overflow-hidden">
        <img src={filmThumb(cover.id, cover.drive)} referrerPolicy="no-referrer" alt="" width={640} height={360} fetchPriority="high" className="aspect-video w-full object-cover" />
        <div className="space-y-3 p-4">
          <h2 className="font-display text-xl font-semibold">{title}</h2>
          <p className="text-xs text-muted-foreground">{t("films.online")}</p>
          <button type="button" onClick={() => setPlaying(items[0] ?? null)} className="inline-flex items-center gap-2 rounded-lg bg-primary px-4 py-2 text-sm font-semibold text-primary-foreground focus-visible:outline-2 focus-visible:outline-ring">
            <Play className="size-4" />{t("films.playAll")}
          </button>
        </div>
      </section>}
      <h2 className="font-semibold">{t("films.playlist")}</h2>
      <ol className="space-y-2">
        {items.map((film, index) => <li key={film.id}>
          <button type="button" onClick={() => setPlaying(film)} aria-label={`${t("films.watch")} : ${film.title}`}
            className="grid w-full grid-cols-[1.25rem_6rem_minmax(0,1fr)] items-center gap-2 rounded-xl border border-border p-2 text-left focus-visible:outline-2 focus-visible:outline-ring">
            <span className="text-center text-xs text-muted-foreground">{index + 1}</span>
            <img src={filmThumb(film.id, film.drive)} referrerPolicy="no-referrer" alt="" width={160} height={90} loading="lazy" className="aspect-video w-full rounded-md object-cover" />
            <span className="min-w-0">
              <span className="line-clamp-3 block text-sm font-semibold">{film.title}</span>
              <span className="mt-1 block text-xs text-muted-foreground">{film.duration}</span>
            </span>
          </button>
        </li>)}
      </ol>
    </AppScreen>
  );
}