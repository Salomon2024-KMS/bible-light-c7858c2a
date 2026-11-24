import { createFileRoute, Link } from "@tanstack/react-router";
import { AppScreen } from "@/components/layout/AppScreen";
import { useI18n } from "@/i18n/I18nProvider";
import type { TranslationKey } from "@/i18n/locales";

const URL = "https://bible-light.lovable.app/etude/guide";
const TITLE = "Comment lire la Bible : guide pour débuter — Bible Light";
const DESC = "Comment lire la Bible quand on débute : par où commencer (Évangile de Jean, Psaumes), rythme de lecture, plans quotidiens et outils d'étude gratuits.";

export const Route = createFileRoute("/etude_/guide")({
  staticData: { sitemap: true },
  head: () => ({
    meta: [
      { title: TITLE },
      { name: "description", content: DESC },
      { property: "og:title", content: TITLE },
      { property: "og:description", content: DESC },
      { property: "og:type", content: "article" },
      { property: "og:url", content: URL },
      { name: "twitter:card", content: "summary" },
    ],
    links: [{ rel: "canonical", href: URL }],
  }),
  component: GuidePage,
});

const sections = ["s1", "s2", "s3", "s4", "s5"] as const;

function GuidePage() {
  const { t } = useI18n();
  const link = "card-premium flex items-center justify-between gap-3 p-4 text-sm font-semibold hover:border-gold";
  return (
    <AppScreen title={t("guide.title")} subtitle={t("guide.hint")}>
      <p className="text-sm text-muted-foreground">{t("guide.intro")}</p>
      {sections.map((s) => (
        <section key={s} className="card-premium space-y-1 p-4">
          <h2 className="font-display text-lg font-semibold">{t(`guide.${s}.t` as TranslationKey)}</h2>
          <p className="text-sm text-muted-foreground">{t(`guide.${s}.p` as TranslationKey)}</p>
        </section>
      ))}
      <h2 className="text-xs font-semibold uppercase tracking-widest text-muted-foreground">{t("guide.cta.title")}</h2>
      <div className="space-y-3">
        <Link to="/bible" search={{ b: 43, c: 1 }} className={link}>{t("guide.cta.john")} <span className="text-gold">→</span></Link>
        <Link to="/bible" search={{ b: 19, c: 1 }} className={link}>{t("guide.cta.psalms")} <span className="text-gold">→</span></Link>
        <Link to="/etude/modeles" className={link}>{t("guide.cta.plans")} <span className="text-gold">→</span></Link>
        <Link to="/passage" search={{ b: 43, c: 1 }} className={link}>{t("guide.cta.passage")} <span className="text-gold">→</span></Link>
      </div>
    </AppScreen>
  );
}
