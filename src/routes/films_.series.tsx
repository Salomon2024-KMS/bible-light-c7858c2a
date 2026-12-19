import { createFileRoute, Link } from "@tanstack/react-router";
import { AppScreen } from "@/components/layout/AppScreen";
import { ArrowLeft, ListVideo } from "lucide-react";
import { useI18n } from "@/i18n/I18nProvider";
import { FILMS, FILM_SECTIONS, filmThumb, playlistCover } from "@/lib/films";

export const Route = createFileRoute("/films_/series")({
  staticData: { sitemap: true },
  head: () => ({
    meta: [
      { title: "Série et film | Light Films — Bible Light" },
      { name: "description", content: "Films et vidéos bibliques de Bible Light." },
      { property: "og:title", content: "Série et film | Light Films — Bible Light" },
      { property: "og:description", content: "Films et vidéos bibliques de Bible Light." },
      { property: "og:type", content: "website" },
      { name: "twitter:card", content: "summary" },
    ],
  }),
  component: FilmsPage,
});

function FilmsPage() {
  const { t } = useI18n();
  return (
    <AppScreen title={t("films.series")} subtitle={t("films.series.hint")}>
      <Link to="/films" className="inline-flex items-center gap-2 text-sm text-primary focus-visible:outline-2 focus-visible:outline-ring">
        <ArrowLeft className="size-4" />{t("films.backHub")}
      </Link>
      <p className="mb-4 text-xs text-muted-foreground">{t("films.online")}</p>
      <h2 className="font-display text-lg font-semibold">{t("films.playlists")}</h2>
      <div className="grid grid-cols-2 gap-4">
        {FILM_SECTIONS.map((section, index) => {
          const items = FILMS.filter((film) => film.section === section);
          const cover = playlistCover(items);
          if (!cover) return null;
          const title = t(`films.section.${section}`);
          return (
            <Link key={section} to="/films/$playlist" params={{ playlist: section }}
              aria-label={`${t("films.openPlaylist")} : ${title}`}
              className="group min-w-0 rounded-xl text-left focus-visible:outline-2 focus-visible:outline-ring">
              <div className="mx-3 h-1 rounded-t-lg bg-muted-foreground/30" />
              <div className="mx-1 h-1 rounded-t-lg bg-muted" />
              <div className="card-premium overflow-hidden">
                <span className="relative block aspect-video bg-muted">
                  <img src={filmThumb(cover.id, cover.drive)} referrerPolicy="no-referrer" alt="" width={640} height={360}
                    loading={index === 0 ? "eager" : "lazy"} fetchPriority={index === 0 ? "high" : "auto"}
                    className="size-full object-cover" />
                  <span className="absolute bottom-0 inset-x-0 flex items-center justify-end gap-1 bg-background/90 px-2 py-1 text-xs font-medium">
                    <ListVideo className="size-4" />{items.length} {t("films.videos")}
                  </span>
                </span>
                <span className="block p-3">
                  <span className="line-clamp-2 block text-sm font-semibold">{title}</span>
                  <span className="mt-1 block text-xs text-muted-foreground">{t("films.openPlaylist")}</span>
                </span>
              </div>
            </Link>
          );
        })}
      </div>
    </AppScreen>
  );
}
