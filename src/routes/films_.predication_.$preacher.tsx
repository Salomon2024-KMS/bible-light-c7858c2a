import { createFileRoute, Link, notFound } from "@tanstack/react-router";
import { useState } from "react";
import { ArrowLeft, ListVideo, Play } from "lucide-react";
import { AppScreen } from "@/components/layout/AppScreen";
import { useI18n } from "@/i18n/I18nProvider";
import { PREACHERS, filmThumb } from "@/lib/films";
import { FilmPlaylistPlayer } from "@/components/FilmPlaylistPlayer";
import { preachingCardTitle, preachingPlaylists, type PreachingVideo } from "@/lib/preaching-catalog";

export const Route = createFileRoute("/films_/predication_/$preacher")({
  staticData: { sitemap: false },
  validateSearch: (search: Record<string, unknown>): { playlist?: string } =>
    typeof search["playlist"] === "string" ? { playlist: search["playlist"] } : {},
  loader: ({ params }) => {
    const preacher = PREACHERS.find((item) => item.id === params.preacher);
    if (!preacher) throw notFound();
    return { preacher };
  },
  head: ({ loaderData }) => {
    const title = `${loaderData?.preacher.name ?? "Prédication"} | Light Films — Bible Light`;
    const description = "Playlists de prédications et analyses, organisées par thème.";
    return { meta: [
      { title }, { name: "description", content: description },
      { property: "og:title", content: title }, { property: "og:description", content: description },
      { property: "og:type", content: "website" }, { name: "twitter:card", content: "summary" },
    ] };
  },
  component: PreacherPage,
  notFoundComponent: PreacherMissing,
  errorComponent: PreacherMissing,
});

function PreacherMissing() {
  const { t } = useI18n();
  return <AppScreen title={t("films.preaching")}><Link to="/films/predication" className="text-primary underline">{t("films.preaching.back")}</Link></AppScreen>;
}

const videoLength = (seconds: number) => {
  const hours = Math.floor(seconds / 3600);
  const minutes = Math.floor((seconds % 3600) / 60);
  return hours ? `${hours} h ${String(minutes).padStart(2, "0")}` : `${minutes} min`;
};

