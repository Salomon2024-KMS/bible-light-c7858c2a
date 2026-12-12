import { createFileRoute } from "@tanstack/react-router";
import { AppScreen } from "@/components/layout/AppScreen";
import { useI18n } from "@/i18n/I18nProvider";

export const Route = createFileRoute("/comprendre")({
  staticData: { sitemap: true },
  head: () => ({
    meta: [
      { title: "Comprendre la Bible | Bible Light" },
      { name: "description", content: "Cours bibliques : exégèse, herméneutique, homélie et sémantique." },
      { property: "og:title", content: "Comprendre la Bible | Bible Light" },
      { property: "og:description", content: "Cours bibliques : exégèse, herméneutique, homélie et sémantique." },
      { property: "og:type", content: "website" },
      { name: "twitter:card", content: "summary" },
    ],
  }),
  component: UnderstandPage,
});

function UnderstandPage() {
  const { t } = useI18n();
  return (
    <AppScreen title={t("tile.understand")} subtitle={t("space.understand.hint")}>
      <p className="card-premium surface-dawn p-6 text-center text-muted-foreground">{t("space.soon")}</p>
    </AppScreen>
  );
}
