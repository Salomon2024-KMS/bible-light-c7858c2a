import { useState } from "react";
import { createFileRoute } from "@tanstack/react-router";
import { useQueryClient } from "@tanstack/react-query";
import { AppScreen } from "@/components/layout/AppScreen";
import { meta } from "@/components/layout/SignInGate";
import { useI18n } from "@/i18n/I18nProvider";
import type { TranslationKey } from "@/i18n/locales";
import { supabase } from "@/integrations/supabase/client";
import { booksQuery, stripTags, type Book } from "@/lib/bible";
import mcreveil from "@/data/mcreveil-quiz.json";

export const Route = createFileRoute("/quiz")({
  staticData: { sitemap: true },
  head: () => meta("Quiz biblique", "Quiz sur les personnages, livres, événements, géographie, paroles de Jésus, histoire et grec/hébreu."),
  component: QuizPage,
});

const CATS = ["mcreveil", "people", "books", "events", "geo", "jesus", "history", "lang"] as const;
type Cat = (typeof CATS)[number];
type Q = { q: string; options: string[]; answer: number; answers?: number[]; hint?: string; explanation?: string };
const ok = (q: Q, k: number) => (q.answers ? q.answers.includes(k) : k === q.answer);

const shuffle = <T,>(a: T[]) => [...a].sort(() => Math.random() - 0.5);
const pick = <T,>(a: T[], n: number) => shuffle(a).slice(0, n);
const mask = (text: string, name: string) => text.replace(new RegExp(name.replace(/[.*+?^${}()|[\]\\]/g, "\\$&"), "gi"), "___");
const cut = (s: string, n = 220) => (s.length > n ? `${s.slice(0, n)}…` : s);
function mcq(q: string, right: string, wrong: string[], hint?: string): Q {
  const options = shuffle([right, ...pick(wrong.filter((w) => w !== right), 3)]);
  return { q, options, answer: options.indexOf(right), ...(hint ? { hint } : {}) };
}

async function build(cat: Cat, books: Book[], t: (k: TranslationKey) => string, fr: boolean): Promise<Q[]> {
  const bn = (b: Book) => (fr ? b.name_fr : b.name_en);
  if (cat === "mcreveil") {
    return pick(mcreveil as { q: string; options: string[]; answers: number[]; explanation: string }[], 10).map((m) => ({ q: m.q, options: m.options, answer: m.answers[0]!, answers: m.answers, explanation: m.explanation }));
  }
  const off = Math.floor(Math.random() * 300);
  if (cat === "people") {
    const { data } = await supabase.from("people").select("name,description").not("description", "is", null).order("verse_count", { ascending: false }).range(off, off + 39);
    const names = (data ?? []).map((p) => p.name);
    return pick(data ?? [], 10).map((p) => mcq(`${t("quiz.q.who")} « ${cut(mask(p.description!, p.name))} »`, p.name, names));
  }
  if (cat === "geo") {
    const { data } = await supabase.from("places").select("name,description").not("description", "is", null).order("verse_count", { ascending: false }).range(off % 150, (off % 150) + 39);
    const names = (data ?? []).map((p) => p.name);
    return pick(data ?? [], 10).map((p) => mcq(`${t("quiz.q.where")} « ${cut(mask(p.description!, p.name))} »`, p.name, names));
  }
  if (cat === "books") {
    return pick(books.filter((b) => b.num < 66), 10).map((b, i) => {
      if (i % 2) return mcq(`${t("quiz.q.after")} ${bn(b)} ?`, bn(books[b.num]!), books.map(bn));
      return mcq(`${t("quiz.q.chapters")} ${bn(b)} ?`, String(b.chapters), shuffle([b.chapters + 1, b.chapters + 3, Math.max(1, b.chapters - 2), b.chapters * 2, b.chapters + 7].map(String)));
    });
  }
  if (cat === "events" || cat === "history") {
    const { data } = await supabase.from("events").select("title,start_year,sort_key").not("start_year", "is", null).limit(450);
    const ev = data ?? [];
    return Array.from({ length: 10 }, () => {
      const four = pick(ev, 4);
      if (cat === "events") {
        const first = [...four].sort((a, b) => (a.sort_key ?? 0) - (b.sort_key ?? 0))[0]!;
        return { q: t("quiz.q.first"), options: four.map((e) => e.title), answer: four.indexOf(first) };
      }
      const e = four[0]!;
      const y = (n: number) => (n < 0 ? `${-n} av. J.-C.` : `${n} ap. J.-C.`);
      return mcq(`${t("quiz.q.year")} « ${e.title} » ?`, y(e.start_year!), four.slice(1).map((x) => y(x.start_year!)).concat(y(e.start_year! - 120)));
    });
  }
  if (cat === "jesus") {
    const { data } = await supabase.from("verses").select("book,text").eq("translation_id", "ls1910").gte("book", 40).lte("book", 43).ilike("text", "%Jésus%dit%").range(off, off + 59);
    const gospels = books.filter((b) => b.num >= 40 && b.num <= 43).map(bn);
    return pick(data ?? [], 10).map((v) => mcq(`${t("quiz.q.gospel")} « ${cut(stripTags(v.text))} »`, bn(books[v.book - 1]!), gospels));
  }
  const { data } = await supabase.from("strongs").select("lemma,translit,kjv_def").not("kjv_def", "is", null).gt("occurrences", 40).range(off, off + 39);
  const defs = (data ?? []).map((s) => cut(s.kjv_def!, 60));
  return pick(data ?? [], 10).map((s) => mcq(`${t("quiz.q.means")} ${s.lemma} (${s.translit}) ?`, cut(s.kjv_def!, 60), defs));
}

