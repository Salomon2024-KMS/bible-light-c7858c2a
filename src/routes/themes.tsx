import { useMemo, useState } from "react";
import { createFileRoute, Link, useNavigate } from "@tanstack/react-router";
import { useQuery } from "@tanstack/react-query";
import { z } from "zod";
import { ArrowLeft, BookOpen, Search, Share2, Sparkles, X } from "lucide-react";
import { AppScreen } from "@/components/layout/AppScreen";
import { PageLoader } from "@/components/layout/PageLoader";
import { Button } from "@/components/ui/button";
import { useI18n } from "@/i18n/I18nProvider";
import { booksQuery, DEFAULT_TR, fetchVerses, refLabel, stripTags } from "@/lib/bible";
import { isOnlineTranslation } from "@/lib/online-bibles";
import { isYouVersionTranslation } from "@/lib/youversion";
import { usePreferredTranslation } from "@/lib/preferred-translation";
import {
  localizedCategory,
  thematicCategoriesQuery,
  thematicVersesQuery,
} from "@/lib/helloao-datasets";

const searchSchema = z.object({ cat: z.string().optional() });

export const Route = createFileRoute("/themes")({
  validateSearch: searchSchema,
  staticData: { sitemap: true },
  head: () => ({
    meta: [
      { title: "Versets par thème — Bible Light" },
      { name: "description", content: "750 promesses et versets bibliques classés par situation de vie : paix, foi, courage, guérison, prière et espérance." },
      { property: "og:title", content: "Versets par thème — Bible Light" },
      { property: "og:description", content: "Explorez 750 versets bibliques classés en 31 thèmes de vie et fêtes bibliques." },
      { property: "og:type", content: "website" },
      { name: "twitter:card", content: "summary" },
    ],
  }),
  component: ThemesPage,
});

