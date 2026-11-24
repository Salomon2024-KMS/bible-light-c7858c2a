import { useState } from "react";
import { createFileRoute, Link, useNavigate } from "@tanstack/react-router";
import { useQuery } from "@tanstack/react-query";
import { AppScreen } from "@/components/layout/AppScreen";
import { WordPanel } from "@/components/bible/WordPanel";
import { Button } from "@/components/ui/button";
import { useI18n } from "@/i18n/I18nProvider";
import { supabase } from "@/integrations/supabase/client";
import { booksQuery, fetchVerses, refLabel, strongOccurrencesQuery } from "@/lib/bible";
import { usePreferredTranslation } from "@/lib/preferred-translation";

export const Route = createFileRoute("/strong/$id")({
  staticData: { sitemap: false },
  head: ({ params }) => ({
    meta: [
      { title: `${params.id} — Strong 2.0 — Bible Light` },
      { name: "description", content: `Étude du mot original ${params.id} : définition, racine, fréquence, concordance et traductions.` },
      { property: "og:title", content: `${params.id} — Strong 2.0` },
      { property: "og:description", content: "Explorez les mots grecs et hébreux de la Bible." },
      { property: "og:type", content: "article" },
      { name: "twitter:card", content: "summary" },
    ],
  }),
  component: StrongPage,
});

function StrongPage() {
  const { id } = Route.useParams();
  const navigate = useNavigate();
  const { t, locale } = useI18n();
  const preferredTranslation = usePreferredTranslation();
  const [limit, setLimit] = useState(40);
  const { data: books } = useQuery(booksQuery);
  const bookStats = useQuery({
    queryKey: ["strong-books", id],
    queryFn: async () => {
      const { data, error } = await supabase.rpc("strong_book_stats", { sid: id });
      if (error) throw error;
      return data;
    },
  });
  const words = useQuery({
    queryKey: ["strong-words", id],
    queryFn: async () => {
      const { data, error } = await supabase.rpc("strong_word_stats", { sid: id });
      if (error) throw error;
      return data;
    },
  });
  const occ = useQuery(strongOccurrencesQuery(id, limit));
  const texts = useQuery({
    queryKey: ["strong-texts", id, limit, preferredTranslation],
    enabled: !!occ.data,
    queryFn: async () => {
      const refs = occ.data?.slice(0, limit) ?? [];
      return fetchVerses(preferredTranslation, refs);
    },
  });
  const max = Math.max(1, ...(bookStats.data ?? []).map((r) => Number(r.n)));

  return (
    <AppScreen title={t("strong.title")} subtitle={id}>
      <WordPanel id={id} onOpen={(nid) => navigate({ to: "/strong/$id", params: { id: nid } })} />

      <section className="card-premium p-4">
        <p className="mb-3 text-xs font-semibold uppercase tracking-[0.18em] text-muted-foreground">{t("strong.frequency")}</p>
        <div className="space-y-1.5">
          {bookStats.data?.map((r) => (
            <div key={r.book} className="grid grid-cols-[7rem_minmax(0,1fr)_2.5rem] items-center gap-2 text-xs">
              <span className="truncate">{refLabel(books, r.book, 0, undefined, locale).replace(/ 0$/, "")}</span>
              <span className="h-2 rounded-full bg-gold" style={{ width: `${(Number(r.n) / max) * 100}%` }} />
              <span className="text-right text-muted-foreground">{r.n}</span>
            </div>
          ))}
        </div>
      </section>

      <section className="card-premium p-4">
        <p className="mb-3 text-xs font-semibold uppercase tracking-[0.18em] text-muted-foreground">{t("strong.words")}</p>
        <div className="flex flex-wrap gap-2">
          {words.data?.map((w) => (
            <span key={w.word} className="rounded-full bg-secondary px-3 py-1 text-xs">
              {w.word} <span className="text-muted-foreground">×{w.n}</span>
            </span>
          ))}
        </div>
      </section>

      <section>
        <p className="mb-3 text-xs font-semibold uppercase tracking-[0.18em] text-muted-foreground">{t("strong.concordance")}</p>
        <div className="space-y-3">
          {occ.data?.map((r) => {
            const k = `${r.book}.${r.chapter}.${r.verse}`;
            return (
              <Link key={k} to="/bible" search={{ b: r.book, c: r.chapter, v: r.verse }} className="card-premium block p-4">
                <p className="text-xs font-semibold text-gold">{refLabel(books, r.book, r.chapter, r.verse, locale)}</p>
                <p className="mt-1 font-scripture text-sm leading-relaxed">{texts.data?.get(k) ?? "…"}</p>
              </Link>
            );
          })}
        </div>
        {occ.data && occ.data.length >= limit - 5 ? (
          <Button type="button" variant="outline" onClick={() => setLimit((l) => l + 40)} className="mt-4 w-full rounded-full">
            {t("strong.more")}
          </Button>
        ) : null}
      </section>
    </AppScreen>
  );
}
