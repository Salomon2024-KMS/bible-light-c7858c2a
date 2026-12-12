import { createFileRoute } from "@tanstack/react-router";
import { AppScreen } from "@/components/layout/AppScreen";
import { useState } from "react";
import { Play, X } from "lucide-react";
import { useI18n } from "@/i18n/I18nProvider";
import { FILMS, FILM_SECTIONS, filmEmbed, filmThumb, type Film } from "@/lib/films";

export const Route = createFileRoute("/films")({
  staticData: { sitemap: true },
  head: () => ({
    meta: [
      { title: "Light film | Bible Light" },
      { name: "description", content: "Films et vidéos bibliques de Bible Light." },
      { property: "og:title", content: "Light film | Bible Light" },
      { property: "og:description", content: "Films et vidéos bibliques de Bible Light." },
      { property: "og:type", content: "website" },
      { name: "twitter:card", content: "summary" },
    ],
  }),
  component: FilmsPage,
});

function FilmsPage() {
  const { t } = useI18n();
  const [playing, setPlaying] = useState<Film | null>(null);
  return (
    <AppScreen title={t("tile.film")} subtitle={t("space.film.hint")}>
      {playing && (
        <div className="fixed inset-0 z-[200] flex flex-col bg-black" role="dialog" aria-label={playing.title}>
          <div className="grid grid-cols-[minmax(0,1fr)_auto] items-center gap-2 p-3 text-white">
            <p className="truncate font-semibold">{playing.title}</p>
            <button type="button" onClick={() => setPlaying(null)} aria-label={t("films.close")} className="rounded-full bg-white/15 p-2">
              <X className="size-5" />
            </button>
          </div>
          <div className="flex flex-1 items-center justify-center">
            <iframe
              src={filmEmbed(playing.id, playing.drive)}
              title={playing.title}
              className="aspect-video w-full max-h-full"
              allow="autoplay; encrypted-media; picture-in-picture; fullscreen"
              allowFullScreen
            />
          </div>
        </div>
      )}
      <p className="mb-4 text-xs text-muted-foreground">{t("films.online")}</p>
      {FILM_SECTIONS.map((section) => (
        <section key={section} className="mb-6">
          <h2 className="mb-3 font-display text-lg font-semibold">{t(`films.section.${section}`)}</h2>
          <div className="grid grid-cols-2 gap-3 sm:grid-cols-3">
            {FILMS.filter((f) => f.section === section).map((film) => (
              <button
                key={film.id}
                type="button"
                onClick={() => setPlaying(film)}
                aria-label={`${t("films.watch")} : ${film.title}`}
                className="card-premium overflow-hidden text-left"
              >
                <span className="relative block aspect-video bg-muted">
                  <img src={filmThumb(film.id, film.drive)} alt="" loading="lazy" className="size-full object-cover" />
                  <span className="absolute inset-0 flex items-center justify-center">
                    <span className="rounded-full bg-black/60 p-3 text-white"><Play className="size-5 fill-current" /></span>
                  </span>
                  <span className="absolute bottom-1 right-1 rounded bg-black/70 px-1.5 text-xs text-white">{film.duration}</span>
                </span>
                <span className="block p-2">
                  <span className="line-clamp-2 block text-sm font-semibold">{film.title}</span>
                  <span className="block truncate text-xs text-muted-foreground">{film.source}</span>
                </span>
              </button>
            ))}
          </div>
        </section>
      ))}
    </AppScreen>
  );
}
