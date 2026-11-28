import { useEffect, useMemo, useRef, useState } from "react";
import { createFileRoute, Link } from "@tanstack/react-router";
import { useQuery, useQueryClient } from "@tanstack/react-query";
import { BookOpen, Check, Download, Globe, Loader2, Search, X } from "lucide-react";
import { toast } from "sonner";
import { AppScreen } from "@/components/layout/AppScreen";
import {
  fetchBibleCatalog,
  filterCatalogBibles,
  getCatalogDownloadStatus,
  installAndDownloadCatalogBible,
  listInstalledCatalogBibles,
  onCatalogDownloadChange,
  onInstalledCatalogChange,
  type CatalogBible,
  type CatalogCategory,
} from "@/lib/bible-catalog";
import { onOnlineCacheChange } from "@/lib/offline";

const TITLE = "Trouver une Bible — Bible Light";
const DESC = "Recherchez parmi plus de 1 000 traductions de la Bible par langue ou catégorie et téléchargez-les silencieusement pour une lecture hors ligne.";

export const Route = createFileRoute("/trouver-bible")({
  staticData: { sitemap: true },
  head: () => ({
    meta: [
      { title: TITLE },
      { name: "description", content: DESC },
      { property: "og:title", content: TITLE },
      { property: "og:description", content: DESC },
      { property: "og:type", content: "website" },
      { name: "twitter:card", content: "summary" },
    ],
  }),
  component: FindBiblePage,
});

const CATEGORIES: { key: CatalogCategory; label: string }[] = [
  { key: "all", label: "Toutes" },
  { key: "fr", label: "Français" },
  { key: "africa", label: "Langues africaines" },
  { key: "en", label: "Anglais" },
  { key: "classic", label: "Classiques" },
  { key: "installed", label: "Téléchargées" },
];

const PAGE_SIZE = 40;

