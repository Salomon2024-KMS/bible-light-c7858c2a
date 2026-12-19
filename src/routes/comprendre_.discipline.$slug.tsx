import { createFileRoute, Link, notFound } from "@tanstack/react-router";
import { useQuery } from "@tanstack/react-query";
import { ArrowLeft, BookOpen, ChevronRight } from "lucide-react";
import { AppScreen } from "@/components/layout/AppScreen";
import { useI18n } from "@/i18n/I18nProvider";
import { disciplineBySlug } from "@/lib/disciplines";
import { manualBooksQuery, authorLabel } from "@/lib/manual";

export const Route = createFileRoute("/comprendre_/discipline/$slug")({
  staticData: { sitemap: false },
  beforeLoad: ({ params }) => { if (!disciplineBySlug(params.slug)) throw notFound(); },
  head: ({ params }) => {
    const x = disciplineBySlug(params.slug);
    const title = `${x?.title ?? "Discipline"} — Comprendre la Bible | Bible Light`;
    const description = x?.definition ?? "Discipline d’études bibliques.";
    return { meta: [
      { title }, { name: "description", content: description },
      { property: "og:title", content: title }, { property: "og:description", content: description },
      { property: "og:type", content: "article" }, { name: "twitter:card", content: "summary" },
    ] };
  },
  component: DisciplinePage,
});

function DisciplinePage() {
  const { slug } = Route.useParams();
  const { t } = useI18n();
  const x = disciplineBySlug(slug);
  const { data: books } = useQuery({ ...manualBooksQuery("course"), enabled: !!x?.courses.length });
  if (!x) return null;
  const courses = x.courses.flatMap((id) => (books ?? []).filter((b) => b.id === id));
  const numbered = courses.length > 1;
  return (
    <AppScreen title={x.title} subtitle={t(`understand.pillar.${x.pillar}`)}>
      <Link to="/comprendre/$pillar" params={{ pillar: x.pillar }} className="mb-3 inline-flex items-center gap-1 text-sm text-muted-foreground hover:text-foreground">
        <ArrowLeft className="size-4" />{t(`understand.pillar.${x.pillar}`)}
      </Link>
      <article className="card-premium surface-dawn space-y-4 p-5">
        <p className="font-display text-xs uppercase tracking-wide text-muted-foreground">Discipline {x.num} / 35</p>
        <p className="leading-relaxed">{x.definition}</p>
        <div className="border-l-4 border-gold pl-3">
          <p className="text-xs font-semibold uppercase text-muted-foreground">{t("understand.verse")}</p>
          <p className="font-display">{x.verse}</p>
        </div>
      </article>
      <h3 className="mt-6 font-display text-lg font-semibold">{t("understand.courses")}</h3>
      {courses.length ? (
        <ul className="mt-3 space-y-2">
          {courses.map((b, i) => (
            <li key={b.id}>
              <Link to="/manuel/$bookId" params={{ bookId: b.id }} className="grid grid-cols-[auto_minmax(0,1fr)_auto] items-center gap-3 rounded-xl border border-border bg-card px-4 py-3 hover:border-gold">
                <BookOpen className="size-5 shrink-0 text-primary" />
                <span className="min-w-0"><span className="block font-semibold">{numbered ? `${t("understand.course.n").replace("{n}", String(i + 1))} ` : ""}{b.title}</span><span className="block text-xs text-muted-foreground">{authorLabel(b.author)}</span></span>
                <ChevronRight className="size-4 shrink-0 text-muted-foreground" />
              </Link>
            </li>
          ))}
        </ul>
      ) : (
        <p className="mt-3 rounded-xl border border-dashed border-border p-4 text-sm text-muted-foreground">{t("understand.course.pending")}</p>
      )}
    </AppScreen>
  );
}
