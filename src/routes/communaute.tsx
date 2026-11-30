import { createFileRoute } from "@tanstack/react-router";
import { useQuery } from "@tanstack/react-query";
import { useState } from "react";
import { BookOpen, BookMarked, Highlighter, MessageSquareText, BookA, Music, Trophy, Crown, ScrollText } from "lucide-react";
import { AppScreen } from "@/components/layout/AppScreen";
import { Button } from "@/components/ui/button";
import { useI18n } from "@/i18n/I18nProvider";
import type { TranslationKey } from "@/i18n/locales";
import { activityPercentage } from "@/lib/activity-policy";
import { COMMUNITY_PERIODS, getCommunityStats, type CommunitySummary, type Period } from "@/lib/community-stats.functions";
import { meditationTracks } from "@/lib/meditation-audio";

const TITLE = "Utilisateurs les plus actifs — Bible Light";
const DESC = "Classement Top 100 des utilisateurs les plus actifs avec note en pourcentage par jour, semaine, mois, trimestre, semestre et année.";

export const Route = createFileRoute("/communaute")({
  staticData: { sitemap: true },
  head: () => ({
    meta: [
      { title: TITLE },
      { name: "description", content: DESC },
      { property: "og:title", content: TITLE },
      { property: "og:description", content: DESC },
      { property: "og:type", content: "website" },
      { name: "twitter:card", content: "summary" },
    ],
  }),
  component: CommunityPage,
});

const MEDAL = ["text-gold", "text-foreground", "text-muted-foreground"];

type BoardKey =
  | "top"
  | "readers"
  | "ot"
  | "nt"
  | "meditation"
  | "highlights"
  | "commentaries"
  | "dictionary"
  | "quiz";

const PERIOD_KEYS: Record<Period, TranslationKey> = {
  day: "world.p.day",
  week: "world.p.week",
  month: "world.p.month",
  quarter: "world.p.quarter",
  semester: "world.p.semester",
  year: "world.p.year",
};

type BoardRow = { name: string; percent: number; primary: string; sub?: string };

function rankRows<T>(items: T[], value: (x: T) => number, format: (x: T, percent: number) => BoardRow): BoardRow[] {
  const leader = items[0] ? value(items[0]) : 0;
  return items.map((x) => format(x, activityPercentage(value(x), leader)));
}

