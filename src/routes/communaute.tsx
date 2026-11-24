import { createFileRoute } from "@tanstack/react-router";
import { useQuery } from "@tanstack/react-query";
import { useState } from "react";
import { BookOpen, Music, Trophy, Crown } from "lucide-react";
import { AppScreen } from "@/components/layout/AppScreen";
import { useI18n } from "@/i18n/I18nProvider";
import { getCommunityStats, type Period } from "@/lib/community-stats.functions";
import { meditationTracks } from "@/lib/meditation-audio";

const TITLE = "Statistiques mondiales — Bible Light";
const DESC = "Lecture, méditation, palmarès du quiz et lecteurs les plus engagés de la communauté Bible Light, par jour, semaine, mois et année.";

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

const PERIODS: Period[] = ["day", "week", "month", "year"];
const MEDAL = ["text-gold", "text-foreground", "text-muted-foreground"];

function CommunityPage() {
  const { t } = useI18n();
  const [period, setPeriod] = useState<Period>("week");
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

  return (
    <AppScreen title={t("world.title")} subtitle={t("world.subtitle")}>
      <div className="grid grid-cols-4 gap-1 rounded-xl border border-border p-1">
        {PERIODS.map((p) => (
          <button key={p} type="button" onClick={() => setPeriod(p)}
            className={`rounded-lg py-2 text-xs font-semibold transition ${period === p ? "bg-gold text-gold-foreground" : "text-muted-foreground"}`}>
            {t(`world.p.${p}`)}
          </button>
        ))}
      </div>

      {isLoading || !data ? <p className="text-sm text-muted-foreground">{t("world.loading")}</p> : (
        <>
          <Section icon={BookOpen} title={t("world.reading")}>
            <Grid items={[[t("world.chapters"), data.reading.chapters], [t("world.time"), fmt(data.reading.minutes)], [t("world.readers"), data.reading.readers]]} />
          </Section>
          <Section icon={Music} title={t("world.meditation")}>
            <Grid items={[[t("world.time"), fmt(data.meditation.minutes)], [t("world.listeners"), data.meditation.listeners]]} />
            {data.meditation.topTracks.length ? (
              <ol className="mt-3 space-y-1 text-sm">
                {data.meditation.topTracks.map((x, i) => (
                  <li key={x.id} className="flex justify-between"><span>{i + 1}. {trackName(x.id)}</span><span className="text-muted-foreground">{fmt(x.minutes)}</span></li>
                ))}
              </ol>
            ) : null}
          </Section>
          <Section icon={Trophy} title={t("world.quiz")}>
            <Board rows={data.quiz.map((x) => ({ name: x.name, value: `${x.score} pts · ${x.levels} ${t("world.levels")}` }))} empty={t("world.empty")} />
          </Section>
          <Section icon={Crown} title={t("world.top")}>
            <Board rows={data.top.map((x) => ({ name: x.name, value: `${x.points} pts` }))} empty={t("world.empty")} />
          </Section>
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

function Board({ rows, empty }: { rows: { name: string; value: string }[]; empty: string }) {
  if (!rows.length) return <p className="text-sm text-muted-foreground">{empty}</p>;
  return (
    <ol className="space-y-2">
      {rows.map((r, i) => (
        <li key={r.name} className="flex items-center justify-between text-sm">
          <span className="flex items-center gap-3">
            <span className={`w-6 font-display font-semibold ${MEDAL[i] ?? "text-muted-foreground"}`}>{i + 1}</span>
            {r.name}
          </span>
          <span className="text-muted-foreground">{r.value}</span>
        </li>
      ))}
    </ol>
  );
}
