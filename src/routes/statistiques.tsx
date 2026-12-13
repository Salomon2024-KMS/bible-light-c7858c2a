import { useState } from "react";
import { createFileRoute, Link } from "@tanstack/react-router";
import { useQuery } from "@tanstack/react-query";
import { ChevronRight } from "lucide-react";
import { AppScreen } from "@/components/layout/AppScreen";
import { SignInGate, meta } from "@/components/layout/SignInGate";
import { Dialog, DialogContent, DialogHeader, DialogTitle, DialogDescription } from "@/components/ui/dialog";
import { useI18n } from "@/i18n/I18nProvider";
import { supabase } from "@/integrations/supabase/client";
import { useAuth } from "@/hooks/useAuth";
import { listPlans } from "@/lib/reading-plans";
import { streak } from "@/lib/personal";
import { booksQuery, refLabel } from "@/lib/bible";
import { readAllActivity, summarizeReadings } from "@/lib/personal-stats";

export const Route = createFileRoute("/statistiques")({
  staticData: { sitemap: false },
  head: () => meta("Statistiques — Bible Light", "Votre activité biblique : historique quotidien, chapitres lus, temps de lecture, études, mémorisation et progression des plans."),
  component: StatsPage,
});

type Detail = "streak" | "chapters" | "time" | "studied" | "memorized" | "plans";
const interactive = "rounded-xl border border-border p-3 text-left transition-colors hover:border-gold focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-gold";

