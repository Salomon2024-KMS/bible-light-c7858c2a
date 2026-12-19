import { createFileRoute } from "@tanstack/react-router";
import { AppScreen } from "@/components/layout/AppScreen";
import { NavigationTile } from "@/components/ui/NavigationTile";
import { Clapperboard, Mic } from "lucide-react";
import { useI18n } from "@/i18n/I18nProvider";

export const Route = createFileRoute("/films")({
  staticData: { sitemap: true },
  head: () => ({
    meta: [
      { title: "Light Films | Bible Light" },
      { name: "description", content: "Choisissez Série et film ou Prédication dans Light Films." },
      { property: "og:title", content: "Light Films | Bible Light" },
      { property: "og:description", content: "Séries, films bibliques et espace Prédication de Bible Light." },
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
      <div className="grid grid-cols-2 gap-4">
        <NavigationTile to="/films/series" icon={({ size = 34 }) => <Clapperboard size={size} />} title={t("films.series")} />
        <NavigationTile to="/films/predication" icon={({ size = 34 }) => <Mic size={size} />} title={t("films.preaching")} />
      </div>
    </AppScreen>
  );
}