function FindBiblePage() {
  const qc = useQueryClient();
  const inputRef = useRef<HTMLInputElement>(null);
  const [query, setQuery] = useState("");
  const [category, setCategory] = useState<CatalogCategory>("all");
  const [language, setLanguage] = useState("all");
  const [limit, setLimit] = useState(PAGE_SIZE);
  const [installedIds, setInstalledIds] = useState<Set<string>>(() => new Set(listInstalledCatalogBibles().map((x) => x.id)));
  const [, setTick] = useState(0);

  const { data: catalog = [], isLoading, isError, refetch } = useQuery({
    queryKey: ["bible-catalog-v1"],
    queryFn: fetchBibleCatalog,
    staleTime: 1000 * 60 * 30,
  });

  useEffect(() => {
    const u1 = onInstalledCatalogChange((list) => setInstalledIds(new Set(list.map((x) => x.id))));
    const u2 = onCatalogDownloadChange(() => setTick((n) => n + 1));
    const u3 = onOnlineCacheChange(() => setTick((n) => n + 1));
    return () => { u1(); u2(); u3(); };
  }, []);

  const languages = useMemo(() => {
    const map = new Map<string, string>();
    for (const b of catalog) {
      const low = b.language.toLowerCase();
      if (!map.has(low)) map.set(low, b.languageName);
    }
    return [...map.entries()].sort((a, b) => a[1].localeCompare(b[1], "fr"));
  }, [catalog]);

  const filtered = useMemo(
    () => filterCatalogBibles(catalog, query, category, language, installedIds),
    [catalog, query, category, language, installedIds],
  );

  const visible = filtered.slice(0, limit);

  const handleSelect = (bible: CatalogBible) => {
    void installAndDownloadCatalogBible(bible).then(() => {
      qc.invalidateQueries({ queryKey: ["translations-v5"] });
    });
    qc.invalidateQueries({ queryKey: ["translations-v5"] });
    toast.success(`Téléchargement hors ligne lancé : ${bible.name}`);
  };

  return (
    <AppScreen
      title="Trouver une Bible"
      subtitle="Recherchez parmi plus de 1 000 traductions et téléchargez-les silencieusement hors ligne"
    >
      <div className="space-y-3">
        <div className="relative">
          <Search className="pointer-events-none absolute left-3.5 top-1/2 h-4 w-4 -translate-y-1/2 text-muted-foreground" />
          <input
            ref={inputRef}
            type="text"
            value={query}
            onChange={(e) => { setQuery(e.target.value); setLimit(PAGE_SIZE); }}
            placeholder="Rechercher par nom, sigle ou langue (ex: Français, Lingala, Swahili, KJV…)"
            className="w-full rounded-xl border border-border bg-card py-2.5 pl-10 pr-10 text-sm focus:border-gold focus:outline-none"
          />
          {query ? (
            <button
              type="button"
              aria-label="Effacer la recherche"
              onClick={() => { setQuery(""); inputRef.current?.focus(); }}
              className="absolute right-2.5 top-1/2 grid h-7 w-7 -translate-y-1/2 place-items-center rounded-full text-muted-foreground hover:bg-accent hover:text-foreground"
            >
              <X className="h-4 w-4" />
            </button>
          ) : null}
        </div>

        <div className="-mx-5 flex gap-1.5 overflow-x-auto px-5 pb-1">
          {CATEGORIES.map((c) => (
            <button
              key={c.key}
              type="button"
              onClick={() => { setCategory(c.key); setLimit(PAGE_SIZE); }}
              className={`shrink-0 rounded-full border px-3 py-1.5 text-xs font-medium transition ${
                category === c.key ? "border-gold bg-gold text-gold-foreground" : "border-border text-muted-foreground hover:border-gold/50"
              }`}
            >
              {c.label}
            </button>
          ))}
        </div>

        <div className="flex flex-wrap items-center justify-between gap-2">
          <label className="flex items-center gap-2 text-xs text-muted-foreground">
            <Globe className="h-3.5 w-3.5 text-gold" />
            <select
              value={language}
              onChange={(e) => { setLanguage(e.target.value); setLimit(PAGE_SIZE); }}
              className="rounded-lg border border-border bg-card px-2.5 py-1.5 text-xs text-foreground"
            >
              <option value="all">Toutes les langues ({languages.length})</option>
              {languages.map(([code, label]) => (
                <option key={code} value={code}>{label} ({code.toUpperCase()})</option>
              ))}
            </select>
          </label>
          <span className="text-xs text-muted-foreground">
            {filtered.length} {filtered.length > 1 ? "Bibles trouvées" : "Bible trouvée"}
          </span>
        </div>
      </div>

      {isLoading ? (
        <div className="card-premium flex items-center gap-3 p-5 text-sm text-muted-foreground">
          <Loader2 className="h-4 w-4 animate-spin text-gold" />
          Chargement du catalogue mondial des Bibles…
        </div>
      ) : isError ? (
        <div className="card-premium space-y-2 p-5 text-sm">
          <p className="text-muted-foreground">Impossible de charger le catalogue pour le moment.</p>
          <button type="button" onClick={() => refetch()} className="rounded-full bg-gold px-4 py-1.5 text-xs font-semibold text-gold-foreground">
            Réessayer
          </button>
        </div>
      ) : visible.length === 0 ? (
        <p className="card-premium p-5 text-sm text-muted-foreground">Aucune Bible ne correspond à votre recherche.</p>
      ) : (
        <div className="space-y-2.5">
          {visible.map((b) => {
            const status = getCatalogDownloadStatus(b.id);
            const isInstalled = installedIds.has(b.id) || status.state === "done";
            return (
              <article key={b.id} className="card-premium flex items-center justify-between gap-3 p-4">
                <div className="min-w-0 flex-1">
                  <div className="flex flex-wrap items-center gap-1.5">
                    <span className="font-semibold leading-snug">{b.name}</span>
                    <span className="rounded-full bg-accent px-2 py-0.5 text-[10px] font-medium text-muted-foreground">
                      {b.languageName}
                    </span>
                  </div>
                  <p className="mt-1 text-xs text-muted-foreground">
                    {b.abbreviation} · {b.booksCount} livres · {b.source === "youversion" ? "YouVersion Officiel" : "Bibliothèque libre"}
                  </p>
                </div>

                <div className="flex shrink-0 items-center gap-2">
                  {status.state === "downloading" ? (
                    <span className="inline-flex items-center gap-1.5 rounded-full border border-gold/40 px-3 py-1.5 text-xs text-gold">
                      <Loader2 className="h-3.5 w-3.5 animate-spin" />
                      {status.progress ?? 10}%
                    </span>
                  ) : isInstalled ? (
                    <Link
                      to="/bible"
                      search={{ t: b.id, b: 43, c: 1 }}
                      className="inline-flex items-center gap-1.5 rounded-full bg-gold px-3.5 py-1.5 text-xs font-semibold text-gold-foreground"
                    >
                      <Check className="h-3.5 w-3.5" />
                      Lire
                    </Link>
                  ) : (
                    <button
                      type="button"
                      onClick={() => handleSelect(b)}
                      className="inline-flex items-center gap-1.5 rounded-full border border-gold/50 px-3.5 py-1.5 text-xs font-semibold transition hover:bg-gold hover:text-gold-foreground"
                    >
                      <Download className="h-3.5 w-3.5" />
                      Télécharger
                    </button>
                  )}
                </div>
              </article>
            );
          })}

          {filtered.length > limit ? (
            <button
              type="button"
              onClick={() => setLimit((n) => n + PAGE_SIZE)}
              className="card-premium flex w-full items-center justify-center gap-2 py-3 text-xs font-semibold text-gold hover:border-gold"
            >
              <BookOpen className="h-3.5 w-3.5" />
              Afficher plus ({filtered.length - limit} restantes)
            </button>
          ) : null}
        </div>
      )}
    </AppScreen>
  );
}