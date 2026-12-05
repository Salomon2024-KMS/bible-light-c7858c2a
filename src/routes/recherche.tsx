import { useEffect, useState } from "react";
import { createFileRoute, Link, useNavigate } from "@tanstack/react-router";
import { useQuery } from "@tanstack/react-query";
import { z } from "zod";
import { Search, Sparkles } from "lucide-react";
import { toast } from "sonner";
import { VoiceButton } from "@/components/search/VoiceButton";
import { normalizeSpoken } from "@/lib/personal";
import { createThread } from "@/lib/ai-threads";
import { useAuth } from "@/hooks/useAuth";
import { AppScreen } from "@/components/layout/AppScreen";
import { usePreferredTranslation } from "@/lib/preferred-translation";
import { useI18n } from "@/i18n/I18nProvider";
import { supabase } from "@/integrations/supabase/client";
import { DEFAULT_TR, booksQuery, parseReference, refLabel, stripTags, translationsQuery, type Strong } from "@/lib/bible";
import { isYouVersionTranslation } from "@/lib/youversion";
import { isEmbeddedTranslation, searchEmbeddedBible } from "@/lib/embedded-bibles";

const schema = z.object({ q: z.string().optional(), t: z.string().optional() });

export const Route = createFileRoute("/recherche")({
  staticData: { sitemap: true },
  validateSearch: schema,
  head: () => ({
    meta: [
      { title: "Recherche et concordance — Bible Light" },
      { name: "description", content: "Concordance biblique : cherchez un mot français, grec ou hébreu, un numéro Strong ou une référence." },
      { property: "og:title", content: "Recherche et concordance — Bible Light" },
      { property: "og:description", content: "Mots, références, Strong grec et hébreu, avec accès direct à chaque verset." },
      { property: "og:type", content: "website" },
      { name: "twitter:card", content: "summary" },
    ],
  }),
  component: SearchPage,
});

const escapeLike = (s: string) => s.replace(/[%_,()]/g, " ").trim();

