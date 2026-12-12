import { createFileRoute } from "@tanstack/react-router";
import { AppScreen } from "@/components/layout/AppScreen";
import { useI18n } from "@/i18n/I18nProvider";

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
  return (
    <AppScreen title={t("tile.film")} subtitle={t("space.film.hint")}>
      <p className="card-premium surface-dawn p-6 text-center text-muted-foreground">{t("space.soon")}</p>
    </AppScreen>
  );
}
