import { createFileRoute, Link } from "@tanstack/react-router";
import { useQuery } from "@tanstack/react-query";
import { AppScreen } from "@/components/layout/AppScreen";
import { PageLoader } from "@/components/layout/PageLoader";
import { PlaceMap } from "@/components/study/PlaceMap";
import { NameMeaning } from "@/components/study/NameMeaning";
import { useI18n } from "@/i18n/I18nProvider";
import { booksQuery, DEFAULT_TR, refLabel } from "@/lib/bible";
import { placeQuery } from "@/lib/encyclo";
import { biblicalName } from "@/lib/biblical-names";

export const Route = createFileRoute("/lieux_/$slug")({
  staticData: { sitemap: false },
  head: ({ params }) => {
    const name = params.slug.replace(/_\d+$/, "").replace(/_/g, " ");
    const title = `${name.charAt(0).toUpperCase()}${name.slice(1)} — Lieux bibliques`;
    return {
      meta: [
        { title },
        { name: "description", content: `Situation, description et passages bibliques : ${name}.` },
        { property: "og:title", content: title },
        { property: "og:description", content: `Le lieu biblique ${name} sur la carte de Bible Light.` },
        { property: "og:type", content: "article" },
        { name: "twitter:card", content: "summary" },
      ],
    };
  },
  component: PlacePage,
});

function PlacePage() {
  const { slug } = Route.useParams();
  const { t, locale } = useI18n();
  const books = useQuery(booksQuery).data;
  const { data, isLoading } = useQuery(placeQuery(slug));
  if (isLoading) return <AppScreen title="…"><PageLoader /></AppScreen>;
  if (!data) return <AppScreen title={t("places.title")}><p className="text-muted-foreground">{t("study.no_data")}</p></AppScreen>;
  const { place: p, verses } = data;
  return (
    <AppScreen title={biblicalName(p.name, locale)} subtitle={[p.feature_type, p.comment].filter(Boolean).join(" · ")} action={<Link to="/lieux" className="text-sm text-gold">{t("common.back")}</Link>}>
      <NameMeaning en={p.name_meaning ?? null} fr={p.name_meaning_fr ?? null} />
      {p.lat != null && <PlaceMap places={[p]} focus={p} height={260} />}
      {p.description && <p className="card-premium p-4 text-sm leading-relaxed text-muted-foreground">{p.description}</p>}
      <section className="card-premium p-4">
        <h2 className="mb-2 font-display text-lg">{t("places.passages")}</h2>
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
