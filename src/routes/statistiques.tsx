import { createFileRoute } from "@tanstack/react-router";
import { useQuery } from "@tanstack/react-query";
import { AppScreen } from "@/components/layout/AppScreen";
import { SignInGate, meta } from "@/components/layout/SignInGate";
import { useI18n } from "@/i18n/I18nProvider";
import { supabase } from "@/integrations/supabase/client";
import { useAuth } from "@/hooks/useAuth";
import { listPlans } from "@/lib/reading-plans";
import { streak } from "@/lib/personal";

export const Route = createFileRoute("/statistiques")({
  staticData: { sitemap: false },
  head: () => meta("Statistiques", "Jours consécutifs, chapitres lus, temps de lecture, versets étudiés et mémorisés, progression des plans."),
  component: StatsPage,
});

const count = async (table: "notes" | "highlights" | "bookmarks") => {
  const { count } = await supabase.from(table).select("id", { count: "exact", head: true });
  return count ?? 0;
};

function StatsPage() {
  const { t } = useI18n();
  const { user } = useAuth();
  const { data } = useQuery({
    queryKey: ["stats", user?.id],
    enabled: !!user,
    queryFn: async () => {
      const [log, mem, notes, hl, bm, plans] = await Promise.all([
        supabase.from("reading_log").select("day,book,chapter,seconds").limit(10000),
        supabase.from("memory_verses").select("stage"),
        count("notes"), count("highlights"), count("bookmarks"),
        listPlans(),
      ]);
      const rows = log.data ?? [];
      return {
        streak: streak(rows.map((r) => r.day)),
        chapters: new Set(rows.map((r) => `${r.book}.${r.chapter}`)).size,
        minutes: Math.round(rows.reduce((a, r) => a + r.seconds, 0) / 60),
        studied: notes + hl + bm,
        memorized: (mem.data ?? []).filter((m) => m.stage >= 3).length,
        memTotal: mem.data?.length ?? 0,
        plans,
        week: Array.from({ length: 7 }, (_, i) => {
          const d = new Date(Date.now() - (6 - i) * 86400000).toISOString().slice(0, 10);
          return { d, m: Math.round(rows.filter((r) => r.day === d).reduce((a, r) => a + r.seconds, 0) / 60) };
        }),
      };
    },
  });
  const cards = data
    ? [
        [t("stats.streak"), `${data.streak} ${t("stats.days")}`],
        [t("stats.chapters"), data.chapters],
        [t("stats.time"), data.minutes >= 60 ? `${Math.floor(data.minutes / 60)} h ${data.minutes % 60}` : `${data.minutes} min`],
        [t("stats.studied"), data.studied],
        [t("stats.memorized"), `${data.memorized} / ${data.memTotal}`],
        [t("stats.plans"), data.plans.length],
      ]
    : [];
  const max = Math.max(1, ...(data?.week.map((w) => w.m) ?? [1]));
  return (
    <AppScreen title={t("stats.title")} subtitle={t("stats.subtitle")}>
      <SignInGate>
        <div className="grid grid-cols-2 gap-3">
          {cards.map(([k, v]) => (
            <div key={String(k)} className="card-premium p-4">
              <p className="text-xs text-muted-foreground">{k}</p>
              <p className="font-display text-2xl font-semibold text-gold">{v}</p>
            </div>
          ))}
        </div>
        {data ? (
          <section className="card-premium p-4">
            <p className="mb-3 text-xs font-semibold uppercase tracking-widest text-muted-foreground">{t("stats.week")}</p>
            <div className="flex h-24 items-end gap-2">
              {data.week.map((w) => (
                <div key={w.d} className="flex flex-1 flex-col items-center gap-1">
                  <div className="w-full rounded-t bg-gold" style={{ height: `${(w.m / max) * 80}px`, minHeight: 2 }} />
                  <span className="text-[10px] text-muted-foreground">{new Date(w.d).toLocaleDateString([], { weekday: "narrow" })}</span>
                </div>
              ))}
            </div>
          </section>
        ) : null}
        {data?.plans.map((p) => (
          <div key={p.id} className="card-premium space-y-2 p-4">
            <p className="text-sm font-semibold">{p.title}</p>
            <div className="h-1.5 overflow-hidden rounded-full bg-secondary">
              <div className="h-full bg-gold" style={{ width: `${p.days.length ? (p.completed.length / p.days.length) * 100 : 0}%` }} />
            </div>
            <p className="text-xs text-muted-foreground">{p.completed.length}/{p.days.length}</p>
          </div>
        ))}
      </SignInGate>
    </AppScreen>
  );
}
