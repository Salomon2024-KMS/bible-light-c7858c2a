import { createFileRoute, Link } from "@tanstack/react-router";
import { ArrowLeft, Mic } from "lucide-react";
import { AppScreen } from "@/components/layout/AppScreen";
import { useI18n } from "@/i18n/I18nProvider";

export const Route = createFileRoute("/films_/predication")({
  staticData: { sitemap: true },
  head: () => ({
    meta: [
      { title: "Prédication | Light Films — Bible Light" },
      { name: "description", content: "L’espace Prédication de Light Films : les contenus sont en préparation." },
      { property: "og:title", content: "Prédication | Light Films — Bible Light" },
      { property: "og:description", content: "L’espace Prédication de Bible Light, en préparation." },
      { property: "og:type", content: "website" },
      { name: "twitter:card", content: "summary" },
    ],
  }),
  component: PreachingPage,
});

function PreachingPage() {
  const { t } = useI18n();
  return (
    <AppScreen title={t("films.preaching")}>
      <Link to="/films" className="inline-flex items-center gap-2 text-sm text-primary focus-visible:outline-2 focus-visible:outline-ring">
        <ArrowLeft className="size-4" />{t("films.backHub")}
      </Link>
      <section className="card-premium flex flex-col items-center gap-3 p-6 text-center">
        <Mic aria-hidden="true" className="size-10 text-gold" />
        <h2 className="font-display text-lg font-semibold">{t("films.preaching.pending")}</h2>
        <p className="text-sm text-muted-foreground">{t("films.preaching.hint")}</p>
      </section>
    </AppScreen>
  );
}
