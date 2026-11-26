import { createFileRoute, Link, notFound } from "@tanstack/react-router";
import { useQuery } from "@tanstack/react-query";
import { useEffect } from "react";
import { ArrowLeft, ChevronRight } from "lucide-react";
import { RI } from "@/components/ui/RealIcons";
import { AppScreen } from "@/components/layout/AppScreen";
import { PageLoader } from "@/components/layout/PageLoader";
import { Button } from "@/components/ui/button";
import { useI18n } from "@/i18n/I18nProvider";
import { authorLabel, manualBooksQuery } from "@/lib/manual";
import { autoCacheManualLibrary } from "@/lib/offline";

const sectionTitles: Record<string, string> = {
  study: "Livres d’étude", hymn: "Cantiques", song: "Paroles de chansons",
  brochure: "Brochures du message du temps de la fin",
};

export const Route = createFileRoute("/manuel_/section/$category")({
  staticData: { sitemap: false },
  beforeLoad: ({ params }) => {
    if (!["study", "hymn", "song", "brochure"].includes(params.category)) throw notFound();
  },
  head: ({ params }) => {
    const title = `${sectionTitles[params.category] ?? "Manuel"} — Bible Light`;
    const description = `Bibliothèque Bible Light : ${sectionTitles[params.category] ?? "Manuel"}.`;
    return { meta: [
      { title }, { name: "description", content: description },
      { property: "og:title", content: title }, { property: "og:description", content: description },
      { property: "og:type", content: "website" }, { name: "twitter:card", content: "summary" },
    ] };
  },
  component: ManualSection,
});

function ManualSection() {
  const { category } = Route.useParams();
  const { t } = useI18n();
  const libraryCategory = category === "hymn" ? "hymn" : category === "song" ? "song" : "study";
  const { data, isLoading, error } = useQuery({
    ...manualBooksQuery(libraryCategory), enabled: category !== "brochure",
  });
  useEffect(() => {
    localStorage.setItem("manual-category", category);
    if (category !== "brochure") void autoCacheManualLibrary();
  }, [category]);
  const Icon = category === "brochure" ? RI.openbook : category === "hymn" ? RI.harp : category === "song" ? RI.song : RI.dictionary;
  return (
    <AppScreen title={t("manual.title")}>
      <div className="flex items-start gap-3">
        <Button asChild variant="outline" size="icon" className="shrink-0 shadow-none">
          <Link to="/manuel" aria-label={`${t("common.back")} — ${t("manual.title")}`}>
            <ArrowLeft />
          </Link>
        </Button>
        <h2 className="min-w-0 break-words font-display text-xl font-semibold leading-snug">{t(category === "brochure" ? "manual.brochure" : `manual.${libraryCategory}`)}</h2>
      </div>
      {category === "brochure" ? (
        <section className="py-6 text-center">
          <Icon size={56} className="mx-auto" />
          <p className="mt-3 font-display text-lg font-semibold">{t("manual.brochure.pending")}</p>
        </section>
      ) : isLoading ? <PageLoader /> : error ? (
        <p className="text-sm text-destructive">{t("manual.load.error")}</p>
      ) : !data?.length ? (
        <section className="py-6 text-center">
          <Icon size={56} className="mx-auto" />
          <p className="mt-3 font-display text-lg font-semibold">{t(`manual.${libraryCategory}.pending`)}</p>
          <p className="mt-1 text-sm text-muted-foreground">{t(`manual.${libraryCategory}.empty`)}</p>
        </section>
      ) : (
        <ul className="space-y-3">
          {data.map((b) => (
            <li key={b.id}>
              <Link to="/manuel/$bookId" params={{ bookId: b.id }} className="card-premium surface-dawn flex items-center gap-4 p-4 transition-transform active:scale-[0.98]">
                <span className="grid h-14 w-14 shrink-0 place-items-center"><Icon size={52} /></span>
                <span className="min-w-0 flex-1">
                  <span className="block break-words font-display text-lg font-semibold leading-snug">{b.title}</span>
                  <span className="block break-words text-xs text-muted-foreground">{t("manual.author")} {authorLabel(b.author)}</span>
                </span>
                <ChevronRight className="h-4 w-4 shrink-0 text-muted-foreground" />
              </Link>
            </li>
          ))}
        </ul>
      )}
    </AppScreen>
  );
}