function CommunityPage() {
  const { t } = useI18n();
  const [period, setPeriod] = useState<Period>("day");
  const [board, setBoard] = useState<BoardKey>("top");
  const { data, isLoading, isError, refetch } = useQuery({
    queryKey: ["community-stats", period],
    queryFn: () => getCommunityStats({ data: { period } }),
    staleTime: 60_000,
  });
  const trackName = (id: string) => {
    const tr = meditationTracks.find((x) => x.id === id);
    return tr?.title ?? (tr?.titleKey ? t(tr.titleKey as Parameters<typeof t>[0]) : id);
  };
  const fmt = (min: number) => (min >= 60 ? `${Math.floor(min / 60)} ${t("world.hour")} ${min % 60}` : `${min} ${t("world.minute")}`);

  const boards: { key: BoardKey; label: string; icon: typeof Crown }[] = [
    { key: "top", label: t("world.general"), icon: Crown },
    { key: "readers", label: t("world.readers"), icon: BookOpen },
    { key: "ot", label: t("world.ot"), icon: ScrollText },
    { key: "nt", label: t("world.nt"), icon: BookMarked },
    { key: "meditation", label: t("world.meditation"), icon: Music },
    { key: "highlights", label: t("world.highlights"), icon: Highlighter },
    { key: "commentaries", label: t("world.commentaries"), icon: MessageSquareText },
    { key: "dictionary", label: t("world.dictionary"), icon: BookA },
    { key: "quiz", label: "Quiz", icon: Trophy },
  ];

  const rowsForBoard = (d: CommunitySummary): BoardRow[] => {
    switch (board) {
      case "top":
        return rankRows(d.top, (x) => x.points, (x, percent) => ({
          name: x.name,
          percent,
          primary: `${x.points} ${t("world.points")}`,
        }));
      case "readers":
        return rankRows(d.topReaders, (x) => x.chapters, (x, percent) => ({
          name: x.name,
          percent,
          primary: `${x.chapters} ${t("world.chapterUnit")}`,
          sub: `~${x.verses} ${t("world.verseUnit")} · ${x.books} ${t("world.bookUnit")} · ${fmt(x.minutes)}`,
        }));
      case "ot":
        return rankRows(d.topOldTestament, (x) => x.chapters, (x, percent) => ({
          name: x.name,
          percent,
          primary: `${x.chapters} ${t("world.chapterUnit")}`,
        }));
      case "nt":
        return rankRows(d.topNewTestament, (x) => x.chapters, (x, percent) => ({
          name: x.name,
          percent,
          primary: `${x.chapters} ${t("world.chapterUnit")}`,
        }));
      case "meditation":
        return rankRows(d.topMeditation, (x) => x.minutes, (x, percent) => ({
          name: x.name,
          percent,
          primary: fmt(x.minutes),
        }));
      case "highlights":
        return rankRows(d.topHighlighters, (x) => x.count, (x, percent) => ({
          name: x.name,
          percent,
          primary: `${x.count}`,
        }));
      case "commentaries":
        return rankRows(d.topCommentaries, (x) => x.count, (x, percent) => ({
          name: x.name,
          percent,
          primary: `${x.count} ${t("world.readings")}`,
        }));
      case "dictionary":
        return rankRows(d.topDictionary, (x) => x.count, (x, percent) => ({
          name: x.name,
          percent,
          primary: `${x.count} ${t("world.searches")}`,
        }));
      case "quiz":
        return rankRows(d.quiz, (x) => x.score, (x, percent) => ({
          name: x.name,
          percent,
          primary: `${x.score} ${t("world.points")}`,
          sub: `${x.levels} ${t("world.levels")}`,
        }));
    }
  };

  const activeBoard = boards.find((b) => b.key === board) ?? boards[0]!;

  return (
    <AppScreen title={t("world.title")} subtitle={t("world.subtitle")}>
      <div className="grid grid-cols-3 gap-1 rounded-xl border border-border p-1 sm:grid-cols-6">
        {COMMUNITY_PERIODS.map((p) => (
          <button key={p} type="button" onClick={() => setPeriod(p)}
            className={`rounded-lg py-2 text-xs font-semibold transition ${period === p ? "bg-gold text-gold-foreground" : "text-muted-foreground"}`}>
            {t(PERIOD_KEYS[p])}
          </button>
        ))}
      </div>

      {isLoading ? <p className="text-sm text-muted-foreground">{t("world.loading")}</p> : isError || !data ? (
        <div className="card-premium flex flex-wrap items-center justify-between gap-3 p-4">
          <p className="text-sm text-muted-foreground">{t("world.error")}</p>
          <Button variant="outline" size="sm" onClick={() => void refetch()}>{t("world.retry")}</Button>
        </div>
      ) : (
        <>
          <Section icon={BookOpen} title={t("world.reading")}>
            <Grid items={[
              [t("world.chapters"), data.reading.chapters],
              [t("world.verses"), data.reading.verses],
              [t("world.books"), data.reading.books],
              [t("world.ot"), `${data.reading.otChapters} ${t("world.chapterUnit")}`],
              [t("world.nt"), `${data.reading.ntChapters} ${t("world.chapterUnit")}`],
              [t("world.time"), fmt(data.reading.minutes)],
            ]} />
          </Section>

          <Section icon={Music} title={t("world.activity")}>
            <Grid items={[
              [t("world.meditation"), fmt(data.meditation.minutes)],
              [t("world.highlights"), data.highlightsTotal],
              [t("world.commentaries"), data.commentariesTotal],
              [t("world.dictionary"), data.dictionaryTotal],
              [t("world.readers"), data.reading.readers],
              [t("world.listeners"), data.meditation.listeners],
            ]} />
            {data.meditation.topTracks.length ? (
              <ol className="mt-3 space-y-1 border-t border-border/60 pt-3 text-sm">
                {data.meditation.topTracks.map((x, i) => (
                  <li key={x.id} className="flex justify-between"><span>{i + 1}. {trackName(x.id)}</span><span className="text-muted-foreground">{fmt(x.minutes)}</span></li>
                ))}
              </ol>
            ) : null}
          </Section>

          <section className="card-premium space-y-4 p-4">
            <div className="flex items-center justify-between gap-2">
              <p className="flex items-center gap-2 text-xs font-semibold uppercase tracking-widest text-muted-foreground">
                <activeBoard.icon className="h-4 w-4 text-gold" strokeWidth={1.8} />
                {t("world.ranking")} — {activeBoard.label}
              </p>
              <span className="shrink-0 text-[11px] text-muted-foreground">{t(PERIOD_KEYS[period])}</span>
            </div>

            <div className="-mx-1 flex gap-1.5 overflow-x-auto px-1 pb-1">
              {boards.map((b) => (
                <button
                  key={b.key}
                  type="button"
                  onClick={() => setBoard(b.key)}
                  className={`inline-flex shrink-0 items-center gap-1.5 rounded-full border px-3 py-1.5 text-xs font-medium transition ${
                    board === b.key ? "border-gold bg-gold text-gold-foreground" : "border-border text-muted-foreground hover:border-gold/50"
                  }`}
                >
                  <b.icon className="h-3.5 w-3.5" />
                  {b.label}
                </button>
              ))}
            </div>

            <Board rows={rowsForBoard(data)} empty={t("world.empty")} scoreLabel={t("world.score")} />
          </section>

          <p className="text-xs leading-relaxed text-muted-foreground">{t("world.privacy")}</p>
        </>
      )}
    </AppScreen>
  );
}

