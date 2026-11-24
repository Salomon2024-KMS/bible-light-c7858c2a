import { createFileRoute, Link, useNavigate } from "@tanstack/react-router";
import { useQuery } from "@tanstack/react-query";
import { useServerFn } from "@tanstack/react-start";
import { useState } from "react";
import { ChevronLeft, Sparkles } from "lucide-react";
import { toast } from "sonner";
import { z } from "zod";
import { AppScreen } from "@/components/layout/AppScreen";
import { useI18n } from "@/i18n/I18nProvider";
import { booksQuery, chapterQuery, crossRefsQuery, fetchVerses, refLabel, stripTags, translationsQuery } from "@/lib/bible";
import { usePreferredTranslation } from "@/lib/preferred-translation";
import { getCommentary } from "@/lib/commentary.functions";
import { loadCommentary } from "@/lib/commentary-local";
import { createThread } from "@/lib/ai-threads";
import { useAuth } from "@/hooks/useAuth";

export const Route = createFileRoute("/etude_/verset")({
  staticData: { sitemap: false },
  validateSearch: z.object({ b: z.number().optional(), c: z.number().optional(), v: z.number().optional() }),
  head: () => ({
    meta: [
      { title: "Étudier un verset — Bible Light" },
      { name: "description", content: "Choisissez un livre, un chapitre et un verset : texte, parallèles et commentaires, avec l'IA." },
      { property: "og:title", content: "Étudier un verset — Bible Light" },
      { property: "og:description", content: "Commentaires du domaine public et passages parallèles pour chaque verset." },
      { property: "og:type", content: "website" },
      { name: "twitter:card", content: "summary" },
    ],
  }),
  component: VerseStudy,
});

const COMMS = ["matthew-henry", "jamieson-fausset-brown", "adam-clarke"] as const;
const sel = "rounded-lg border border-border bg-card px-2 py-2 text-sm";

