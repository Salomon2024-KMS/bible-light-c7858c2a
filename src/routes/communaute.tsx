import { createFileRoute } from "@tanstack/react-router";
import { useQuery } from "@tanstack/react-query";
import { useState } from "react";
import { BookOpen, BookMarked, Highlighter, MessageSquareText, BookA, Music, Trophy, Crown, ScrollText } from "lucide-react";
import { AppScreen } from "@/components/layout/AppScreen";
import { useI18n } from "@/i18n/I18nProvider";
import { COMMUNITY_PERIODS, getCommunityStats, type CommunitySummary, type Period } from "@/lib/community-stats.functions";
import { meditationTracks } from "@/lib/meditation-audio";

const TITLE = "Statistiques mondiales — Bible Light";
const DESC = "Classement Top 30 des lecteurs, auditeurs de méditation, souligneurs, commentaires et dictionnaire par jour, semaine, mois, trimestre, semestre et année.";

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

const PERIOD_LABELS: Record<Period, string> = {
  day: "Jour",
  week: "Semaine",
  month: "Mois",
  quarter: "Trimestre",
  semester: "Semestre",
  year: "Année",
};

function CommunityPage() {
  const { t } = useI18n();
  const [period, setPeriod] = useState<Period>("week");
  const [board, setBoard] = useState<BoardKey>("top");
  const { data, isLoading } = useQuery({
    queryKey: ["community-stats", period],
    queryFn: () => getCommunityStats({ data: { period } }),
    staleTime: 60_000,
  });
  const trackName = (id: string) => {
    const tr = meditationTracks.find((x) => x.id === id);
    return tr?.title ?? (tr?.titleKey ? t(tr.titleKey as Parameters<typeof t>[0]) : id);
  };
  const fmt = (min: number) => (min >= 60 ? `${Math.floor(min / 60)} h ${min % 60}` : `${min} min`);

  const boards: { key: BoardKey; label: string; icon: typeof Crown }[] = [
    { key: "top", label: "Top 30 Général", icon: Crown },
    { key: "readers", label: "Lecteurs", icon: BookOpen },
    { key: "ot", label: "Ancien Test.", icon: ScrollText },
    { key: "nt", label: "Nouveau Test.", icon: BookMarked },
    { key: "meditation", label: "Méditation", icon: Music },
    { key: "highlights", label: "Souligneurs", icon: Highlighter },
    { key: "commentaries", label: "Commentaires", icon: MessageSquareText },
    { key: "dictionary", label: "Dictionnaire", icon: BookA },
    { key: "quiz", label: "Quiz", icon: Trophy },
  ];

  const rowsForBoard = (d: CommunitySummary): { name: string; primary: string; sub?: string }[] => {
    switch (board) {
      case "top":
        return d.top.map((x) => ({ name: x.name, primary: `${x.points} pts` }));
      case "readers":
        return d.topReaders.map((x) => ({
          name: x.name,
          primary: `${x.chapters} ch.`,
          sub: `~${x.verses} v. · ${x.books} livres · ${fmt(x.minutes)}`,
        }));
      case "ot":
        return d.topOldTestament.map((x) => ({ name: x.name, primary: `${x.chapters} ch. AT` }));
      case "nt":
        return d.topNewTestament.map((x) => ({ name: x.name, primary: `${x.chapters} ch. NT` }));
      case "meditation":
        return d.topMeditation.map((x) => ({ name: x.name, primary: fmt(x.minutes) }));
      case "highlights":
        return d.topHighlighters.map((x) => ({ name: x.name, primary: `${x.count} versets` }));
      case "commentaries":
        return d.topCommentaries.map((x) => ({ name: x.name, primary: `${x.count} lectures` }));
      case "dictionary":
        return d.topDictionary.map((x) => ({ name: x.name, primary: `${x.count} recherches` }));
      case "quiz":
        return d.quiz.map((x) => ({ name: x.name, primary: `${x.score} pts`, sub: `${x.levels} ${t("world.levels")}` }));
    }
  };

  const activeBoard = boards.find((b) => b.key === board) ?? boards[0]!;

  return (
    <AppScreen title={t("world.title")} subtitle={t("world.subtitle")}>
      <div className="grid grid-cols-3 gap-1 rounded-xl border border-border p-1 sm:grid-cols-6">
        {COMMUNITY_PERIODS.map((p) => (
          <button key={p} type="button" onClick={() => setPeriod(p)}
            className={`rounded-lg py-2 text-xs font-semibold transition ${period === p ? "bg-gold text-gold-foreground" : "text-muted-foreground"}`}>
            {PERIOD_LABELS[p]}
          </button>
        ))}
      </div>

      {isLoading || !data ? <p className="text-sm text-muted-foreground">{t("world.loading")}</p> : (
        <>
          <Section icon={BookOpen} title={t("world.reading")}>
            <Grid items={[
              [t("world.chapters"), data.reading.chapters],
              ["Versets lus", data.reading.verses],
              ["Livres ouverts", data.reading.books],
              ["Ancien Test.", `${data.reading.otChapters} ch.`],
              ["Nouveau Test.", `${data.reading.ntChapters} ch.`],
              [t("world.time"), fmt(data.reading.minutes)],
            ]} />
          </Section>

          <Section icon={Music} title="Activités & Méditation">
            <Grid items={[
              ["Méditation", fmt(data.meditation.minutes)],
              ["Soulignements", data.highlightsTotal],
              ["Commentaires", data.commentariesTotal],
              ["Dictionnaire", data.dictionaryTotal],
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
            <div className="flex items-center justify-between">
              <p className="flex items-center gap-2 text-xs font-semibold uppercase tracking-widest text-muted-foreground">
                <activeBoard.icon className="h-4 w-4 text-gold" strokeWidth={1.8} />
                Classement Top 30 — {activeBoard.label}
              </p>
              <span className="text-[11px] text-muted-foreground">{PERIOD_LABELS[period]}</span>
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

            <Board rows={rowsForBoard(data)} empty={t("world.empty")} />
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

function Board({ rows, empty }: { rows: { name: string; primary: string; sub?: string }[]; empty: string }) {
  if (!rows.length) return <p className="text-sm text-muted-foreground">{empty}</p>;
  return (
    <ol className="space-y-2">
      {rows.map((r, i) => (
        <li key={`${r.name}-${i}`} className={`flex items-center justify-between gap-2 rounded-lg px-2.5 py-1.5 text-sm ${i < 3 ? "bg-accent/50" : ""}`}>
          <span className="flex min-w-0 items-center gap-3">
            <span className={`w-6 shrink-0 font-display font-semibold ${MEDAL[i] ?? "text-muted-foreground"}`}>
              {i + 1}
            </span>
            <span className="truncate font-medium">{r.name}</span>
          </span>
          <span className="shrink-0 text-right">
            <span className="font-semibold text-gold">{r.primary}</span>
            {r.sub ? <span className="block text-[11px] text-muted-foreground">{r.sub}</span> : null}
          </span>
        </li>
      ))}
    </ol>
  );
}
