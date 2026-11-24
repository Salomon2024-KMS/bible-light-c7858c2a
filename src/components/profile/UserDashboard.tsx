import { useQuery } from "@tanstack/react-query";
import { Link } from "@tanstack/react-router";
import { RI } from "@/components/ui/RealIcons";
import { supabase } from "@/integrations/supabase/client";
import { useAuth } from "@/hooks/useAuth";
import { useI18n } from "@/i18n/I18nProvider";
import { listPlans } from "@/lib/reading-plans";
import { streak } from "@/lib/personal";


export function UserDashboard() {
  const { t } = useI18n();
  const { user } = useAuth();
  const { data } = useQuery({
    queryKey: ["user-dashboard", user?.id],
    enabled: Boolean(user),
    queryFn: async () => {
      const [logs, memory, journal, prayers, bookmarks, plans] = await Promise.all([
        supabase.from("reading_log").select("day,book,chapter,seconds").limit(10000),
        supabase.from("memory_verses").select("id,stage"),
        supabase.from("journal_entries").select("id", { count: "exact", head: true }),
        supabase.from("prayers").select("id", { count: "exact", head: true }),
        supabase.from("bookmarks").select("id", { count: "exact", head: true }),
        listPlans(),
      ]);
      const rows = logs.data ?? [];
      return {
        streak: streak(rows.map((row) => row.day)),
        chapters: new Set(rows.map((row) => `${row.book}.${row.chapter}`)).size,
        minutes: Math.round(rows.reduce((sum, row) => sum + row.seconds, 0) / 60),
        memory: memory.data?.length ?? 0,
        journal: journal.count ?? 0,
        prayers: prayers.count ?? 0,
        bookmarks: bookmarks.count ?? 0,
        plan: plans[0],
      };
    },
  });

  const metrics = [
    { icon: RI.flame, label: t("stats.streak"), value: `${data?.streak ?? 0} ${t("stats.days")}` },
    { icon: RI.openbook, label: t("stats.chapters"), value: data?.chapters ?? 0 },
    { icon: RI.clock, label: t("stats.time"), value: `${data?.minutes ?? 0} min` },
    { icon: RI.brain, label: t("stats.memorized"), value: data?.memory ?? 0 },
  ];
  const quick = [
    { to: "/bible", icon: RI.bible, label: t("nav.bible") },
    { to: "/etude/plan", icon: RI.plan, label: t("home.plan") },
    { to: "/journal", icon: RI.journal, label: t("journal.title") },
    { to: "/prieres", icon: RI.prayer, label: t("prayer.title") },
    { to: "/ia", icon: RI.ai, label: t("ai.title") },
    { to: "/statistiques", icon: RI.stats, label: t("stats.title") },
  ] as const;

  return (
    <div className="space-y-7">
      <section className="grid grid-cols-2 gap-3 xl:grid-cols-4">
        {metrics.map(({ icon: Icon, label, value }) => (
          <article key={label} className="dashboard-metric">
            <span className="dashboard-icon"><Icon /></span>
            <div className="min-w-0"><p className="text-xs leading-tight text-muted-foreground [overflow-wrap:anywhere] sm:text-sm">{label}</p><p className="mt-1 whitespace-nowrap font-display text-2xl font-semibold tabular-nums sm:text-3xl">{value}</p></div>
          </article>
        ))}
      </section>
      <section>
        <div className="mb-4 flex flex-wrap items-baseline justify-between gap-x-3 gap-y-1"><h2 className="whitespace-nowrap font-display text-xl font-semibold sm:text-2xl">{t("dash.quick")}</h2><span className="text-xs text-muted-foreground">{t("dash.essentials")}</span></div>
        <div className="grid grid-cols-2 gap-3 sm:grid-cols-3 xl:grid-cols-6">
          {quick.map(({ to, icon: Icon, label }) => <Link key={to} to={to} className="dashboard-quick"><span className="dashboard-icon"><Icon /></span><span className="text-sm font-semibold">{label}</span></Link>)}
        </div>
      </section>
      <div className="grid gap-4 xl:grid-cols-[minmax(0,2fr)_minmax(280px,1fr)]">
        <section className="dashboard-panel">
          <div className="flex items-center justify-between"><h2 className="font-display text-xl font-semibold">{t("dash.plan")}</h2><Link to="/etude" className="text-xs font-semibold text-gold">{t("dash.all")} →</Link></div>
          {data?.plan ? <div className="mt-5"><p className="font-semibold">{data.plan.title}</p><div className="mt-3 h-2 overflow-hidden rounded-full bg-secondary"><div className="h-full rounded-full bg-gold" style={{ width: `${data.plan.days.length ? (data.plan.completed.length / data.plan.days.length) * 100 : 0}%` }} /></div><p className="mt-2 text-xs text-muted-foreground">{data.plan.completed.length} / {data.plan.days.length} {t("track.daysdone")}</p></div> : <p className="mt-8 text-sm text-muted-foreground">{t("study.empty")}</p>}
        </section>
        <section className="dashboard-panel">
          <h2 className="font-display text-xl font-semibold">{t("dash.library")}</h2>
          <dl className="mt-4 space-y-3 text-sm"><DashboardRow label={t("adm.t.bookmarks")} value={data?.bookmarks ?? 0} /><DashboardRow label={t("adm.t.journal_entries")} value={data?.journal ?? 0} /><DashboardRow label={t("adm.t.prayers")} value={data?.prayers ?? 0} /></dl>
        </section>
      </div>
    </div>
  );
}

function DashboardRow({ label, value }: { label: string; value: number }) {
  return <div className="flex items-center justify-between border-b border-border pb-3 last:border-0"><dt className="text-muted-foreground">{label}</dt><dd className="font-semibold tabular-nums">{value}</dd></div>;
}