function ThemesPage() {
  const { cat } = Route.useSearch();
  const navigate = useNavigate();
  const { t, locale } = useI18n();
  const preferredTr = usePreferredTranslation();
  const tr = isOnlineTranslation(preferredTr) || isYouVersionTranslation(preferredTr) ? DEFAULT_TR : preferredTr;
  const [tab, setTab] = useState<"life" | "seasons">("life");
  const [q, setQ] = useState("");

  const { data: books } = useQuery(booksQuery);
  const categoriesQ = useQuery(thematicCategoriesQuery);
  const selectedCat = useMemo(
    () => categoriesQ.data?.find((c) => c.id === cat) ?? null,
    [categoriesQ.data, cat],
  );
  const versesQ = useQuery(thematicVersesQuery(cat ?? ""));

  const expandedRefs = useMemo(() => {
    const list = versesQ.data ?? [];
    const flat: { book: number; chapter: number; verse: number }[] = [];
    for (const r of list) {
      const end = r.endVerse ?? r.verse;
      for (let v = r.verse; v <= end; v++) flat.push({ book: r.book, chapter: r.chapter, verse: v });
    }
    return flat;
  }, [versesQ.data]);

  const textsQ = useQuery({
    queryKey: ["votd-texts", cat, tr, expandedRefs.length],
    enabled: Boolean(cat) && expandedRefs.length > 0,
    queryFn: () => fetchVerses(tr, expandedRefs),
  });

  const filteredCategories = useMemo(() => {
    const needle = q.trim().toLowerCase();
    return (categoriesQ.data ?? [])
      .filter((c) => (tab === "seasons" ? c.isHoliday : !c.isHoliday))
      .filter((c) => {
        if (!needle) return true;
        const loc = localizedCategory(c, locale);
        return (
          loc.name.toLowerCase().includes(needle) ||
          loc.description.toLowerCase().includes(needle) ||
          c.name.toLowerCase().includes(needle)
        );
      })
      .sort((a, b) => localizedCategory(a, locale).name.localeCompare(localizedCategory(b, locale).name, locale));
  }, [categoriesQ.data, tab, q, locale]);

  const openCategory = (id?: string) => navigate({ to: "/themes", search: id ? { cat: id } : {} });

  if (cat) {
    const loc = selectedCat ? localizedCategory(selectedCat, locale) : { name: cat, description: "" };
    return (
      <AppScreen
        title={loc.name}
        subtitle={loc.description}
        action={
          <button type="button" onClick={() => openCategory(undefined)} className="inline-flex items-center gap-1.5 text-sm font-medium text-gold">
            <ArrowLeft className="h-4 w-4" /> {t("themes.back")}
          </button>
        }
      >
        {versesQ.isLoading || textsQ.isLoading ? (
          <PageLoader />
        ) : versesQ.isError ? (
          <div className="card-premium space-y-3 p-6 text-center">
            <p className="text-sm text-muted-foreground">{t("themes.offline_error")}</p>
            <Button type="button" variant="outline" onClick={() => versesQ.refetch()} className="rounded-full">
              {t("common.retry")}
            </Button>
          </div>
        ) : (
          <div className="space-y-3">
            {(versesQ.data ?? []).map((ref) => {
              const end = ref.endVerse ?? ref.verse;
              const parts: string[] = [];
              for (let v = ref.verse; v <= end; v++) {
                const txt = textsQ.data?.get(`${ref.book}.${ref.chapter}.${v}`);
                if (txt) parts.push(stripTags(txt));
              }
              const text = parts.join(" ");
              const baseRef = refLabel(books, ref.book, ref.chapter, ref.verse, locale);
              const displayRef = ref.endVerse ? `${baseRef}-${ref.endVerse}` : baseRef;
              return (
                <article key={`${ref.book}.${ref.chapter}.${ref.verse}.${end}`} className="card-premium p-5">
                  <p className="text-xs font-semibold uppercase tracking-[0.18em] text-gold">{displayRef}</p>
                  <blockquote className="scripture mt-2 text-base leading-relaxed">{text || "…"}</blockquote>
                  <div className="mt-4 flex flex-wrap items-center gap-2">
                    <Link
                      to="/bible"
                      search={{ t: tr, b: ref.book, c: ref.chapter, v: ref.verse }}
                      className="inline-flex items-center gap-1.5 rounded-full border border-border px-3 py-1.5 text-xs font-medium hover:border-gold"
                    >
                      <BookOpen className="h-3.5 w-3.5 text-gold" /> {t("themes.read_chapter")}
                    </Link>
                    <Link
                      to="/partager"
                      search={{ b: ref.book, c: ref.chapter, v: ref.verse, t: tr }}
                      className="inline-flex items-center gap-1.5 rounded-full border border-border px-3 py-1.5 text-xs font-medium hover:border-gold"
                    >
                      <Share2 className="h-3.5 w-3.5 text-gold" /> {t("themes.share")}
                    </Link>
                  </div>
                </article>
              );
            })}
          </div>
        )}
        <p className="text-xs text-muted-foreground">{t("themes.source")}</p>
      </AppScreen>
    );
  }

  return (
    <AppScreen title={t("themes.title")} subtitle={t("themes.subtitle")}>
      <div className="flex flex-wrap gap-2">
        <button
          type="button"
          onClick={() => setTab("life")}
          className={`rounded-full px-4 py-2 text-xs font-semibold transition ${tab === "life" ? "bg-primary text-primary-foreground" : "border border-border bg-card"}`}
        >
          {t("themes.tab.life")}
        </button>
        <button
          type="button"
          onClick={() => setTab("seasons")}
          className={`rounded-full px-4 py-2 text-xs font-semibold transition ${tab === "seasons" ? "bg-primary text-primary-foreground" : "border border-border bg-card"}`}
        >
          {t("themes.tab.seasons")}
        </button>
      </div>

      <div className="relative">
        <Search className="pointer-events-none absolute left-3.5 top-1/2 h-4 w-4 -translate-y-1/2 text-muted-foreground" />
        <input
          value={q}
          onChange={(e) => setQ(e.target.value)}
          placeholder={t("themes.search")}
          className="w-full rounded-xl border border-border bg-card py-2.5 pl-10 pr-10 text-sm"
        />
        {q ? (
          <button type="button" onClick={() => setQ("")} aria-label={t("common.clear")} className="absolute right-2 top-1/2 grid h-8 w-8 -translate-y-1/2 place-items-center rounded-full text-muted-foreground hover:bg-accent">
            <X className="h-4 w-4" />
          </button>
        ) : null}
      </div>

      {categoriesQ.isLoading ? (
        <PageLoader />
      ) : categoriesQ.isError ? (
        <div className="card-premium space-y-3 p-6 text-center">
          <p className="text-sm text-muted-foreground">{t("themes.offline_error")}</p>
          <Button type="button" variant="outline" onClick={() => categoriesQ.refetch()} className="rounded-full">
            {t("common.retry")}
          </Button>
        </div>
      ) : (
        <div className="grid grid-cols-1 gap-3 sm:grid-cols-2">
          {filteredCategories.map((c) => {
            const loc = localizedCategory(c, locale);
            return (
              <button
                key={c.id}
                type="button"
                onClick={() => openCategory(c.id)}
                className="card-premium flex flex-col items-start gap-1.5 p-4 text-left transition hover:border-gold"
              >
                <div className="flex w-full items-center justify-between gap-2">
                  <span className="inline-flex items-center gap-2 font-display text-lg font-semibold">
                    <Sparkles className="h-4 w-4 text-gold" /> {loc.name}
                  </span>
                  <span className="rounded-full bg-secondary px-2.5 py-0.5 text-[11px] font-medium text-muted-foreground">
                    {c.numberOfVerses} {t("themes.verses_count")}
                  </span>
                </div>
                <p className="text-xs leading-relaxed text-muted-foreground">{loc.description}</p>
              </button>
            );
          })}
        </div>
      )}
      <p className="text-xs text-muted-foreground">{t("themes.source")}</p>
    </AppScreen>
  );
}