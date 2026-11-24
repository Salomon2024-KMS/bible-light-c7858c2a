import { createFileRoute, Link, useNavigate } from "@tanstack/react-router";
import { useQuery } from "@tanstack/react-query";
import { useServerFn } from "@tanstack/react-start";
import { useState } from "react";
import { z } from "zod";
import { ChevronLeft, ChevronRight, Sparkles } from "lucide-react";
import { toast } from "sonner";
import { AppScreen } from "@/components/layout/AppScreen";
import { PageLoader } from "@/components/layout/PageLoader";
import { useI18n } from "@/i18n/I18nProvider";
import type { TranslationKey } from "@/i18n/locales";
import { booksQuery, chapterQuery, DEFAULT_TR, refLabel, stripTags, type Book } from "@/lib/bible";
import { chapterEntitiesQuery, chapterStrongsQuery, chapterXrefsQuery, formatYear } from "@/lib/encyclo";
import { getCommentary } from "@/lib/commentary.functions";
import { loadCommentary } from "@/lib/commentary-local";
import { createThread } from "@/lib/ai-threads";
import { useAuth } from "@/hooks/useAuth";
import { supabase } from "@/integrations/supabase/client";

export const Route = createFileRoute("/passage")({
  staticData: { sitemap: true },
  validateSearch: z.object({ b: z.number().int().min(1).max(66).catch(43), c: z.number().int().min(1).catch(3) }),
  head: () => ({
    meta: [
      { title: "Mode étude d'un passage — Bible Light" },
      { name: "description", content: "Texte, mots grecs et hébreux, références croisées, contexte, personnages, lieux, commentaires et IA pour chaque chapitre." },
      { property: "og:title", content: "Mode étude d'un passage — Bible Light" },
      { property: "og:description", content: "Toutes les ressources d'étude d'un chapitre biblique réunies." },
      { property: "og:type", content: "website" },
      { name: "twitter:card", content: "summary" },
    ],
  }),
  component: PassagePage,
});

const TABS = ["text", "strong", "xrefs", "context", "people", "places", "timeline", "commentary", "ai", "notes"] as const;
type Tab = (typeof TABS)[number];

function PassagePage() {
  const { b, c } = Route.useSearch();
  const { t, locale } = useI18n();
  const navigate = useNavigate();
  const [tab, setTab] = useState<Tab>("text");
  const books = useQuery(booksQuery).data;
  const book = books?.find((x) => x.num === b);
  const go = (nb: number, nc: number) => navigate({ to: "/passage", search: { b: nb, c: nc } });

  return (
    <AppScreen title={t("study.passage")} subtitle={book ? refLabel(books, b, c, undefined, locale) : ""}>
      <div className="flex items-center gap-2">
        <select value={b} onChange={(e) => go(Number(e.target.value), 1)} className="min-w-0 flex-1 rounded-xl border border-border bg-card px-3 py-2">
          {books?.map((x) => (
            <option key={x.num} value={x.num}>{locale === "fr" ? x.name_fr : x.name_en}</option>
          ))}
        </select>
        <button disabled={c <= 1} onClick={() => go(b, c - 1)} className="rounded-full border border-border p-2 disabled:opacity-40" aria-label="-"><ChevronLeft className="h-4 w-4" /></button>
        <span className="w-8 text-center font-display text-lg">{c}</span>
        <button disabled={!!book && c >= book.chapters} onClick={() => go(b, c + 1)} className="rounded-full border border-border p-2 disabled:opacity-40" aria-label="+"><ChevronRight className="h-4 w-4" /></button>
      </div>

      <nav className="-mx-5 flex gap-1.5 overflow-x-auto px-5 pb-1">
        {TABS.map((k) => (
          <button key={k} onClick={() => setTab(k)} className={`shrink-0 rounded-full px-3 py-1.5 text-sm ${tab === k ? "bg-primary text-primary-foreground" : "border border-border bg-card"}`}>
            {t(`study.tab.${k}` as TranslationKey)}
          </button>
        ))}
      </nav>

      <div className="card-premium p-4">
        {tab === "text" && <TextTab b={b} c={c} />}
        {tab === "strong" && <StrongTab b={b} c={c} />}
        {tab === "xrefs" && <XrefsTab b={b} c={c} books={books} />}
        {(tab === "context" || tab === "people" || tab === "places" || tab === "timeline") && <EntitiesTab b={b} c={c} mode={tab} />}
        {tab === "commentary" && <CommentaryTab b={b} c={c} />}
        {tab === "ai" && <AiTab label={book ? refLabel(books, b, c, undefined, locale) : ""} />}
        {tab === "notes" && <NotesTab b={b} c={c} />}
      </div>
    </AppScreen>
  );
}