function Section({ icon: Icon, title, children }: { icon: typeof BookOpen; title: string; children: React.ReactNode }) {
  return (
    <section className="card-premium p-4">
      <p className="mb-3 flex items-center gap-2 text-xs font-semibold uppercase tracking-widest text-muted-foreground">
        <Icon className="h-4 w-4 text-gold" strokeWidth={1.8} />{title}
      </p>
      {children}
    </section>
  );
}

function Grid({ items }: { items: [string, string | number][] }) {
  return (
    <div className="grid grid-cols-3 gap-2">
      {items.map(([k, v]) => (
        <div key={k}><p className="font-display text-xl font-semibold text-gold">{v}</p><p className="text-[11px] text-muted-foreground">{k}</p></div>
      ))}
    </div>
  );
}

function Board({ rows, empty, scoreLabel }: { rows: BoardRow[]; empty: string; scoreLabel: string }) {
  if (!rows.length) return <p className="text-sm text-muted-foreground">{empty}</p>;
  return (
    <ol className="space-y-2">
      {rows.map((r, i) => (
        <li key={`${r.name}-${i}`} className={`space-y-1.5 rounded-lg px-2.5 py-2 text-sm ${i < 3 ? "bg-accent/50" : ""}`}>
          <div className="flex items-center justify-between gap-2">
            <span className="flex min-w-0 items-center gap-3">
              <span className={`w-7 shrink-0 font-display font-semibold ${MEDAL[i] ?? "text-muted-foreground"}`}>
                {i + 1}
              </span>
              <span className="truncate font-medium">{r.name}</span>
            </span>
            <span className="shrink-0 text-right">
              <span className="font-display font-semibold text-gold">{r.percent} %</span>
              <span className="ml-2 text-xs text-muted-foreground">{r.primary}</span>
              {r.sub ? <span className="block text-[11px] text-muted-foreground">{r.sub}</span> : null}
            </span>
          </div>
          <div className="h-1.5 w-full overflow-hidden rounded-full bg-muted" role="progressbar" aria-label={scoreLabel} aria-valuenow={r.percent} aria-valuemin={0} aria-valuemax={100}>
            <div className="h-full rounded-full bg-gold transition-all" style={{ width: `${r.percent}%` }} />
          </div>
        </li>
      ))}
    </ol>
  );
}
