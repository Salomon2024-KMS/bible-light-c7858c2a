import { MyPlans } from "@/components/plan/MyPlans";
import { createFileRoute, Link } from "@tanstack/react-router";
import { RI } from "@/components/ui/RealIcons";
import { useQuery } from "@tanstack/react-query";
import { AppScreen } from "@/components/layout/AppScreen";
import { booksQuery, chapterQuery, refLabel, stripTags } from "@/lib/bible";
import { usePreferredTranslation } from "@/lib/preferred-translation";
import { useI18n } from "@/i18n/I18nProvider";
import type { TranslationKey } from "@/i18n/locales";
import { NavigationTile, type NavigationTileProps } from "@/components/ui/NavigationTile";

export const Route = createFileRoute("/etude")({
  staticData: { sitemap: true },
  head: () => ({
    meta: [
      { title: "Étude biblique — Bible Light" },
      { name: "description", content: "Étudiez un passage, explorez les personnages, les lieux et la chronologie biblique." },
      { property: "og:title", content: "Étude biblique — Bible Light" },
      { property: "og:description", content: "Mode étude, encyclopédie des personnages, cartes et chronologie interactive." },
      { property: "og:type", content: "website" },
      { name: "twitter:card", content: "summary" },
    ],
  }),
  component: StudyPage,
});

type Tool = { icon: NavigationTileProps["icon"]; key: TranslationKey; to: NavigationTileProps["to"] };
const sections: { title: TranslationKey; items: Tool[] }[] = [
  { title: "study.sec.explore", items: [
    { icon: RI.magnifier, key: "verse_study.title", to: "/etude/verset" },
    { icon: RI.dictionary, key: "interlinear.title", to: "/interlineaire" },
    { icon: RI.bible, key: "themes.title", to: "/themes" },
    { icon: RI.openbook, key: "intro.title", to: "/introductions" },
    { icon: RI.lamp, key: "nave.title", to: "/nave" },
    { icon: RI.dictionary, key: "bjcdict.title", to: "/dictionnaire-bym" },
    { icon: RI.names, key: "mean.title", to: "/significations" },
    { icon: RI.passage, key: "study.passage", to: "/passage" },
    { icon: RI.people, key: "study.people", to: "/personnages" },
    { icon: RI.map, key: "study.places", to: "/lieux" },
    { icon: RI.hourglass, key: "study.timeline", to: "/chronologie" },
  ] },
  { title: "study.sec.spirit", items: [
    { icon: RI.plan, key: "home.plan", to: "/etude/plan" },
    { icon: RI.prayer, key: "prayer.title", to: "/prieres" },
    { icon: RI.journal, key: "journal.title", to: "/journal" },
    { icon: RI.brain, key: "mem.title", to: "/memoriser" },
  ] },
  { title: "study.sec.progress", items: [
    { icon: RI.templates, key: "tpl.page", to: "/etude/modeles" },
    { icon: RI.guide, key: "guide.title", to: "/etude/guide" },
    { icon: RI.trophy, key: "quiz.title", to: "/quiz" },
    { icon: RI.stats, key: "stats.title", to: "/statistiques" },
    { icon: RI.offline, key: "offline.title", to: "/hors-ligne" },
  ] },
];

function StudyPage() {
  const { t } = useI18n();
  return (
    <AppScreen title={t("study.title")} subtitle={t("study.subtitle")}>
      {sections.map((s) => (
        <section key={s.title} className="space-y-3">
          <h2 className="text-xs font-semibold uppercase tracking-widest text-gold">{t(s.title)}</h2>
          <div className="grid grid-cols-3 gap-x-3 gap-y-3">
            {s.items.map(({ icon, key, to }) => (
              <NavigationTile key={key} to={to} icon={icon} title={t(key)} />
            ))}
          </div>
        </section>
      ))}
      <MyPlans />
      <DailyChapter />
    </AppScreen>
  );
}

/** Real chapter of the day (Psalms, rotating by date) from the database. */
function DailyChapter() {
  const { t, locale } = useI18n();
  const tr = usePreferredTranslation();
  const day = Math.floor(Date.now() / 86400000);
  const c = (day % 150) + 1;
  const { data: books } = useQuery(booksQuery);
  const { data } = useQuery(chapterQuery(tr, 19, c));
  return (
    <section className="card-premium p-5">
      <p className="text-xs font-semibold uppercase tracking-widest text-gold">{t("study.daily")} · {refLabel(books, 19, c, undefined, locale)} ({tr.toUpperCase()})</p>
      <div className="scripture mt-2 space-y-1 text-base leading-relaxed">
        {(data ?? []).slice(0, 6).map((v) => (
          <p key={v.verse}><sup className="mr-1 text-gold">{v.verse}</sup>{stripTags(v.text)}</p>
        ))}
      </div>
      <Link to="/bible" search={{ t: tr, b: 19, c }} className="mt-2 inline-block text-xs text-muted-foreground underline">{t("verse_study.open")}</Link>
    </section>
  );
}
