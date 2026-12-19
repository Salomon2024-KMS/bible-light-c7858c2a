import { createFileRoute, Link, notFound } from "@tanstack/react-router";
import { useState } from "react";
import * as Dialog from "@radix-ui/react-dialog";
import { ArrowLeft, ListVideo, BookOpen, Play, X, ExternalLink } from "lucide-react";
import { AppScreen } from "@/components/layout/AppScreen";
import { useI18n } from "@/i18n/I18nProvider";
import { PREACHERS, filmThumb } from "@/lib/films";
import { FilmPlaylistPlayer } from "@/components/FilmPlaylistPlayer";
import { ATHOMS_PLAYLISTS, ATHOMS_VIDEOS, ATHOMS_ANALYSIS_IDS, preachingPlaylistEmbed } from "@/lib/preaching";

export const Route = createFileRoute("/films_/predication_/$preacher")({
  staticData: { sitemap: false },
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

function PreacherPage() {
  const { t } = useI18n();
  const { preacher } = Route.useLoaderData();
  const [playing, setPlaying] = useState<(typeof ATHOMS_VIDEOS)[number] | null>(null);
  const [playlist, setPlaylist] = useState<(typeof ATHOMS_PLAYLISTS)[number] | null>(null);
  const isAthoms = preacher.id === "athoms-mbuma";
  const sermons = ATHOMS_VIDEOS.filter((video) => !ATHOMS_ANALYSIS_IDS.has(video.id));
  const analyses = ATHOMS_VIDEOS.filter((video) => ATHOMS_ANALYSIS_IDS.has(video.id));
  return (
    <AppScreen title={preacher.name} subtitle={t(preacher.titleKey)}>
      {playing && <FilmPlaylistPlayer playing={playing} items={ATHOMS_ANALYSIS_IDS.has(playing.id) ? analyses : sermons} label={preacher.name} onSelect={setPlaying} onClose={() => setPlaying(null)} />}
      <Dialog.Root open={playlist !== null} onOpenChange={(open) => { if (!open) setPlaylist(null); }}>
        {playlist && <Dialog.Portal>
          <Dialog.Overlay className="fixed inset-0 z-[200] bg-background" />
          <Dialog.Content aria-describedby={undefined} className="fixed inset-0 z-[201] flex flex-col bg-background text-foreground">
            <header className="grid grid-cols-[minmax(0,1fr)_auto] items-center gap-3 border-b p-4">
              <Dialog.Title className="font-semibold">{playlist.title}</Dialog.Title>
              <Dialog.Close aria-label={t("films.close")} className="rounded-full p-2 focus-visible:outline-2 focus-visible:outline-ring"><X className="size-5" /></Dialog.Close>
            </header>
            <div className="flex min-h-0 flex-1 items-center justify-center">
              <iframe src={preachingPlaylistEmbed(playlist.id)} title={playlist.title} className="aspect-video max-h-full w-full" allow="autoplay; encrypted-media; picture-in-picture; fullscreen" allowFullScreen />
            </div>
            <a href={`https://www.youtube.com/playlist?list=${playlist.id}`} target="_blank" rel="noopener noreferrer" className="flex items-center justify-center gap-2 border-t p-4 text-sm text-primary"><ExternalLink className="size-4" />{t("films.preaching.youtube")}</a>
          </Dialog.Content>
        </Dialog.Portal>}
      </Dialog.Root>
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
      {isAthoms && <section className="space-y-3">
        <h2 className="font-display text-xl font-semibold">{t("films.playlists")}</h2>
        <div className="grid gap-3 sm:grid-cols-2">
          {ATHOMS_PLAYLISTS.map((item) => <button key={item.id} type="button" onClick={() => setPlaylist(item)} className="flex items-center gap-3 rounded-2xl border border-border bg-card p-5 text-left hover:border-gold focus-visible:outline-2 focus-visible:outline-ring">
            <ListVideo aria-hidden="true" className="size-8 shrink-0 text-gold" />
            <span className="min-w-0 flex-1 font-semibold">{item.title}</span><Play aria-hidden="true" className="size-5 shrink-0" />
          </button>)}
        </div>
        <p className="text-xs text-muted-foreground">{t("films.preaching.youtubeHint")}</p>
      </section>}
      <div className="grid gap-4 sm:grid-cols-2">
        {([{ key: "sermons", Icon: ListVideo }, { key: "analyses", Icon: BookOpen }] as const).map(({ key, Icon }) => (
          <section key={key} className="space-y-3 rounded-2xl border border-border bg-card p-5">
            <Icon aria-hidden="true" className="size-6 text-gold" />
            <h2 className="font-display text-lg font-semibold">{t(`films.preaching.${key}`)}</h2>
            {isAthoms ? <ol className="space-y-2">
              {(key === "analyses" ? analyses : sermons).map((video, index) => <li key={video.id}>
                <button type="button" aria-label={`${t("films.watch")} : ${video.title}`} onClick={() => setPlaying(video)} className="grid w-full grid-cols-[5rem_minmax(0,1fr)] items-center gap-3 rounded-xl border border-border p-2 text-left hover:bg-accent focus-visible:outline-2 focus-visible:outline-ring">
                  <img src={filmThumb(video.id)} alt="" width={160} height={90} loading="lazy" referrerPolicy="no-referrer" className="aspect-video w-full rounded-lg object-cover" />
                  <span className="min-w-0"><span className="line-clamp-3 block text-sm font-semibold">{index + 1}. {video.title}</span><span className="mt-1 block text-xs text-muted-foreground">{video.source}</span></span>
                </button>
                <a href={`https://www.youtube.com/watch?v=${video.id}`} target="_blank" rel="noopener noreferrer" className="mt-1 inline-flex items-center gap-1 px-2 text-xs text-primary underline focus-visible:outline-2 focus-visible:outline-ring">
                  <ExternalLink aria-hidden="true" className="size-3" />{t("films.preaching.youtube")}
                </a>
              </li>)}
            </ol> : <p className="text-sm text-muted-foreground">{t("films.preaching.empty")}</p>}
          </section>
        ))}
      </div>
    </AppScreen>
  );
}