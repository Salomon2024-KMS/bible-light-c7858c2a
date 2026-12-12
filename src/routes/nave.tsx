import { useMemo, useState } from "react";
import { createFileRoute, Link, useNavigate } from "@tanstack/react-router";
import { useQuery } from "@tanstack/react-query";
import { z } from "zod";
import { ArrowLeft, Search } from "lucide-react";
import { AppScreen } from "@/components/layout/AppScreen";
import { PageLoader } from "@/components/layout/PageLoader";
import { useI18n } from "@/i18n/I18nProvider";
import { booksQuery, refLabel } from "@/lib/bible";
import { usePreferredTranslation } from "@/lib/preferred-translation";

type NaveRef = [number, number, number, number];
type NaveTopic = { s: string; e: [string, NaveRef[]][] };

const naveQuery = {
  queryKey: ["nave-index"],
  staleTime: Infinity,
  queryFn: async (): Promise<NaveTopic[]> => {
    const r = await fetch("/data/nave.json");
    if (!r.ok) throw new Error("nave");
    return (await r.json()) as NaveTopic[];
  },
};

export const Route = createFileRoute("/nave")({
  validateSearch: z.object({ s: z.string().optional() }),
  staticData: { sitemap: true },
  head: () => ({
    meta: [
      { title: "Index thématique Nave — Bible Light" },
      { name: "description", content: "Plus de 5 000 sujets bibliques avec leurs références (Nave's Topical Bible, domaine public)." },
      { property: "og:title", content: "Index thématique Nave — Bible Light" },
      { property: "og:description", content: "Explorez la Bible par sujets : personnes, doctrines, lieux et thèmes." },
      { property: "og:type", content: "website" },
      { name: "twitter:card", content: "summary" },
    ],
  }),
  component: NavePage,
});

function NavePage() {
  const { s } = Route.useSearch();
  const navigate = useNavigate();
  const { t, locale } = useI18n();
  const tr = usePreferredTranslation();
  const [q, setQ] = useState("");
  const { data: books } = useQuery(booksQuery);
  const { data, isLoading, error } = useQuery(naveQuery);
  const results = useMemo(() => {
    const list = data ?? [];
    const needle = q.trim().toLowerCase();
    return (needle ? list.filter((x) => x.s.toLowerCase().includes(needle)) : list).slice(0, 200);
  }, [data, q]);
  const topic = s ? data?.find((x) => x.s === s) : undefined;

  if (isLoading) return <AppScreen title={t("nave.title")}><PageLoader /></AppScreen>;
  if (error) return <AppScreen title={t("nave.title")}><p className="text-sm text-muted-foreground">{t("nave.error")}</p></AppScreen>;

  if (topic) {
    return (
      <AppScreen title={topic.s} subtitle={t("nave.source")}>
        <Link to="/nave" className="inline-flex items-center gap-1 text-sm text-muted-foreground"><ArrowLeft className="h-4 w-4" />{t("nave.all")}</Link>
        <ul className="space-y-3">
          {topic.e.map(([text, refs], i) => (
            <li key={i} className="card-premium p-3">
              {text ? <p className="text-sm font-medium">{text}</p> : null}
              <div className="mt-1 flex flex-wrap gap-x-2 gap-y-1 text-xs">
                {refs.map(([b, c, v, e], j) => (
                  <Link key={j} to="/bible" search={v ? { t: tr, b, c, v } : { t: tr, b, c }} className="text-gold underline">
                    {refLabel(books, b, c, v || undefined, locale)}{e ? `-${e}` : ""}
                  </Link>
                ))}
              </div>
            </li>
          ))}
        </ul>
      </AppScreen>
    );
  }

  return (
    <AppScreen title={t("nave.title")} subtitle={t("nave.subtitle")}>
      <label className="flex items-center gap-2 rounded-xl border border-border px-3 py-2">
        <Search className="h-4 w-4 text-muted-foreground" />
        <input value={q} onChange={(e) => setQ(e.target.value)} placeholder={t("nave.search")} aria-label={t("nave.search")} className="min-w-0 flex-1 bg-transparent text-sm outline-hidden" />
      </label>
      <p className="text-xs text-muted-foreground">{t("nave.source")}</p>
      <div className="grid gap-2 sm:grid-cols-2">
        {results.map((x) => (
          <button key={x.s} type="button" onClick={() => void navigate({ to: "/nave", search: { s: x.s } })} className="card-premium min-w-0 p-3 text-left">
            <p className="truncate font-semibold">{x.s}</p>
            <p className="text-xs text-muted-foreground">{x.e.length} {t("nave.entries")}</p>
          </button>
        ))}
      </div>
    </AppScreen>
  );
}
