import { createFileRoute } from "@tanstack/react-router";
import { AppScreen } from "@/components/layout/AppScreen";
import { useI18n } from "@/i18n/I18nProvider";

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
  return (
    <AppScreen title={t("tile.superbook")} subtitle={t("space.superbook.hint")}>
      <p className="card-premium surface-dawn p-6 text-center text-muted-foreground">{t("space.soon")}</p>
    </AppScreen>
  );
}
