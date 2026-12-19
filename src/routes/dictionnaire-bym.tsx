import { useMemo, useState } from "react";
import { createFileRoute, Link } from "@tanstack/react-router";
import { useQuery } from "@tanstack/react-query";
import { Search } from "lucide-react";
import { AppScreen } from "@/components/layout/AppScreen";
import { PageLoader } from "@/components/layout/PageLoader";
import { useI18n } from "@/i18n/I18nProvider";

/** One entry of the BYM dictionary bundled in `public/data/bjc-dictionary.json` (offline). */
type Entry = { w: string; e: string; d: string; r: [number, number, number, string][] };

const dictionaryQuery = {
  queryKey: ["bjc-dictionary"],
  staleTime: Infinity,
  networkMode: "always" as const,
  queryFn: async (): Promise<Entry[]> => {
    const r = await fetch("/data/bjc-dictionary.json");
    if (!r.ok) throw new Error("bjc-dictionary");
    return (await r.json()) as Entry[];
  },
};

const fold = (s: string) =>
  s
    .normalize("NFD")
    .replace(/[\u0300-\u036f]/g, "")
    .toLowerCase();

export const Route = createFileRoute("/dictionnaire-bym")({
  staticData: { sitemap: true },
  head: () => ({
    meta: [
      { title: "Dictionnaire BYM — Bible Light" },
      { name: "description", content: "456 mots de la Bible expliqués en français avec leur origine hébraïque ou grecque, consultables sans Internet." },
      { property: "og:title", content: "Dictionnaire BYM — Bible Light" },
      { property: "og:description", content: "Noms, lieux et notions bibliques expliqués, avec étymologie et références." },
      { property: "og:type", content: "website" },
      { name: "twitter:card", content: "summary" },
    ],
  }),
  component: BymDictionaryPage,
});

function BymDictionaryPage() {
  const { t } = useI18n();
  const [q, setQ] = useState("");
  const { data, isLoading, error } = useQuery(dictionaryQuery);
  const results = useMemo(() => {
    const list = data ?? [];
    const needle = fold(q.trim());
    return needle ? list.filter((x) => fold(x.w).includes(needle)) : list;
  }, [data, q]);

  if (isLoading) return <AppScreen title={t("bjcdict.title")}><PageLoader /></AppScreen>;
  if (error) return <AppScreen title={t("bjcdict.title")}><p className="text-sm text-muted-foreground">{t("bjcdict.error")}</p></AppScreen>;

  return (
    <AppScreen title={t("bjcdict.title")} subtitle={t("bjcdict.subtitle")}>
      <label className="flex items-center gap-2 rounded-xl border border-border px-3 py-2">
        <Search className="h-4 w-4 text-muted-foreground" />
        <input value={q} onChange={(e) => setQ(e.target.value)} placeholder={t("bjcdict.search")} aria-label={t("bjcdict.search")} className="min-w-0 flex-1 bg-transparent text-sm outline-hidden" />
      </label>
      <p className="text-xs text-muted-foreground">{t("bjcdict.source")}</p>
      {results.length === 0 ? <p className="text-sm text-muted-foreground">{t("bjcdict.empty")}</p> : null}
      <ul className="space-y-2">
        {results.map((x) => (
          <li key={x.w} className="card-premium min-w-0 p-3">
            <h2 className="font-display text-base font-semibold">{x.w}</h2>
            {x.e ? <p className="mt-0.5 text-xs italic text-gold">{x.e}</p> : null}
            <p className="mt-1 text-sm text-muted-foreground">{x.d}</p>
            {x.r.length > 0 ? (
              <div className="mt-1.5 flex flex-wrap gap-x-3 gap-y-1 text-xs">
                {x.r.map(([b, c, v, label], i) => (
                  <Link key={i} to="/bible" search={{ t: "bjc", b, c, v }} className="text-gold underline">
                    {label}
                  </Link>
                ))}
              </div>
            ) : null}
          </li>
        ))}
      </ul>
    </AppScreen>
  );
}
