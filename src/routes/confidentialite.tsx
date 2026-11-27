import { createFileRoute, Link } from "@tanstack/react-router";
import { AppScreen } from "@/components/layout/AppScreen";
import { useI18n } from "@/i18n/I18nProvider";
import type { TranslationKey } from "@/i18n/locales";

export const Route = createFileRoute("/confidentialite")({
  staticData: { sitemap: true },
  head: () => ({
    meta: [
      { title: "Politique de confidentialité et mentions légales — Bible Light" },
      { name: "description", content: "Données collectées, droits des utilisateurs et mentions légales de l'application Bible Light." },
      { property: "og:title", content: "Confidentialité et mentions légales — Bible Light" },
      { property: "og:description", content: "Comment Bible Light protège vos données et qui édite l'application." },
      { property: "og:type", content: "article" },
      { name: "twitter:card", content: "summary" },
    ],
  }),
  component: PrivacyPage,
});

const sections: { h: TranslationKey; p: TranslationKey[] }[] = [
  { h: "privacy.legal.title", p: ["privacy.legal.body"] },
  { h: "privacy.data.title", p: ["privacy.data.body"] },
  { h: "privacy.free.title", p: ["privacy.free.body"] },
  { h: "privacy.services.title", p: ["privacy.services.body"] },
  { h: "privacy.local.title", p: ["privacy.local.body"] },
  { h: "privacy.analytics.title", p: ["privacy.analytics.body", "privacy.analytics.choice"] },
  { h: "privacy.hosting.title", p: ["privacy.hosting.body"] },
  { h: "privacy.rights.title", p: ["privacy.rights.body"] },
  { h: "privacy.sources.title", p: ["privacy.sources.body"] },
];

function PrivacyPage() {
  const { t } = useI18n();
  return (
    <AppScreen title={t("privacy.title")} subtitle={t("privacy.subtitle")}>
      {sections.map((s) => (
        <section key={s.h} className="space-y-2 border-b border-border py-5">
          <h2 className="font-semibold text-foreground">{t(s.h)}</h2>
          {s.p.map((key) => <p key={key} className="text-sm text-muted-foreground">{t(key)}</p>)}
          {s.h === "privacy.analytics.title" && (
            <a href="https://lovable.dev/privacy" className="text-sm text-primary underline">{t("privacy.analytics.link")}</a>
          )}
          {s.h === "privacy.rights.title" && (
            <Link to="/suppression-compte" className="inline-block text-sm text-primary underline">
              {t("privacy.delete.link")}
            </Link>
          )}
        </section>
      ))}
      <p className="py-4 text-xs text-muted-foreground">{t("privacy.updated")}</p>
    </AppScreen>
  );
}