function PreacherPage() {
  const { t } = useI18n();
  const { preacher } = Route.useLoaderData();
  const [playing, setPlaying] = useState<PreachingVideo | null>(null);
  const search = Route.useSearch();
  const playlists = preachingPlaylists(preacher.id);
  const playlist = playlists.find((item) => item.id === search.playlist);
  return (
    <AppScreen title={preacher.name} subtitle={t(preacher.titleKey)}>
      {playing && playlist && <FilmPlaylistPlayer playing={playing} items={playlist.videos} label={t(playlist.titleKey)} displayTitle={preachingCardTitle} onSelect={setPlaying} onClose={() => setPlaying(null)} />}
      <Link to="/films/predication" className="inline-flex items-center gap-2 text-sm text-primary focus-visible:outline-2 focus-visible:outline-ring">
        <ArrowLeft className="size-4" />{t("films.preaching.back")}
      </Link>
      <div className="overflow-hidden rounded-2xl border border-border bg-card sm:grid sm:grid-cols-[minmax(0,1fr)_minmax(0,1fr)]">
        <img src={preacher.portrait} alt={preacher.name} width={600} height={450} fetchPriority="high"
          style={{ objectPosition: preacher.position }} className="aspect-[4/3] w-full object-cover" />
        <div className="flex flex-col justify-center gap-3 p-5 sm:p-8">
          <p className="text-xs font-semibold uppercase tracking-widest text-muted-foreground">{t(preacher.titleKey)}</p>
          <h2 className="font-display text-2xl font-semibold">{preacher.name}</h2>
          <p className="text-sm text-muted-foreground">{t("films.preaching.organized")}</p>
        </div>
      </div>
      <section className="space-y-3">
        {playlist ? <>
          <Link to="/films/predication/$preacher" params={{ preacher: preacher.id }} search={{}} className="inline-flex items-center gap-2 text-sm text-primary focus-visible:outline-2 focus-visible:outline-ring">
            <ArrowLeft className="size-4" />{t("films.backPlaylists")}
          </Link>
          <div className="flex flex-wrap items-center justify-between gap-3">
            <h2 className="font-display text-xl font-semibold">{t(playlist.titleKey)}</h2>
            <button type="button" onClick={() => { const first = playlist.videos[0]; if (first) setPlaying(first); }} className="inline-flex items-center gap-2 rounded-xl border border-border bg-card px-4 py-2 text-sm focus-visible:outline-2 focus-visible:outline-ring">
              <Play className="size-4" />{t("films.playAll")}
            </button>
          </div>
          <p className="text-xs text-muted-foreground">{playlist.videos.length} {t("films.videos")} · {t("films.online")}</p>
          {playlist.original && <p className="text-xs font-semibold text-primary">{t("films.preaching.originalEnglish")}</p>}
          <ol className="grid grid-cols-2 gap-3 lg:grid-cols-3">
            {playlist.videos.map((video, index) => <li key={video.id} className="min-w-0">
              <button type="button" aria-label={`${t("films.watch")} : ${video.title}`} onClick={() => setPlaying(video)} className="flex h-full w-full flex-col overflow-hidden rounded-2xl border border-border bg-card text-left hover:border-gold focus-visible:outline-2 focus-visible:outline-ring">
                <span className="relative block aspect-video w-full overflow-hidden bg-muted">
                  <img src={filmThumb(video.id)} alt="" width={480} height={270} loading="lazy" referrerPolicy="no-referrer" className="size-full object-cover" />
                  <span className="absolute left-2 top-2 rounded-md bg-card/90 px-1.5 py-0.5 text-xs font-semibold tabular-nums">{index + 1}</span>
                  {video.duration ? <span className="absolute bottom-2 right-2 rounded-md bg-card/90 px-1.5 py-0.5 text-xs tabular-nums">{videoLength(video.duration)}</span> : null}
                  <span className="absolute inset-0 grid place-items-center"><span className="grid size-10 place-items-center rounded-full bg-card/85 text-primary"><Play aria-hidden="true" className="size-5" /></span></span>
                </span>
                <span className="block w-full min-w-0 space-y-1 p-2.5 sm:p-3">
                  <span data-testid="preaching-card-title" className="preaching-card-title text-sm font-semibold">{preachingCardTitle(video)}</span>
                  <span className="block truncate text-xs text-muted-foreground">{video.source}</span>
                </span>
              </button>
            </li>)}
          </ol>
        </> : <>
          <h2 className="font-display text-xl font-semibold">{t("films.playlists")}</h2>
          <p className="text-sm text-muted-foreground">{t(preacher.id === "athoms-mbuma" ? "films.preaching.athomsOnly" : preacher.id === "jacques-amessan" ? "films.preaching.jacquesOnly" : "films.preaching.suppliedPlaylist")}</p>
          <div className="grid gap-3 sm:grid-cols-2">
            {playlists.map((item) => <Link key={item.id} to="/films/predication/$preacher" params={{ preacher: preacher.id }} search={{ playlist: item.id }} className="overflow-hidden rounded-2xl border border-border bg-card text-left hover:border-gold focus-visible:outline-2 focus-visible:outline-ring">
              <div className="relative aspect-video overflow-hidden bg-muted">
                <img src={filmThumb(item.videos[0]?.id ?? "")} alt="" width={480} height={270} loading="lazy" referrerPolicy="no-referrer" className="size-full object-cover" />
                <span className="absolute bottom-2 right-2 inline-flex items-center gap-1 rounded-lg bg-card/90 px-2 py-1 text-xs font-semibold"><ListVideo aria-hidden="true" className="size-4" />{item.videos.length} {t("films.videos")}</span>
              </div>
              <span className="block space-y-2 p-4"><span className="preaching-card-title font-semibold">{t(item.titleKey)}</span>{item.original && <span className="block text-xs text-muted-foreground">{t("films.preaching.originalEnglish")}</span>}<span className="inline-flex items-center gap-2 text-xs text-primary"><Play aria-hidden="true" className="size-4" />{t("films.openPlaylist")}</span></span>
            </Link>)}
          </div>
        </>}
      </section>
    </AppScreen>
  );
}