function StatsPage() {
  const { t, locale } = useI18n();
  const { user } = useAuth();
  const [detail, setDetail] = useState<Detail | null>(null);
  const [day, setDay] = useState<string | null>(null);
  const { data: books } = useQuery(booksQuery);
  const { data, isLoading, isError, refetch } = useQuery({
    queryKey: ["stats", "details-v1", user?.id],
    enabled: !!user,
    queryFn: async () => {
      if (!user) throw new Error("Unauthorized");
      const [rows, memory, notes, highlights, bookmarks, plans] = await Promise.all([
        readAllActivity((from, to) => supabase.from("reading_log").select("id,day,book,chapter,seconds").eq("user_id", user.id).order("id").range(from, to)),
        readAllActivity((from, to) => supabase.from("memory_verses").select("id,book,chapter,verse,stage,text,created_at").eq("user_id", user.id).order("created_at", { ascending: false }).order("id").range(from, to)),
        readAllActivity((from, to) => supabase.from("notes").select("id,book,chapter,verse,content,created_at").eq("user_id", user.id).order("created_at", { ascending: false }).order("id").range(from, to)),
        readAllActivity((from, to) => supabase.from("highlights").select("id,book,chapter,verse,created_at").eq("user_id", user.id).order("created_at", { ascending: false }).order("id").range(from, to)),
        readAllActivity((from, to) => supabase.from("bookmarks").select("id,book,chapter,verse,created_at").eq("user_id", user.id).order("created_at", { ascending: false }).order("id").range(from, to)),
        listPlans(),
      ]);
      return { ...summarizeReadings(rows), streak: streak(rows.map((r) => r.day)), memory, notes, highlights, bookmarks, plans };
    },
  });
  const duration = (seconds: number) => {
    const rounded = Math.round(seconds);
    if (rounded < 60) return `${rounded} s`;
    const minutes = Math.floor(rounded / 60);
    return minutes >= 60 ? `${Math.floor(minutes / 60)} h ${minutes % 60} min` : `${minutes} min ${rounded % 60} s`;
  };
  const dateLabel = (date: string) => new Date(`${date}T00:00:00Z`).toLocaleDateString(locale, { weekday: "long", day: "numeric", month: "long", timeZone: "UTC" });
  const cards: { id: Detail; value: string | number }[] = data ? [
    { id: "streak", value: `${data.streak} ${t("stats.days")}` },
    { id: "chapters", value: data.chapters },
    { id: "time", value: duration(data.seconds) },
    { id: "studied", value: data.notes.length + data.highlights.length + data.bookmarks.length },
    { id: "memorized", value: `${data.memory.filter((m) => m.stage >= 3).length} / ${data.memory.length}` },
    { id: "plans", value: data.plans.length },
  ] : [];
  const max = Math.max(1, ...(data?.week.map((w) => w.seconds) ?? []));
  const readings = data?.readings.filter((r) => day === null || r.day === day) ?? [];
  const passageList = (items: typeof readings) => items.length ? items.map((r) => (
    <Link key={`${r.day}:${r.book}:${r.chapter}`} to="/bible" search={{ b: r.book, c: r.chapter }} className={`${interactive} block`}>
      <p className="font-semibold text-gold">{refLabel(books, r.book, r.chapter, undefined, locale)}</p>
      <p className="text-xs text-muted-foreground">{dateLabel(r.day)} · {duration(r.seconds)}</p>
    </Link>
  )) : <p className="text-sm text-muted-foreground">{t(day ? "stats.noReading" : "stats.empty")}</p>;
  return (
    <AppScreen title={t("stats.title")} subtitle={t("stats.subtitle")}>
      <SignInGate>
        {isLoading ? <p role="status">{t("common.loading")}</p> : null}
        {isError ? <div role="alert"><p>{t("common.error")}</p><button type="button" onClick={() => void refetch()} className={interactive}>{t("common.retry")}</button></div> : null}
        {data ? <>
          <p className="text-xs text-muted-foreground">{t("stats.hint")}</p>
          <div className="grid grid-cols-2 gap-3">
            {cards.map(({ id, value }) => (
              <button type="button" key={id} aria-label={`${t(`stats.${id}`)} — ${t("stats.details")}`} onClick={() => { setDay(null); setDetail(id); }} className={`card-premium min-w-0 p-4 ${interactive}`}>
                <span className="flex items-center justify-between gap-2 text-xs text-muted-foreground"><span>{t(`stats.${id}`)}</span><ChevronRight className="h-4 w-4 shrink-0" aria-hidden="true" /></span>
                <span className="mt-1 block font-display text-2xl font-semibold text-gold">{value}</span>
              </button>
            ))}
          </div>
          <section className="card-premium p-4">
            <h2 className="mb-3 text-xs font-semibold uppercase tracking-widest text-muted-foreground">{t("stats.week")}</h2>
            <div className="flex h-32 items-end gap-2">
              {data.week.map((w) => (
                <button type="button" key={w.day} aria-label={`${dateLabel(w.day)} — ${duration(w.seconds)}`} onClick={() => { setDay(w.day); setDetail("time"); }} className="flex h-full min-w-0 flex-1 flex-col justify-end gap-1 rounded-md text-center hover:bg-accent focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-gold">
                  <span className="text-[10px] text-muted-foreground">{Math.round(w.seconds / 60)}</span>
                  <span className={`block w-full rounded-t ${w.seconds ? "bg-gold" : "bg-secondary"}`} style={{ height: `${(w.seconds / max) * 80}px`, minHeight: 4 }} />
                  <span className="text-[10px] text-muted-foreground">{new Date(`${w.day}T00:00:00Z`).toLocaleDateString(locale, { weekday: "short", timeZone: "UTC" })}</span>
                </button>
              ))}
            </div>
          </section>
          {data.plans.map((p) => <Link key={p.id} to="/etude/plans/$id" params={{ id: p.id }} className={`card-premium block space-y-2 p-4 ${interactive}`}>
            <p className="text-sm font-semibold">{p.title}</p>
            <div className="h-1.5 overflow-hidden rounded-full bg-secondary"><div className="h-full bg-gold" style={{ width: `${p.days.length ? p.days.filter((d) => p.completed.includes(d.day)).length / p.days.length * 100 : 0}%` }} /></div>
            <p className="text-xs text-muted-foreground">{p.days.filter((d) => p.completed.includes(d.day)).length}/{p.days.length} · {t("stats.continue")}</p>
          </Link>)}
          <Dialog open={detail !== null} onOpenChange={(open) => { if (!open) { setDetail(null); setDay(null); } }}>
            <DialogContent className="max-h-[85dvh] overflow-y-auto">
              <DialogHeader>
                <DialogTitle>{day ? dateLabel(day) : detail ? t(`stats.${detail}`) : t("stats.title")}</DialogTitle>
                <DialogDescription>{day ? duration(readings.reduce((sum, r) => sum + r.seconds, 0)) : t("stats.hint")}</DialogDescription>
              </DialogHeader>
              <div className="space-y-3">
                {detail === "chapters" || detail === "time" ? <>
                  {!day ? <div className="rounded-xl bg-secondary p-3 text-sm"><p>{t("stats.time")}: {duration(data.seconds)}</p><p>{t("stats.average")}: {duration(data.averageSeconds)}</p><p>{t("stats.activeDays")}: {data.activeDays}</p></div> : null}
                  {passageList(readings)}
                </> : null}
                {detail === "streak" ? <>
                  <p>{t("stats.streak")}: {data.streak} {t("stats.days")}</p><p>{t("stats.record")}: {data.record} {t("stats.days")}</p>
                  <h3 className="text-sm font-semibold">{t("stats.calendar")}</h3>
                  {[...new Set(data.readings.map((r) => r.day))].map((d) => <button type="button" key={d} className={`${interactive} block w-full`} onClick={() => { setDay(d); setDetail("time"); }}>{dateLabel(d)} · {duration(data.readings.filter((r) => r.day === d).reduce((sum, r) => sum + r.seconds, 0))}</button>)}
                  {!data.activeDays ? <p>{t("stats.empty")}</p> : null}
                </> : null}
                {detail === "studied" ? <>
                  <p className="text-xs text-muted-foreground">{t("stats.studyHelp")}</p>
                  {(["notes", "highlights", "bookmarks"] as const).map((kind) => <section key={kind} className="space-y-2">
                    <h3 className="text-sm font-semibold">{t(`stats.${kind}`)} · {data[kind].length}</h3>
                    {data[kind].map((r) => <Link key={r.id} to="/bible" search={{ b: r.book, c: r.chapter, v: r.verse }} className={`${interactive} block`}>
                      <p className="text-sm font-semibold text-gold">{refLabel(books, r.book, r.chapter, r.verse, locale)}</p>
                      <p className="text-xs text-muted-foreground">{dateLabel(r.created_at.slice(0, 10))}</p>
                      {"content" in r ? <p className="mt-1 whitespace-pre-wrap text-sm">{r.content}</p> : null}
                    </Link>)}
                    {!data[kind].length ? <p className="text-sm text-muted-foreground">{t("stats.empty")}</p> : null}
                  </section>)}
                </> : null}
                {detail === "memorized" ? <>
                  <Link to="/memoriser" className={`${interactive} block text-gold`}>{t("stats.review")}</Link>
                  {data.memory.map((r) => <Link key={r.id} to="/bible" search={{ b: r.book, c: r.chapter, v: r.verse }} className={`${interactive} block`}>
                    <p className="text-sm font-semibold text-gold">{refLabel(books, r.book, r.chapter, r.verse, locale)}</p>
                    <p className="text-xs text-muted-foreground">{t(r.stage >= 3 ? "stats.acquired" : r.stage > 0 ? "stats.learning" : "stats.beginner")}</p><p className="mt-1 text-sm">{r.text}</p>
                  </Link>)}
                  {!data.memory.length ? <p>{t("stats.empty")}</p> : null}
                </> : null}
                {detail === "plans" ? <>
                  {data.plans.map((p) => <Link key={p.id} to="/etude/plans/$id" params={{ id: p.id }} className={`${interactive} block`}><p className="font-semibold text-gold">{p.title}</p><p className="text-sm">{p.days.filter((d) => p.completed.includes(d.day)).length}/{p.days.length} · {t("stats.continue")}</p></Link>)}
                  {!data.plans.length ? <p>{t("stats.empty")}</p> : null}
                  <Link to="/etude/plan" className={`${interactive} block text-gold`}>{t("stats.plans")}</Link>
                </> : null}
              </div>
            </DialogContent>
          </Dialog>
        </> : null}
      </SignInGate>
    </AppScreen>
  );
}
