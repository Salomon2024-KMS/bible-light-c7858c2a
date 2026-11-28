import { MyPlans } from "@/components/plan/MyPlans";
import { createFileRoute, Link } from "@tanstack/react-router";
import { RI } from "@/components/ui/RealIcons";
import { useQuery } from "@tanstack/react-query";
import { AppScreen } from "@/components/layout/AppScreen";
import { booksQuery, chapterQuery, refLabel, stripTags } from "@/lib/bible";
import { usePreferredTranslation } from "@/lib/preferred-translation";
import { useI18n } from "@/i18n/I18nProvider";
import type { TranslationKey } from "@/i18n/locales";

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

type Tool = { icon: (p: { size?: number }) => React.ReactNode; key: TranslationKey; hint: TranslationKey; to: string };
const sections: { title: TranslationKey; items: Tool[] }[] = [
  { title: "study.sec.explore", items: [
    { icon: RI.magnifier, key: "verse_study.title", hint: "verse_study.hint", to: "/etude/verset" },
    { icon: RI.dictionary, key: "interlinear.title", hint: "interlinear.hint", to: "/interlineaire" },
    { icon: RI.bible, key: "themes.title", hint: "themes.hint", to: "/themes" },
    { icon: RI.names, key: "mean.title", hint: "mean.hint", to: "/significations" },
    { icon: RI.passage, key: "study.passage", hint: "study.passage.hint", to: "/passage" },
    { icon: RI.people, key: "study.people", hint: "study.people.hint", to: "/personnages" },
    { icon: RI.map, key: "study.places", hint: "study.places.hint", to: "/lieux" },
    { icon: RI.hourglass, key: "study.timeline", hint: "study.timeline.hint", to: "/chronologie" },
  ] },
  { title: "study.sec.spirit", items: [
    { icon: RI.plan, key: "plan.title", hint: "plan.hint", to: "/etude/plan" },
    { icon: RI.prayer, key: "prayer.title", hint: "prayer.subtitle", to: "/prieres" },
    { icon: RI.journal, key: "journal.title", hint: "journal.subtitle", to: "/journal" },
    { icon: RI.brain, key: "mem.title", hint: "mem.subtitle", to: "/memoriser" },
  ] },
  { title: "study.sec.progress", items: [
    { icon: RI.templates, key: "tpl.page", hint: "tpl.page.hint", to: "/etude/modeles" },
    { icon: RI.guide, key: "guide.title", hint: "guide.hint", to: "/etude/guide" },
    { icon: RI.trophy, key: "quiz.title", hint: "quiz.subtitle", to: "/quiz" },
    { icon: RI.stats, key: "stats.title", hint: "stats.subtitle", to: "/statistiques" },
    { icon: RI.offline, key: "offline.title", hint: "offline.subtitle", to: "/hors-ligne" },
  ] },
];

function StudyPage() {
  const { t } = useI18n();
  return (
    <AppScreen title={t("study.title")} subtitle={t("study.subtitle")}>
      {sections.map((s) => (
        <section key={s.title} className="space-y-3">
          <h2 className="text-xs font-semibold uppercase tracking-widest text-gold">{t(s.title)}</h2>
          <div className="grid grid-cols-6 gap-3">
            {s.items.map(({ icon: Icon, key, hint, to }, i) => {
              const odd = s.items.length % 2 === 1 && i === s.items.length - 1;
              return (
                <Link key={key} to={to} className={`${odd ? "col-span-6 flex-row items-center" : "col-span-3 flex-col"} card-premium surface-dawn flex min-w-0 gap-2 p-4 transition hover:border-gold`}>
                  <span className="shrink-0"><Icon size={48} /></span>
                  <span className="min-w-0">
                    <span className="block break-words font-display text-base font-semibold leading-tight sm:text-lg">{t(key)}</span>
                    <span className="mt-1 block text-xs text-muted-foreground">{t(hint)}</span>
                  </span>
                </Link>
              );
            })}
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
