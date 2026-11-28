import { isMobileApp } from "@/lib/mobile-app";
import { useEffect, useState } from "react";
import { createFileRoute, Link } from "@tanstack/react-router";
import { useQuery } from "@tanstack/react-query";
import { BookA, Search } from "lucide-react";
import { AppScreen } from "@/components/layout/AppScreen";
import { useI18n } from "@/i18n/I18nProvider";
import { useAuth } from "@/hooks/useAuth";
import { supabase } from "@/integrations/supabase/client";
import { frenchPhonetic } from "@/lib/phonetics";
import type { Strong } from "@/lib/bible";
import { logStudyActivity } from "@/lib/study-activity";

export const Route = createFileRoute("/dictionnaire")({
  staticData: { sitemap: true },
  head: () => ({
    meta: [
      { title: "Dictionnaire biblique — Bible Light" },
      { name: "description", content: "Dictionnaire biblique : mots hébreux et grecs (Strong), translittération, prononciation, définitions, noms et lieux." },
      { property: "og:title", content: "Dictionnaire biblique — Bible Light" },
      { property: "og:description", content: "Mots originaux hébreux et grecs, définitions Strong, noms et lieux bibliques." },
      { property: "og:type", content: "website" },
      { name: "twitter:card", content: "summary" },
    ],
  }),
  component: DictionaryPage,
});

const LETTERS = "ABCDEFGHIJKLMNOPQRSTUVWXYZ".split("");
const clean = (s: string) => s.replace(/[%_,()]/g, " ").trim();

type StrongRow = Strong & { definition_fr?: string | null; kjv_def_fr?: string | null };

function DictionaryPage() {
  const { t, locale } = useI18n();
  const { user: account } = useAuth();
  // Android app: the full lexicon is bundled on the phone, so no account is needed.
  const user = account ?? (isMobileApp ? ({} as NonNullable<typeof account>) : null);
  const [q, setQ] = useState("");
  const [lang, setLang] = useState<"all" | "H" | "G">("all");
  const term = clean(q);

  const { data, isLoading, error } = useQuery({
    queryKey: ["dictionary", term, lang],
    enabled: !!user,
    queryFn: async () => {
      let req = supabase.from("strongs").select("*");
      if (/^[GHgh]\d{1,4}$/.test(term)) req = req.eq("id", term.toUpperCase());
      else if (/[\u0370-\u03FF\u1F00-\u1FFF\u0590-\u05FF]/.test(term)) req = req.ilike("lemma", `%${term}%`);
      else if (term.length === 1) req = req.ilike("translit", `${term}%`);
      else if (term) req = req.or(`translit.ilike.${term}%,kjv_def.ilike.%${term}%,definition.ilike.%${term}%`);
      if (lang !== "all") req = req.like("id", `${lang}%`);
      const { data, error } = await req.order("occurrences", { ascending: false }).limit(60);
      if (error) throw error;
      return data as StrongRow[];
    },
  });

  useEffect(() => {
    if (term && data && data.length > 0) {
      void logStudyActivity("dictionary", `${lang}:${term.toLowerCase()}`);
    }
  }, [term, lang, data]);

  return (
    <AppScreen title={t("dict.title")} subtitle={t("dict.subtitle")}>
      <Link to="/significations" className="card-premium surface-dawn flex items-center gap-3 p-4 transition hover:border-gold">
        <span className="grid h-10 w-10 shrink-0 place-items-center rounded-xl bg-primary text-primary-foreground"><BookA className="h-[18px] w-[18px]" /></span>
        <span className="min-w-0">
          <span className="block font-display text-lg font-semibold">{t("home.significations")}</span>
          <span className="block text-xs text-muted-foreground">{t("home.significations.hint")}</span>
        </span>
      </Link>

      {user ? (<>
      <label className="flex items-center gap-2 rounded-xl border border-border bg-card px-3 py-2">
        <Search className="h-4 w-4 shrink-0 text-muted-foreground" />
        <input value={q} onChange={(e) => setQ(e.target.value)} placeholder={t("dict.placeholder")} className="min-w-0 flex-1 bg-transparent outline-none" />
      </label>

      <div className="flex flex-wrap gap-2">
        {(["all", "H", "G"] as const).map((k) => (
          <button key={k} onClick={() => setLang(k)} className={`rounded-full px-3 py-1.5 text-sm ${lang === k ? "bg-primary text-primary-foreground" : "border border-border bg-card"}`}>
            {k === "all" ? t("search.mode.auto") : k === "H" ? t("word.hebrew") : t("word.greek")}
          </button>
        ))}
      </div>
      <div className="-mx-5 flex gap-1 overflow-x-auto px-5 pb-1">
        {LETTERS.map((l) => (
          <button key={l} onClick={() => setQ(l)} className={`h-8 w-8 shrink-0 rounded-lg text-sm ${q === l ? "bg-gold text-gold-foreground" : "border border-border bg-card"}`}>{l}</button>
        ))}
      </div>
      </>) : null}

      {!user ? (
        <div className="card-premium p-4 text-sm">
          <p className="text-muted-foreground">{t("dict.signin")}</p>
          <Link to="/auth" className="mt-2 inline-block text-gold">{t("common.signin")}</Link>
        </div>
      ) : isLoading ? (
        <p className="text-sm text-muted-foreground">{t("common.loading")}</p>
      ) : error ? (
        <p className="text-sm text-muted-foreground">{t("common.error")}</p>
      ) : !data?.length ? (
        <p className="text-sm text-muted-foreground">{t("search.none")}</p>
      ) : (
        <ul className="space-y-2">
          {data.map((s) => (
            <li key={s.id}>
              <Link to="/strong/$id" params={{ id: s.id }} className="card-premium block p-4 transition hover:border-gold">
                <div className="flex flex-wrap items-baseline gap-x-3 gap-y-1">
                  <span className="text-xs font-semibold text-gold">{s.id}</span>
                  <span className="font-display text-xl" dir="auto">{s.lemma}</span>
                  <span className="text-sm italic text-muted-foreground">{s.translit}</span>
                  {s.translit ? <span className="text-xs text-muted-foreground">« {frenchPhonetic(s.translit)} »</span> : null}
                </div>
                <p className="mt-1 line-clamp-2 text-sm text-muted-foreground">{((locale === "fr" ? s.kjv_def_fr ?? s.definition_fr ?? s.kjv_def ?? s.definition : s.kjv_def ?? s.definition) ?? "").replace(/\[idiom\]/gi, "[expression]")}</p>
                <p className="mt-1 text-xs text-muted-foreground">{s.occurrences} {t("word.occurrences").toLowerCase()}</p>
              </Link>
            </li>
          ))}
        </ul>
      )}
      <p className="text-xs text-muted-foreground">{t("word.source")}</p>
    </AppScreen>
  );
}
