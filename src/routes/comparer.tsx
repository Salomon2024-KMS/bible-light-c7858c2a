import { useEffect, useRef } from "react";
import { createFileRoute, useNavigate } from "@tanstack/react-router";
import { useQueries, useQuery } from "@tanstack/react-query";
import { z } from "zod";
import { Plus, X } from "lucide-react";
import { AppScreen } from "@/components/layout/AppScreen";
import { useI18n } from "@/i18n/I18nProvider";
import { booksQuery, chapterQuery, refLabel, stripTags, translationsQuery } from "@/lib/bible";

const schema = z.object({
  b: z.coerce.number().int().min(1).max(66).default(43),
  c: z.coerce.number().int().min(1).default(1),
  v: z.coerce.number().int().optional(),
  tr: z.string().default("ls1910,darby,kjv"),
});

export const Route = createFileRoute("/comparer")({
  staticData: { sitemap: true },
  validateSearch: schema,
  head: () => ({
    meta: [
      { title: "Comparateur de traductions — Bible Light" },
      { name: "description", content: "Comparez 2 à 4 traductions bibliques libres de droits côte à côte, verset par verset." },
      { property: "og:title", content: "Comparateur de traductions — Bible Light" },
      { property: "og:description", content: "Louis Segond, Darby, Martin, Crampon, King James… côte à côte." },
      { property: "og:type", content: "website" },
      { name: "twitter:card", content: "summary" },
    ],
  }),
  component: ComparePage,
});

function ComparePage() {
  const { t, locale } = useI18n();
  const s = Route.useSearch();
  const navigate = useNavigate({ from: "/comparer" });
  const { data: books } = useQuery(booksQuery);
  const { data: translations } = useQuery(translationsQuery);
  const ids = s.tr.split(",").filter(Boolean).slice(0, 4);
  const results = useQueries({ queries: ids.map((id) => chapterQuery(id, s.b, s.c)) });
  const setIds = (next: string[]) => navigate({ search: { ...s, tr: next.join(",") } });

  const maxVerse = Math.max(0, ...results.map((r) => r.data?.length ?? 0));
  const rows = Array.from({ length: maxVerse }, (_, i) => i + 1);
  const ref = useRef<HTMLDivElement>(null);
  useEffect(() => {
    if (s.v && maxVerse) ref.current?.querySelector(`[data-v="${s.v}"]`)?.scrollIntoView({ block: "center" });
  }, [s.v, maxVerse]);

  return (
    <AppScreen title={t("compare.title")} subtitle={refLabel(books, s.b, s.c, undefined, locale)}>
      <div className="flex flex-wrap items-center gap-2">
        {ids.map((id, i) => (
          <span key={id} className="inline-flex items-center gap-1 rounded-full border border-border bg-card py-1 pl-2 pr-1 text-xs">
            <select
              value={id}
              onChange={(e) => setIds(ids.map((x, j) => (j === i ? e.target.value : x)))}
              className="bg-transparent font-semibold outline-none"
            >
              {translations?.map((x) => <option key={x.id} value={x.id}>{x.name}</option>)}
            </select>
            {ids.length > 2 ? (
              <button type="button" aria-label={t("common.delete")} onClick={() => setIds(ids.filter((_, j) => j !== i))} className="rounded-full p-0.5 hover:bg-accent">
                <X className="h-3.5 w-3.5" />
              </button>
            ) : null}
          </span>
        ))}
        {ids.length < 4 ? (
          <button
            type="button"
            onClick={() => setIds([...ids, translations?.find((x) => !ids.includes(x.id))?.id ?? "darby"])}
            className="inline-flex items-center gap-1 rounded-full bg-primary px-3 py-1.5 text-xs font-semibold text-primary-foreground"
          >
            <Plus className="h-3.5 w-3.5" /> {t("compare.add")}
          </button>
        ) : null}
      </div>
      <div className="flex items-center gap-2">
        <select value={s.b} onChange={(e) => navigate({ search: { ...s, b: Number(e.target.value), c: 1, v: undefined } })} className="rounded-full border border-border bg-card px-3 py-1.5 text-sm">
          {books?.map((x) => <option key={x.num} value={x.num}>{locale === "fr" ? x.name_fr : x.name_en}</option>)}
        </select>
        <select value={s.c} onChange={(e) => navigate({ search: { ...s, c: Number(e.target.value), v: undefined } })} className="rounded-full border border-border bg-card px-3 py-1.5 text-sm">
          {Array.from({ length: books?.find((x) => x.num === s.b)?.chapters ?? 1 }, (_, i) => i + 1).map((n) => <option key={n} value={n}>{n}</option>)}
        </select>
      </div>

      {/* One scroll container, verse rows across columns: scrolling is inherently synchronised. */}
      <div ref={ref} className="-mx-5 overflow-x-auto px-5">
        <div className="grid gap-x-4" style={{ gridTemplateColumns: `2rem repeat(${ids.length}, minmax(13rem, 1fr))`, minWidth: `${ids.length * 13 + 2}rem` }}>
          <div />
          {ids.map((id) => (
            <p key={id} className="sticky top-0 border-b border-border bg-background py-2 text-xs font-semibold uppercase tracking-wider text-gold">
              {translations?.find((x) => x.id === id)?.name}
            </p>
          ))}
          {rows.map((n) => (
            <div key={n} className="contents" data-v={n}>
              <span data-v={n} className={`pt-3 text-xs font-semibold ${s.v === n ? "text-gold" : "text-muted-foreground"}`}>{n}</span>
              {results.map((r, i) => (
                <p key={ids[i]} className={`border-b border-border py-3 font-scripture text-[15px] leading-relaxed ${s.v === n ? "bg-accent/60" : ""}`}>
                  {(() => {
                    const v = r.data?.find((x) => x.verse === n);
                    return v ? stripTags(v.text) : r.isLoading ? "…" : "—";
                  })()}
                </p>
              ))}
            </div>
          ))}
        </div>
      </div>
    </AppScreen>
  );
}
