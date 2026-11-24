import { useState } from "react";
import { createFileRoute, Link, useNavigate } from "@tanstack/react-router";
import { useQuery } from "@tanstack/react-query";
import { useServerFn } from "@tanstack/react-start";
import { z } from "zod";
import { ChevronLeft, ChevronRight } from "lucide-react";
import { AppScreen } from "@/components/layout/AppScreen";
import { PageLoader } from "@/components/layout/PageLoader";
import { useI18n } from "@/i18n/I18nProvider";
import { booksQuery, DEFAULT_TR } from "@/lib/bible";
import { getCommentary } from "@/lib/commentary.functions";
import { loadCommentary } from "@/lib/commentary-local";

export const Route = createFileRoute("/commentaires")({
  staticData: { sitemap: true },
  validateSearch: z.object({ b: z.number().int().min(1).max(66).catch(43), c: z.number().int().min(1).catch(1) }),
  head: () => ({
    meta: [
      { title: "Commentaires bibliques — Bible Light" },
      { name: "description", content: "Commentaires bibliques verset par verset : Matthew Henry, Jamieson-Fausset-Brown et Adam Clarke, traduits dans votre langue." },
      { property: "og:title", content: "Commentaires bibliques — Bible Light" },
      { property: "og:description", content: "Commentaires classiques du domaine public, chapitre par chapitre." },
      { property: "og:type", content: "website" },
      { property: "og:url", content: "https://bible-light.lovable.app/commentaires" },
      { name: "twitter:card", content: "summary" },
    ],
    links: [{ rel: "canonical", href: "https://bible-light.lovable.app/commentaires" }],
  }),
  component: CommentaryPage,
});

const SOURCES = [
  ["matthew-henry", "Matthew Henry"],
  ["jamieson-fausset-brown", "Jamieson-Fausset-Brown"],
  ["adam-clarke", "Adam Clarke"],
] as const;

function CommentaryPage() {
  const { b, c } = Route.useSearch();
  const { t, locale } = useI18n();
  const navigate = useNavigate();
  const [id, setId] = useState<(typeof SOURCES)[number][0]>("matthew-henry");
  const books = useQuery(booksQuery).data;
  const book = books?.find((x) => x.num === b);
  const go = (nb: number, nc: number) => navigate({ to: "/commentaires", search: { b: nb, c: nc } });
  const fetchIt = useServerFn(getCommentary);
  const { data, isLoading } = useQuery({
    queryKey: ["commentary", id, b, c, locale],
    queryFn: () => loadCommentary(() => fetchIt({ data: { id, book: b, chapter: c, locale } }), { id, book: b, chapter: c, locale }),
    staleTime: Infinity,
  });

  return (
    <AppScreen title={t("comm.title")} subtitle={t("comm.subtitle")}>
      <div className="flex items-center gap-2">
        <select value={b} onChange={(e) => go(Number(e.target.value), 1)} className="min-w-0 flex-1 rounded-xl border border-border bg-card px-3 py-2">
          {books?.map((x) => (
            <option key={x.num} value={x.num}>{locale === "fr" ? x.name_fr : x.name_en}</option>
          ))}
        </select>
        <button disabled={c <= 1} onClick={() => go(b, c - 1)} className="rounded-full border border-border p-2 disabled:opacity-40" aria-label={t("reader.prev")}><ChevronLeft className="h-4 w-4" /></button>
        <select value={c} onChange={(e) => go(b, Number(e.target.value))} className="rounded-xl border border-border bg-card px-2 py-2" aria-label={t("reader.chapter")}>
          {Array.from({ length: book?.chapters ?? 1 }, (_, i) => <option key={i} value={i + 1}>{i + 1}</option>)}
        </select>
        <button disabled={!!book && c >= book.chapters} onClick={() => go(b, c + 1)} className="rounded-full border border-border p-2 disabled:opacity-40" aria-label={t("reader.next")}><ChevronRight className="h-4 w-4" /></button>
      </div>

      <div className="flex flex-wrap gap-2">
        {SOURCES.map(([k, n]) => (
          <button key={k} onClick={() => setId(k)} className={`rounded-full px-3 py-1.5 text-sm ${id === k ? "bg-primary text-primary-foreground" : "border border-border bg-card"}`}>{n}</button>
        ))}
      </div>
      <p className="text-xs text-muted-foreground">{t("study.commentary.notice")}</p>

      <div className="card-premium p-4">
        {isLoading ? <PageLoader /> : data && data.items.length ? (
          <div className="space-y-3">
            {data.items.map((it) => (
              <p key={it.verse} className="text-sm leading-relaxed"><span className="mr-1 font-semibold text-gold">v.{it.verse}</span>{it.text}</p>
            ))}
            <p className="text-xs text-muted-foreground">{t("study.source")} : {data.source} (bible.helloao.org){data.translated ? ` · ${t("study.commentary.translated")}` : ""}</p>
          </div>
        ) : (
          <p className="text-sm text-muted-foreground">{t("study.no_data")}</p>
        )}
      </div>

      <section className="card-premium space-y-2 p-4">
        <h2 className="font-display text-lg font-semibold">{t("comm.about.title")}</h2>
        <p className="text-sm text-muted-foreground">{t("comm.about.intro")}</p>
        <ul className="space-y-1 text-sm text-muted-foreground">
          <li>{t("comm.mh")}</li>
          <li>{t("comm.jfb")}</li>
          <li>{t("comm.ac")}</li>
        </ul>
      </section>

      <div className="flex flex-wrap gap-4 text-sm">
        <Link to="/bible" search={{ t: DEFAULT_TR, b, c }} className="text-gold">{t("study.open_reader")}</Link>
        <Link to="/passage" search={{ b, c }} className="text-gold">{t("study.passage")}</Link>
      </div>
    </AppScreen>
  );
}