function TextTab({ b, c }: { b: number; c: number }) {
  const { t } = useI18n();
  const verses = useQuery(chapterQuery(DEFAULT_TR, b, c)).data;
  return (
    <div className="space-y-3">
      <p className="scripture text-[17px] leading-relaxed">
        {verses?.map((v) => (
          <span key={v.verse}><sup className="mr-1 text-gold">{v.verse}</sup>{stripTags(v.text)} </span>
        ))}
      </p>
      <Link to="/bible" search={{ t: DEFAULT_TR, b, c }} className="text-sm text-gold underline-offset-4 hover:underline">{t("study.open_reader")}</Link>
    </div>
  );
}

function StrongTab({ b, c }: { b: number; c: number }) {
  const { t } = useI18n();
  const { data } = useQuery(chapterStrongsQuery(b, c));
  if (!data) return <p className="text-sm text-muted-foreground">{t("common.loading")}</p>;
  if (!data.length) return <p className="text-sm text-muted-foreground">{t("study.no_data")}</p>;
  return (
    <ul className="divide-y divide-border">
      {data.map((s) => (
        <li key={s.id}>
          <Link to="/strong/$id" params={{ id: s.id }} className="flex items-baseline gap-3 py-2">
            <span className="w-14 shrink-0 text-xs text-gold">{s.id}</span>
            <span className="font-display text-lg">{s.lemma}</span>
            <span className="text-sm italic text-muted-foreground">{s.translit}</span>
            <span className="ml-auto truncate text-xs text-muted-foreground">{s.kjv_def?.slice(0, 40)} · ×{s.here}</span>
          </Link>
        </li>
      ))}
    </ul>
  );
}

function XrefsTab({ b, c, books }: { b: number; c: number; books: Book[] | undefined }) {
  const { t, locale } = useI18n();
  const { data } = useQuery(chapterXrefsQuery(b, c));
  if (!data) return <p className="text-sm text-muted-foreground">{t("common.loading")}</p>;
  if (!data.length) return <p className="text-sm text-muted-foreground">{t("study.no_data")}</p>;
  return (
    <div className="space-y-1">
      <ul className="grid gap-1 text-sm">
        {data.map((x, i) => (
          <li key={i} className="flex gap-2">
            <span className="w-10 shrink-0 text-gold">v.{x.verse}</span>
            <Link to="/bible" search={{ t: DEFAULT_TR, b: x.to_book, c: x.to_chapter, v: x.to_verse }} className="hover:underline">
              {refLabel(books, x.to_book, x.to_chapter, x.to_verse, locale)}{x.to_verse_end ? `–${x.to_verse_end}` : ""}
            </Link>
          </li>
        ))}
      </ul>
      <p className="pt-2 text-xs text-muted-foreground">{t("study.source")} : OpenBible.info — CC BY</p>
    </div>
  );
}

function EntitiesTab({ b, c, mode }: { b: number; c: number; mode: "context" | "people" | "places" | "timeline" }) {
  const { t } = useI18n();
  const { data } = useQuery(chapterEntitiesQuery(b, c));
  if (!data) return <p className="text-sm text-muted-foreground">{t("common.loading")}</p>;
  const people = (
    <div className="flex flex-wrap gap-2">
      {data.people.map((p) => (
        <Link key={p.slug} to="/personnages/$slug" params={{ slug: p.slug }} className="rounded-full border border-border px-3 py-1 text-sm hover:border-gold">{p.name}</Link>
      ))}
    </div>
  );
  const places = (
    <div className="flex flex-wrap gap-2">
      {data.places.map((p) => (
        <Link key={p.slug} to="/lieux/$slug" params={{ slug: p.slug }} className="rounded-full border border-border px-3 py-1 text-sm hover:border-gold">{p.name}</Link>
      ))}
    </div>
  );
  const events = (
    <ol className="space-y-2 border-l border-gold/50 pl-4">
      {data.events.map((e) => (
        <li key={e.id} className="text-sm">
          <span className="block text-xs text-gold">{formatYear(e.start_year, t("timeline.bc"), t("timeline.ad"))}</span>
          {e.title}
        </li>
      ))}
    </ol>
  );
  const empty = (n: number) => (n ? null : <p className="text-sm text-muted-foreground">{t("study.no_data")}</p>);
  return (
    <div className="space-y-4">
      {(mode === "context" || mode === "timeline") && (
        <section><h3 className="mb-2 font-display text-lg">{t("study.tab.timeline")}</h3>{empty(data.events.length)}{events}</section>
      )}
      {(mode === "context" || mode === "people") && (
        <section><h3 className="mb-2 font-display text-lg">{t("study.tab.people")}</h3>{empty(data.people.length)}{people}</section>
      )}
      {(mode === "context" || mode === "places") && (
        <section><h3 className="mb-2 font-display text-lg">{t("study.tab.places")}</h3>{empty(data.places.length)}{places}</section>
      )}
      <p className="text-xs text-muted-foreground">{t("study.source")} : {t("licence.theographic")}. {t("timeline.note")}</p>
    </div>
  );
}