function SearchPage() {
  const { t, locale } = useI18n();
  const s = Route.useSearch();
  const navigate = useNavigate({ from: "/recherche" });
  const [input, setInput] = useState(s.q ?? "");
  useEffect(() => setInput(s.q ?? ""), [s.q]);
  const q = (s.q ?? "").trim();
  const prefTr = usePreferredTranslation();
  const tr = s.t ?? prefTr;
  const { data: books } = useQuery(booksQuery);
  const { data: translations } = useQuery(translationsQuery);

  const ref = books && q ? parseReference(q, books) : null;
  const isStrongNum = /^[GHgh]\d{1,4}$/.test(q);
  const isNatural = !ref && (q.split(/\s+/).length >= 3 || q.endsWith("?"));
  const { user } = useAuth();
  const askAi = async () => {
    if (!user) return navigate({ to: "/auth" });
    try {
      const id = await createThread();
      navigate({ to: "/ia/$threadId", params: { threadId: id }, search: { q } });
    } catch (e) {
      toast.error((e as Error).message);
    }
  };
  const isOriginal = /[\u0370-\u03FF\u1F00-\u1FFF\u0590-\u05FF]/.test(q);

  const strongs = useQuery({
    queryKey: ["search-strongs", q],
    enabled: q.length >= 2 && !ref,
    queryFn: async () => {
      if (isStrongNum) {
        const { data, error } = await supabase.from("strongs").select("*").eq("id", q.toUpperCase());
        if (error) throw error;
        return data as Strong[];
      }
      const term = escapeLike(q);
      const col = isOriginal ? "lemma" : "translit";
      const { data, error } = await supabase
        .from("strongs")
        .select("*")
        .or(isOriginal ? `${col}.ilike.%${term}%` : `translit.ilike.${term}%,kjv_def.ilike.%${term}%`)
        .order("occurrences", { ascending: false })
        .limit(12);
      if (error) throw error;
      return data as Strong[];
    },
  });

  const verses = useQuery({
    queryKey: ["search-verses", q, tr],
    enabled: q.length >= 2 && !ref && !isStrongNum && !isOriginal,
    queryFn: async () => {
      if (isEmbeddedTranslation(tr)) {
        return searchEmbeddedBible(tr, q, 100);
      }
      const { data, error } = await supabase.rpc("search_verses", { q: escapeLike(q), tr, lim: 100 });
      if (error) throw error;
      return data;
    },
  });

  const submit = (e: React.FormEvent) => {
    e.preventDefault();
    navigate({ search: { q: input, t: tr } });
  };

  const highlight = (text: string) => {
    const plain = stripTags(text);
    const term = escapeLike(q);
    if (!term) return plain;
    const i = plain.toLowerCase().indexOf(term.toLowerCase());
    if (i < 0) return plain;
    return (
      <>
        {plain.slice(0, i)}
        <mark className="rounded-sm bg-accent px-0.5 text-foreground">{plain.slice(i, i + term.length)}</mark>
        {plain.slice(i + term.length)}
      </>
    );
  };

  return (
    <AppScreen title={t("search.title")} subtitle={t("search.subtitle")}>
      <form onSubmit={submit} className="card-premium flex items-center gap-3 px-4 py-3">
        <Search className="h-4 w-4 shrink-0 text-muted-foreground" strokeWidth={1.8} />
        <input
          type="text"
          inputMode="search"
          value={input}
          onChange={(e) => setInput(e.target.value)}
          placeholder={t("search.placeholder")}
          className="min-w-0 flex-1 bg-transparent text-sm outline-none placeholder:text-muted-foreground"
        />
        <VoiceButton onResult={(said) => { const q2 = normalizeSpoken(said); setInput(q2); navigate({ search: { q: q2, t: tr } }); }} />
      </form>
      <label className="flex items-center gap-2 text-xs text-muted-foreground">
        {t("search.in")}
        <select value={tr} onChange={(e) => navigate({ search: { q: s.q, t: e.target.value } })} className="rounded-full border border-border bg-card px-3 py-1 text-xs font-semibold text-foreground">
          {translations
            ?.filter((x) => !x.online && !isYouVersionTranslation(x.id))
            .map((x) => <option key={x.id} value={x.id}>{x.name}</option>)}
        </select>
      </label>

      {!q ? <p className="text-sm text-muted-foreground">{t("search.hint")}</p> : null}

      {isNatural ? (
        <button onClick={askAi} className="card-premium flex w-full items-start gap-3 p-4 text-left hover:border-gold">
          <Sparkles className="mt-0.5 h-5 w-5 shrink-0 text-gold" />
          <span><span className="block font-medium">{t("search.ask_ai")}</span><span className="text-xs text-muted-foreground">{t("search.ask_ai.hint")}</span></span>
        </button>
      ) : null}

      {ref ? (
        <Link to="/bible" search={{ t: tr, b: ref.book, c: ref.chapter, v: ref.verse }} className="card-premium block p-4">
          <p className="font-display text-2xl">{refLabel(books, ref.book, ref.chapter, ref.verse, locale)}</p>
          <p className="text-xs text-gold">{t("common.open")} →</p>
        </Link>
      ) : null}

      {strongs.data?.length ? (
        <section>
          <p className="mb-2 text-xs font-semibold uppercase tracking-[0.18em] text-muted-foreground">{t("search.mode.strong")}</p>
          <div className="space-y-2">
            {strongs.data.map((st) => (
              <Link key={st.id} to="/strong/$id" params={{ id: st.id }} className="card-premium flex items-center gap-3 p-3">
                <span className="w-14 shrink-0 text-xs font-semibold text-gold">{st.id}</span>
                <span className="text-xl">{st.lemma}</span>
                <span className="min-w-0 flex-1 truncate text-xs text-muted-foreground">
                  {st.translit} · {st.kjv_def}
                </span>
                <span className="text-xs text-muted-foreground">×{st.occurrences}</span>
              </Link>
            ))}
          </div>
        </section>
      ) : null}

      {verses.data ? (
        <section>
          <p className="mb-2 text-xs font-semibold uppercase tracking-[0.18em] text-muted-foreground">
            {verses.data.length}
            {verses.data.length >= 100 ? "+" : ""} {t("search.results")}
          </p>
          {verses.data.length === 0 ? <p className="text-sm text-muted-foreground">{t("search.none")}</p> : null}
          <div className="space-y-2">
            {verses.data.map((v) => (
              <Link key={`${v.book}.${v.chapter}.${v.verse}`} to="/bible" search={{ t: tr, b: v.book, c: v.chapter, v: v.verse }} className="card-premium block p-4">
                <p className="text-xs font-semibold text-gold">{refLabel(books, v.book, v.chapter, v.verse, locale)}</p>
                <p className="mt-1 font-scripture text-sm leading-relaxed">{highlight(v.text)}</p>
              </Link>
            ))}
          </div>
        </section>
      ) : null}
      {(verses.isFetching || strongs.isFetching) && q ? <p className="text-sm text-muted-foreground">{t("common.loading")}</p> : null}
    </AppScreen>
  );
}
