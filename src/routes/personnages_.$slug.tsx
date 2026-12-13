import { createFileRoute, Link } from "@tanstack/react-router";
import { useQuery } from "@tanstack/react-query";
import { AppScreen } from "@/components/layout/AppScreen";
import { PageLoader } from "@/components/layout/PageLoader";
import { NameMeaning } from "@/components/study/NameMeaning";
import { useI18n } from "@/i18n/I18nProvider";
import type { TranslationKey } from "@/i18n/locales";
import { booksQuery, DEFAULT_TR, refLabel } from "@/lib/bible";
import { formatYear, personQuery } from "@/lib/encyclo";
import { biblicalName } from "@/lib/biblical-names";

export const Route = createFileRoute("/personnages_/$slug")({
  staticData: { sitemap: false },
  head: ({ params }) => {
    const name = params.slug.replace(/_\d+$/, "").replace(/_/g, " ");
    const title = `${name.charAt(0).toUpperCase()}${name.slice(1)} — Personnages bibliques`;
    return {
      meta: [
        { title },
        { name: "description", content: `Identité, famille, événements et passages bibliques : ${name}.` },
        { property: "og:title", content: title },
        { property: "og:description", content: `Fiche encyclopédique de ${name} dans Bible Light.` },
        { property: "og:type", content: "article" },
        { name: "twitter:card", content: "summary" },
      ],
    };
  },
  component: PersonPage,
});

function PersonPage() {
  const { slug } = Route.useParams();
  const { t, locale } = useI18n();
  const books = useQuery(booksQuery).data;
  const { data, isLoading } = useQuery(personQuery(slug));
  const y = (v: number | null) => formatYear(v, t("timeline.bc"), t("timeline.ad"));
  if (isLoading) return <AppScreen title="…"><PageLoader /></AppScreen>;
  if (!data) return <AppScreen title={t("people.title")}><p className="text-muted-foreground">{t("study.no_data")}</p></AppScreen>;
  const { person: p, nameOf, verses, events } = data;
  const fam: [TranslationKey, string[] | null][] = [
    ["people.father", p.father], ["people.mother", p.mother], ["people.partners", p.partners], ["people.siblings", p.siblings], ["people.children", p.children],
  ];
  return (
    <AppScreen title={biblicalName(p.name, locale)} subtitle={`${p.verse_count} ${t("people.mentions")}`} action={<Link to="/personnages" className="text-sm text-gold">{t("common.back")}</Link>}>
      <NameMeaning en={p.name_meaning ?? null} fr={p.name_meaning_fr ?? null} />
      <section className="card-premium grid grid-cols-2 gap-3 p-4 text-sm">
        <h2 className="col-span-2 font-display text-lg">{t("people.identity")}</h2>
        {p.birth_year != null && <div><div className="text-xs text-muted-foreground">{t("people.born")}</div>{y(p.birth_year)}</div>}
        {p.death_year != null && <div><div className="text-xs text-muted-foreground">{t("people.died")}</div>{y(p.death_year)}</div>}
        {p.also_called?.length ? <div className="col-span-2"><div className="text-xs text-muted-foreground">{t("people.also")}</div>{p.also_called.map((name) => biblicalName(name, locale)).join(", ")}</div> : null}
      </section>

      {fam.some(([, v]) => v?.length) && (
        <section className="card-premium space-y-2 p-4 text-sm">
          <h2 className="font-display text-lg">{t("people.family")}</h2>
          {fam.filter(([, v]) => v?.length).map(([k, v]) => (
            <div key={k} className="flex flex-wrap items-baseline gap-2">
              <span className="w-28 shrink-0 text-xs text-muted-foreground">{t(k)}</span>
              {v!.map((s) => (
                <Link key={s} to="/personnages/$slug" params={{ slug: s }} className="rounded-full border border-border px-2.5 py-0.5 hover:border-gold">{biblicalName(nameOf[s] ?? s, locale)}</Link>
              ))}
            </div>
          ))}
        </section>
      )}

      {events.length > 0 && (
        <section className="card-premium p-4">
          <h2 className="mb-3 font-display text-lg">{t("people.events")}</h2>
          <ol className="space-y-2 border-l border-gold/50 pl-4 text-sm">
            {events.map((e) => (
              <li key={e.id}>
                <span className="block text-xs text-gold">{y(e.start_year)}</span>
                {e.book ? <Link to="/bible" search={{ t: DEFAULT_TR, b: e.book, c: e.chapter!, v: e.verse! }} className="hover:underline">{e.title}</Link> : e.title}
              </li>
            ))}
          </ol>
        </section>
      )}

      {p.description && (
        <section className="card-premium p-4">
          <h2 className="mb-2 font-display text-lg">{t("people.description")}</h2>
          <p className="text-sm leading-relaxed text-muted-foreground">{p.description}</p>
        </section>
      )}

      <section className="card-premium p-4">
        <h2 className="mb-2 font-display text-lg">{t("people.passages")}</h2>
        <div className="flex flex-wrap gap-1.5 text-xs">
          {verses.map((v) => (
            <Link key={`${v.book}.${v.chapter}.${v.verse}`} to="/bible" search={{ t: DEFAULT_TR, b: v.book, c: v.chapter, v: v.verse }} className="rounded-md bg-accent px-2 py-1 hover:text-gold">
              {refLabel(books, v.book, v.chapter, v.verse, locale)}
            </Link>
          ))}
        </div>
      </section>
      <p className="text-xs text-muted-foreground">{t("common.source")} : {t("licence.theographic")} ; Easton's Bible Dictionary (1897), domaine public.</p>
    </AppScreen>
  );
}