const COMMENTARY_IDS = [
  ["matthew-henry", "Matthew Henry"],
  ["jamieson-fausset-brown", "Jamieson-Fausset-Brown"],
  ["adam-clarke", "Adam Clarke"],
] as const;

function CommentaryTab({ b, c }: { b: number; c: number }) {
  const { t, locale } = useI18n();
  const [id, setId] = useState<(typeof COMMENTARY_IDS)[number][0]>("matthew-henry");
  const fetchIt = useServerFn(getCommentary);
  const { data, isLoading } = useQuery({ queryKey: ["commentary", id, b, c, locale], queryFn: () => loadCommentary(() => fetchIt({ data: { id, book: b, chapter: c, locale } }), { id, book: b, chapter: c, locale }), staleTime: Infinity });
  return (
    <div className="space-y-3">
      <div className="flex flex-wrap gap-2">
        {COMMENTARY_IDS.map(([k, n]) => (
          <button key={k} onClick={() => setId(k)} className={`rounded-full px-3 py-1 text-xs ${id === k ? "bg-primary text-primary-foreground" : "border border-border"}`}>{n}</button>
        ))}
      </div>
      <p className="text-xs text-muted-foreground">{t("study.commentary.notice")}</p>
      {isLoading ? <PageLoader /> : null}
      {data && data.items.length ? (
        <>
          <div className="max-h-[60vh] space-y-3 overflow-y-auto pr-1">
            {data.items.map((it) => (
              <p key={it.verse} className="text-sm leading-relaxed"><span className="mr-1 font-semibold text-gold">v.{it.verse}</span>{it.text}</p>
            ))}
          </div>
          <p className="text-xs text-muted-foreground">{t("study.source")} : {data.source} (bible.helloao.org){data.translated ? ` · ${t("study.commentary.translated")}` : ""}</p>
        </>
      ) : !isLoading ? (
        <p className="text-sm text-muted-foreground">{t("study.no_data")}</p>
      ) : null}
    </div>
  );
}

function AiTab({ label }: { label: string }) {
  const { t } = useI18n();
  const { user } = useAuth();
  const navigate = useNavigate();
  const ask = async (k: TranslationKey) => {
    if (!user) return navigate({ to: "/auth" });
    try {
      const id = await createThread();
      navigate({ to: "/ia/$threadId", params: { threadId: id }, search: { q: `${t(k)} — ${label}` } });
    } catch (e) {
      toast.error((e as Error).message);
    }
  };
  return (
    <div className="grid gap-2">
      {(["study.ai.explain", "study.ai.summary", "study.ai.context", "study.ai.words", "study.ai.parallels"] as const).map((k) => (
        <button key={k} onClick={() => ask(k)} className="flex items-center gap-2 rounded-xl border border-border px-3 py-2.5 text-left text-sm hover:border-gold">
          <Sparkles className="h-4 w-4 text-gold" /> {t(k)}
        </button>
      ))}
    </div>
  );
}

function NotesTab({ b, c }: { b: number; c: number }) {
  const { t } = useI18n();
  const { user } = useAuth();
  const { data } = useQuery({
    queryKey: ["notes", user?.id, b, c],
    enabled: !!user,
    queryFn: async () => (await supabase.from("notes").select("verse,content").eq("book", b).eq("chapter", c).order("verse")).data ?? [],
  });
  if (!user) return <Link to="/auth" className="text-sm text-gold">{t("study.notes.signin")}</Link>;
  if (!data?.length) return <p className="text-sm text-muted-foreground">{t("study.no_data")}</p>;
  return (
    <ul className="space-y-2 text-sm">
      {data.map((n) => (
        <li key={n.verse}><span className="mr-2 text-gold">v.{n.verse}</span>{n.content}</li>
      ))}
    </ul>
  );
}