function QuizPage() {
  const { t, locale } = useI18n();
  const qc = useQueryClient();
  const [cat, setCat] = useState<Cat | null>(null);
  const [qs, setQs] = useState<Q[]>([]);
  const [i, setI] = useState(0);
  const [picks, setPicks] = useState<number[]>([]);
  const [reveal, setReveal] = useState<number | null>(null);
  const [score, setScore] = useState(0);
  const [loading, setLoading] = useState(false);

  const start = async (c: Cat) => {
    setLoading(true);
    setCat(c);
    const books = await qc.fetchQuery(booksQuery);
    setQs((await build(c, books, t, locale === "fr")).filter((q) => q.options.length >= 2));
    setI(0); setScore(0); setPicks([]); setReveal(null); setLoading(false);
  };
  const q = qs[i];
  const done = cat && !loading && i >= qs.length;
  if (done && cat) {
    const best = Math.max(score, Number(localStorage.getItem(`bible-light.quiz.${cat}`) ?? 0));
    localStorage.setItem(`bible-light.quiz.${cat}`, String(best));
  }

  return (
    <AppScreen title={t("quiz.title")} subtitle={t("quiz.subtitle")}>
      {!cat ? (
        <div className="grid grid-cols-2 gap-3">
          {CATS.map((c) => (
            <button key={c} type="button" onClick={() => start(c)} className="card-premium surface-dawn p-4 text-left font-display text-lg font-semibold hover:border-gold">
              {t(`quiz.cat.${c}` as TranslationKey)}
            </button>
          ))}
        </div>
      ) : loading ? (
        <p className="text-sm text-muted-foreground">{t("common.loading")}</p>
      ) : done ? (
        <div className="card-premium space-y-3 p-5 text-center">
          <p className="font-display text-4xl text-gold">{score} / {qs.length}</p>
          <div className="text-left">
            {qs.map((qq, n) => {
              const good = ok(qq, picks[n] ?? -1);
              const right = (qq.answers ?? [qq.answer]).map((a) => qq.options[a]).join(" / ");
              return (
                <button key={n} type="button" onClick={() => setReveal(reveal === n ? null : n)} className={`mb-2 block w-full rounded-xl border p-3 text-left text-sm ${good ? "border-primary/60" : "border-destructive/60"}`}>
                  <span className={`text-xs font-semibold ${good ? "text-primary" : "text-destructive"}`}>{good ? t("acad.correct") : t("acad.wrong")}</span>
                  <p className="mt-1">{qq.q}</p>
                  {reveal === n && (
                    <div className="mt-2 text-xs">
                      <p className="font-semibold text-gold">{t("acad.answer")} : {right}</p>
                      {qq.explanation ? <p className="mt-1 whitespace-pre-line text-muted-foreground">{qq.explanation}</p> : null}
                    </div>
                  )}
                </button>
              );
            })}
          </div>
          <div className="flex justify-center gap-2">
            <button type="button" onClick={() => start(cat)} className="rounded-full bg-primary px-4 py-2 text-sm text-primary-foreground">{t("quiz.again")}</button>
            <button type="button" onClick={() => setCat(null)} className="rounded-full border border-border px-4 py-2 text-sm">{t("quiz.other")}</button>
          </div>
        </div>
      ) : q ? (
        <div key={i} className="space-y-4">
          <p className="text-xs text-muted-foreground">{t(`quiz.cat.${cat}` as TranslationKey)} · {i + 1}/{qs.length}</p>
          <p className="text-base font-semibold leading-relaxed">{q.q}</p>
          <div className="space-y-2">
            {q.options.map((o, k) => (
              <button
                key={k}
                type="button"
                onClick={() => { if (ok(q, k)) setScore((s) => s + 1); setPicks((a) => [...a, k]); setI(i + 1); }}
                className="block w-full rounded-lg border border-border px-4 py-3 text-left text-sm hover:border-gold"
              >
                {o}
              </button>
            ))}
          </div>
        </div>
      ) : null}
      <p className="text-[11px] text-muted-foreground">{cat === "mcreveil" ? t("quiz.mcreveil.source") : t("quiz.sources")}</p>
    </AppScreen>
  );
}
