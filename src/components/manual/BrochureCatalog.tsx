import { useMemo, useState } from "react";
import { useQuery } from "@tanstack/react-query";
import { Link } from "@tanstack/react-router";
import { ChevronRight, MapPin, Search, X } from "lucide-react";
import { PageLoader } from "@/components/layout/PageLoader";
import { Button } from "@/components/ui/button";
import { useI18n } from "@/i18n/I18nProvider";
import {
  brochureIndexQuery,
  brochureYears,
  filterBrochures,
  type BrochureSort,
} from "@/lib/brochures";

const PAGE_SIZE = 60;

export function BrochureCatalog() {
  const { t } = useI18n();
  const { data, isLoading, error } = useQuery(brochureIndexQuery());
  const [query, setQuery] = useState("");
  const [year, setYear] = useState<number | "all">("all");
  const [sort, setSort] = useState<BrochureSort>("date-asc");
  const [limit, setLimit] = useState(PAGE_SIZE);

  const years = useMemo(() => (data ? brochureYears(data) : []), [data]);
  const filtered = useMemo(
    () => (data ? filterBrochures(data, { query, year, sort }) : []),
    [data, query, year, sort],
  );
  const visible = filtered.slice(0, limit);

  if (isLoading) return <PageLoader />;
  if (error || !data) return <p className="text-sm text-destructive">{t("manual.load.error")}</p>;

  const resetLimit = () => setLimit(PAGE_SIZE);

  return (
    <div className="space-y-3">
      <div className="relative">
        <Search className="pointer-events-none absolute left-3 top-1/2 h-4 w-4 -translate-y-1/2 text-muted-foreground" />
        <input
          type="search"
          value={query}
          onChange={(e) => { setQuery(e.target.value); resetLimit(); }}
          placeholder={t("manual.brochure.search")}
          aria-label={t("manual.brochure.search")}
          className="h-10 w-full rounded-xl border border-border bg-card pl-9 pr-9 text-sm text-foreground placeholder:text-muted-foreground focus:outline-none focus:ring-2 focus:ring-ring"
        />
        {query ? (
          <button
            type="button"
            onClick={() => { setQuery(""); resetLimit(); }}
            aria-label={t("common.close")}
            className="absolute right-2.5 top-1/2 -translate-y-1/2 text-muted-foreground hover:text-foreground"
          >
            <X className="h-4 w-4" />
          </button>
        ) : null}
      </div>

      <div className="flex flex-wrap items-center gap-2">
        <select
          value={year}
          onChange={(e) => {
            setYear(e.target.value === "all" ? "all" : Number(e.target.value));
            resetLimit();
          }}
          aria-label={t("manual.brochure.allYears")}
          className="h-9 min-w-0 flex-1 rounded-xl border border-border bg-card px-3 text-sm text-foreground"
        >
          <option value="all">{t("manual.brochure.allYears")}</option>
          {years.map((y) => (
            <option key={y} value={y}>{y}</option>
          ))}
        </select>
        <select
          value={sort}
          onChange={(e) => { setSort(e.target.value as BrochureSort); resetLimit(); }}
          aria-label={t("manual.brochure.sort.dateAsc")}
          className="h-9 min-w-0 flex-1 rounded-xl border border-border bg-card px-3 text-sm text-foreground"
        >
          <option value="date-asc">{t("manual.brochure.sort.dateAsc")}</option>
          <option value="date-desc">{t("manual.brochure.sort.dateDesc")}</option>
          <option value="title-asc">{t("manual.brochure.sort.titleAsc")}</option>
        </select>
      </div>

      <p className="text-xs text-muted-foreground">
        {filtered.length.toLocaleString("fr-FR")} {t("manual.brochure.count")} · William Marrion Branham
      </p>

      {!filtered.length ? (
        <p className="py-8 text-center text-sm text-muted-foreground">{t("manual.brochure.empty")}</p>
      ) : (
        <>
          <ul className="space-y-2.5">
            {visible.map((b) => (
              <li key={b.c}>
                <Link
                  to="/manuel/brochure/$code"
                  params={{ code: b.c }}
                  className="card-premium surface-dawn flex items-center gap-3 p-3.5 transition-transform active:scale-[0.99]"
                >
                  <span className="shrink-0 rounded-lg border border-border bg-background/80 px-2 py-1 font-mono text-xs font-semibold text-gold">
                    {b.c}
                  </span>
                  <span className="min-w-0 flex-1">
                    <span className="block break-words font-display text-base font-semibold leading-snug">
                      {b.t}
                    </span>
                    {b.e && b.e.toLowerCase() !== b.t.toLowerCase() ? (
                      <span className="block truncate text-xs text-muted-foreground">{b.e}</span>
                    ) : null}
                    <span className="mt-0.5 flex flex-wrap items-center gap-x-2 gap-y-0.5 text-xs text-muted-foreground">
                      <span>{b.d}</span>
                      {b.l ? (
                        <span className="inline-flex min-w-0 items-center gap-0.5 truncate">
                          <MapPin className="h-3 w-3 shrink-0" />
                          <span className="truncate">{b.l}</span>
                        </span>
                      ) : null}
                      <span>· {b.p} §</span>
                    </span>
                  </span>
                  <ChevronRight className="h-4 w-4 shrink-0 text-muted-foreground" />
                </Link>
              </li>
            ))}
          </ul>
          {visible.length < filtered.length ? (
            <Button
              type="button"
              variant="outline"
              onClick={() => setLimit((n) => n + PAGE_SIZE)}
              className="w-full shadow-none"
            >
              {t("manual.brochure.loadMore")} ({filtered.length - visible.length})
            </Button>
          ) : null}
        </>
      )}
    </div>
  );
}