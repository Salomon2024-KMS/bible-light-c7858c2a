import { useEffect, useMemo, useRef, useState } from "react";
import { createFileRoute, Link } from "@tanstack/react-router";
import { useQuery, useQueryClient } from "@tanstack/react-query";
import { Check, Download, Loader2, Search, X } from "lucide-react";
import { toast } from "sonner";
import { AppScreen } from "@/components/layout/AppScreen";
import { Button } from "@/components/ui/button";
import { useI18n } from "@/i18n/I18nProvider";
import type { TranslationKey } from "@/i18n/locales";
import { fetchBibleCatalog, filterCatalogBibles, getCatalogDownloadStatus, installAndDownloadCatalogBible,
  listInstalledCatalogBibles, onCatalogDownloadChange, onInstalledCatalogChange,
  type CatalogBible, type CatalogCategory } from "@/lib/bible-catalog";
import { onOnlineCacheChange } from "@/lib/offline";

const TITLE = "Trouver une Bible — Bible Light";
const DESC = "Toutes les traductions accessibles, par langue, avec téléchargement intégral ou cache des chapitres selon la source.";
export const Route = createFileRoute("/trouver-bible")({
  staticData: { sitemap: true },
  head: () => ({ meta: [{ title: TITLE }, { name: "description", content: DESC },
    { property: "og:title", content: TITLE }, { property: "og:description", content: DESC },
    { property: "og:type", content: "website" }, { name: "twitter:card", content: "summary" }] }),
  component: FindBiblePage,
});
const CATEGORIES: { key: CatalogCategory; label: TranslationKey }[] = [
  { key: "all", label: "catalog.all" }, { key: "fr", label: "catalog.fr" },
  { key: "africa", label: "catalog.africa" }, { key: "en", label: "catalog.en" },
  { key: "classic", label: "catalog.classic" }, { key: "installed", label: "catalog.installed" },
];
const PAGE_SIZE = 40;
function FindBiblePage() {
  const { t } = useI18n();
  const qc = useQueryClient();
  const inputRef = useRef<HTMLInputElement>(null);
  const sentinel = useRef<HTMLDivElement>(null);
  const [query, setQuery] = useState("");
  const [category, setCategory] = useState<CatalogCategory>("all");
  const [limit, setLimit] = useState(PAGE_SIZE);
  const [installedIds, setInstalledIds] = useState<Set<string>>(new Set());
  const [tick, setTick] = useState(0);
  const { data: catalog = [], isLoading, isError, refetch } = useQuery({
    queryKey: ["bible-catalog-v2"], queryFn: fetchBibleCatalog, staleTime: 30 * 60_000,
  });
  useEffect(() => {
    const u1 = onInstalledCatalogChange((list) => setInstalledIds(new Set(list.map((b) => b.id))));
    const u2 = onCatalogDownloadChange(() => setTick((n) => n + 1));
    const u3 = onOnlineCacheChange(() => setTick((n) => n + 1));
    return () => { u1(); u2(); u3(); };
  }, []);
  const filtered = useMemo(() => filterCatalogBibles(catalog, query, category, "all", installedIds),
    [catalog, query, category, installedIds, tick]);
  const visible = filtered.slice(0, limit);
  useEffect(() => {
    const element = sentinel.current;
    if (!element || limit >= filtered.length) return;
    const observer = new IntersectionObserver((entries) => {
      if (entries.some((entry) => entry.isIntersecting)) setLimit((n) => Math.min(n + PAGE_SIZE, filtered.length));
    }, { rootMargin: "400px" });
    observer.observe(element);
    return () => observer.disconnect();
  }, [filtered.length, limit]);
  const handleDownload = (bible: CatalogBible) => {
    void installAndDownloadCatalogBible(bible).then(() => {
      void qc.invalidateQueries({ queryKey: ["translations-v5"] });
      if (getCatalogDownloadStatus(bible.id).state === "error") toast.error(t("catalog.downloadError"));
    });
    void qc.invalidateQueries({ queryKey: ["translations-v5"] });
    toast.success(t("catalog.started"));
  };
  return <AppScreen title={t("catalog.title")} subtitle={t("catalog.subtitle")}>
    <div className="space-y-3">
      <div className="relative">
        <Search className="pointer-events-none absolute left-3.5 top-1/2 h-4 w-4 -translate-y-1/2 text-muted-foreground" />
        <input ref={inputRef} type="search" value={query} aria-label={t("catalog.search")}
          onChange={(e) => { setQuery(e.target.value); setLimit(PAGE_SIZE); }}
          placeholder={t("catalog.search")}
          className="w-full rounded-lg border border-border bg-card py-2.5 pl-10 pr-10 text-sm focus:border-gold focus:outline-none [&::-webkit-search-cancel-button]:hidden" />
        {query ? <Button variant="ghost" size="icon" aria-label={t("catalog.clear")}
          onClick={() => { setQuery(""); setLimit(PAGE_SIZE); inputRef.current?.focus(); }}
          className="absolute right-1 top-1/2 h-8 w-8 -translate-y-1/2"><X /></Button> : null}
      </div>
      <div className="flex flex-wrap gap-1.5">
        {CATEGORIES.map((c) => <Button key={c.key} variant="outline" size="sm" aria-pressed={category === c.key}
          onClick={() => { setCategory(c.key); setLimit(PAGE_SIZE); }}
          className={category === c.key ? "border-gold bg-gold text-gold-foreground" : "text-muted-foreground"}>{t(c.label)}</Button>)}
      </div>
      <p className="text-xs text-muted-foreground" aria-live="polite">{filtered.length} {t("catalog.results")}</p>
    </div>
    {isLoading ? <p className="flex items-center gap-2 text-sm text-muted-foreground"><Loader2 className="h-4 w-4 animate-spin" />{t("catalog.loading")}</p>
      : isError ? <div className="space-y-2"><p className="text-sm text-muted-foreground">{t("catalog.error")}</p><Button variant="outline" onClick={() => void refetch()}>{t("catalog.retry")}</Button></div>
      : !visible.length ? <p className="text-sm text-muted-foreground">{t("catalog.empty")}</p>
      : <div className="space-y-2.5">
        {visible.map((b) => {
          const status = getCatalogDownloadStatus(b.id);
          const isInstalled = installedIds.has(b.id);
          const coverage = status.state === "done" ? t("catalog.full") : status.state === "partial"
            ? t(b.source === "youversion" ? "catalog.partial" : "catalog.available")
            : b.source === "youversion" ? t("catalog.restricted") : "";
          return <article key={b.id} className="card-premium flex flex-wrap items-center justify-between gap-3 p-4">
            <div className="min-w-0 flex-1 basis-48">
              <p className="break-words font-semibold leading-snug">{b.name}</p>
              <p className="mt-1 text-xs text-muted-foreground">{b.languageName} · {b.abbreviation}</p>
              <p className="mt-1 text-xs text-muted-foreground">{b.booksCount ? `${b.booksCount} ${t("catalog.books")}` : t("catalog.unknown")} · {t(b.source === "youversion" ? "catalog.source.yv" : "catalog.source.hello")}</p>
              {b.booksCount > 0 && b.booksCount < 66 ? <p className="mt-1 text-xs text-muted-foreground">{t("catalog.incomplete")}</p> : null}
              {coverage ? <p className="mt-1 text-xs text-gold">{coverage}</p> : null}
              {status.state === "error" ? <p className="mt-1 text-xs text-destructive">{t("catalog.downloadError")}</p> : null}
            </div>
            <div className="flex shrink-0 items-center gap-2">
              {status.state === "downloading" ? <span className="flex min-w-16 items-center gap-2 text-xs text-gold"><Loader2 className="h-4 w-4 animate-spin" />{status.progress ?? 0}%</span>
                : <>
                  {isInstalled ? <Button asChild size="sm" variant="outline"><Link to="/bible" search={{ t: b.id, b: 43, c: 1 }}><Check />{t("catalog.read")}</Link></Button> : null}
                  {(!isInstalled || status.state === "error" || (b.source === "helloao" && status.state !== "done")) ?
                    <Button size="sm" variant="outline" onClick={() => handleDownload(b)}><Download />{t(status.state === "error" ? "catalog.retry" : b.source === "youversion" ? "catalog.cache" : "catalog.download")}</Button> : null}
                </>}
            </div>
          </article>;
        })}
        <div ref={sentinel} className="flex h-10 items-center justify-center text-xs text-muted-foreground">
          {limit < filtered.length ? <Loader2 className="h-4 w-4 animate-spin" /> : t("catalog.end")}
        </div>
      </div>}
  </AppScreen>;
}