function VerseStudy() {
  const { t, locale } = useI18n();
  const s = Route.useSearch();
  const navigate = useNavigate({ from: "/etude/verset" });
  const { user } = useAuth();
  const tr = usePreferredTranslation();
  const b = s.b ?? 43, c = s.c ?? 3, v = s.v ?? 16;
  const [comm, setComm] = useState<(typeof COMMS)[number]>("matthew-henry");
  const { data: books } = useQuery(booksQuery);
  const { data: trs } = useQuery(translationsQuery);
  const { data: chapter } = useQuery(chapterQuery(tr, b, c));
  const { data: xrefs } = useQuery(crossRefsQuery(b, c, v));
  const { data: xtexts } = useQuery({
    queryKey: ["xtexts", tr, b, c, v, xrefs?.length],
    enabled: !!xrefs?.length,
    queryFn: () => fetchVerses(tr, (xrefs ?? []).slice(0, 8).map((r) => ({ book: r.to_book, chapter: r.to_chapter, verse: r.to_verse }))),
  });
  const fetchComm = useServerFn(getCommentary);
  const { data: commentary, isLoading: cl } = useQuery({
    queryKey: ["comm", comm, b, c, locale],
    staleTime: Infinity,
    queryFn: () => loadCommentary(() => fetchComm({ data: { id: comm, book: b, chapter: c, locale } }), { id: comm, book: b, chapter: c, locale }),
  });
  const book = books?.find((x) => x.num === b);
  const verse = chapter?.find((x) => x.verse === v);
  const label = refLabel(books, b, c, v, locale);
  const commItems = (commentary?.items ?? []).filter((i) => i.verse <= v).slice(-1);
  const set = (p: { b?: number; c?: number; v?: number }) => navigate({ search: { b, c, v, ...p } });

  const askAi = async () => {
    if (!user) return navigate({ to: "/auth" });
    try {
      const id = await createThread();
      navigate({ to: "/ia/$threadId", params: { threadId: id }, search: { q: t("verse_study.prompt").replace("{ref}", label) } });
    } catch {
      toast.error(t("ai.error"));
    }
  };

  return (
    <AppScreen title={t("verse_study.title")} subtitle={t("verse_study.subtitle")}>
      <Link to="/etude" className="inline-flex items-center gap-1 text-sm text-muted-foreground"><ChevronLeft className="h-4 w-4" />{t("study.title")}</Link>
      <div className="card-premium grid grid-cols-[1fr_auto_auto] gap-2 p-3">
        <select aria-label={t("verse_study.book")} className={sel} value={b} onChange={(e) => set({ b: +e.target.value, c: 1, v: 1 })}>
          {books?.map((x) => <option key={x.num} value={x.num}>{locale === "fr" ? x.name_fr : x.name_en}</option>)}
        </select>
        <select aria-label={t("verse_study.chapter")} className={sel} value={c} onChange={(e) => set({ c: +e.target.value, v: 1 })}>
          {Array.from({ length: book?.chapters ?? 1 }, (_, i) => <option key={i} value={i + 1}>{i + 1}</option>)}
        </select>
        <select aria-label={t("verse_study.verse")} className={sel} value={v} onChange={(e) => set({ v: +e.target.value })}>
          {(chapter ?? []).map((x) => <option key={x.verse} value={x.verse}>{x.verse}</option>)}
        </select>
      </div>

      <section className="card-premium p-5">
        <p className="text-xs font-semibold uppercase tracking-widest text-gold">{label} · {trs?.find((x) => x.id === tr)?.name ?? tr}</p>
        <p className="scripture mt-2 text-lg leading-relaxed">{verse ? stripTags(verse.text) : t("common.loading")}</p>
        <Link to="/bible" search={{ t: tr, b, c, v }} className="mt-2 inline-block text-xs text-muted-foreground underline">{t("verse_study.open")}</Link>
      </section>

      <button onClick={askAi} className="flex w-full items-center justify-center gap-2 rounded-xl bg-primary px-4 py-3 text-sm font-semibold text-primary-foreground">
        <Sparkles className="h-4 w-4" /> {t("verse_study.ask")}
      </button>

      <section className="card-premium p-5">
        <h2 className="font-display text-lg font-semibold">{t("verse_study.parallels")}</h2>
        {xrefs && !xrefs.length ? <p className="mt-2 text-sm text-muted-foreground">{t("verse_study.none")}</p> : null}
        <ul className="mt-2 space-y-3">
          {(xrefs ?? []).slice(0, 8).map((r) => {
            const txt = xtexts?.get(`${r.to_book}.${r.to_chapter}.${r.to_verse}`);
            return (
              <li key={`${r.to_book}-${r.to_chapter}-${r.to_verse}`}>
                <button onClick={() => set({ b: r.to_book, c: r.to_chapter, v: r.to_verse })} className="text-left">
                  <span className="text-xs font-semibold text-gold">{refLabel(books, r.to_book, r.to_chapter, r.to_verse, locale)}{r.to_verse_end ? `-${r.to_verse_end}` : ""}</span>
                  {txt ? <span className="scripture block text-sm">{stripTags(txt)}</span> : null}
                </button>
              </li>
            );
          })}
        </ul>
        <p className="mt-3 text-[11px] text-muted-foreground">OpenBible.info — CC BY</p>
      </section>

      <section className="card-premium p-5">
        <h2 className="font-display text-lg font-semibold">{t("verse_study.commentaries")}</h2>
        <div className="mt-2 flex flex-wrap gap-1.5">
          {COMMS.map((id) => (
            <button key={id} onClick={() => setComm(id)} className={`rounded-full border px-3 py-1 text-xs ${comm === id ? "border-gold bg-accent" : "border-border"}`}>
              {t(`ai.sources.c.${id}`)}
            </button>
          ))}
        </div>
        <div className="mt-3 text-sm leading-relaxed">
          {cl ? t("common.loading") : commItems.length ? commItems.map((i) => <p key={i.verse}><span className="font-semibold">v. {i.verse} — </span>{i.text.slice(0, 1800)}</p>) : <p className="text-muted-foreground">{t("verse_study.none")}</p>}
        </div>
        {commentary?.source ? <p className="mt-3 text-[11px] text-muted-foreground">{commentary.source}{commentary.translated ? ` · ${t("study.commentary.translated")}` : ""}</p> : null}
      </section>
    </AppScreen>
  );
}
