import { createFileRoute } from "@tanstack/react-router";
import { AppScreen } from "@/components/layout/AppScreen";
import { useState } from "react";
import { Play, X } from "lucide-react";
import { useI18n } from "@/i18n/I18nProvider";
import { filmEmbed, filmThumb } from "@/lib/films";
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
  const seasons = [1, 2, 3];
  const card = (item: Item) => (
    <button key={item.id} type="button" onClick={() => setPlaying(item)} aria-label={`${t("films.watch")} : ${item.title}`} className="card-premium overflow-hidden text-left">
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
        <div className="fixed inset-0 z-[200] flex flex-col bg-black" role="dialog" aria-label={playing.title}>
          <div className="grid grid-cols-[minmax(0,1fr)_auto] items-center gap-2 p-3 text-white">
            <p className="truncate font-semibold">{playing.title}</p>
            <button type="button" onClick={() => setPlaying(null)} aria-label={t("films.close")} className="rounded-full bg-white/15 p-2"><X className="size-5" /></button>
          </div>
          <div className="flex flex-1 items-center justify-center">
            <iframe src={filmEmbed(playing.id)} title={playing.title} className="aspect-video w-full max-h-full" allow="autoplay; encrypted-media; picture-in-picture; fullscreen" allowFullScreen />
          </div>
        </div>
      )}
      <p className="mb-4 text-xs text-muted-foreground">{t("films.online")}</p>
      {seasons.map((s) => (
        <section key={s} className="mb-6">
          <h2 className="mb-3 font-display text-lg font-semibold">{t("superbook.season")} {s}</h2>
          <div className="grid grid-cols-2 gap-3 sm:grid-cols-3">
            {SUPERBOOK_EPISODES.filter((e) => e.season === s).map((e) => card({ ...e, label: `${t("superbook.episode")} ${e.episode}` }))}
          </div>
        </section>
      ))}
      <section className="mb-6">
        <h2 className="mb-3 font-display text-lg font-semibold">{t("superbook.marathons")}</h2>
        <div className="grid grid-cols-2 gap-3 sm:grid-cols-3">{SUPERBOOK_MARATHONS.map((m) => card(m))}</div>
      </section>
    </AppScreen>
  );
}
