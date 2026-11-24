import { useQuery } from "@tanstack/react-query";
import { useServerFn } from "@tanstack/react-start";
import { RefreshCw, ShieldCheck } from "lucide-react";
import { RI } from "@/components/ui/RealIcons";
import { Button } from "@/components/ui/button";
import { getAdminStats, type AdminStats } from "@/lib/admin-stats.functions";
import { useI18n } from "@/i18n/I18nProvider";
import { PageLoader } from "@/components/layout/PageLoader";

export function AdminDashboard({ onNavigate }: { onNavigate?: (tab: "users" | "subs" | "bibles" | "manual" | "docs" | "music" | "questions" | "audit" | "ai") => void }) {
  const { t, locale } = useI18n();
  const fn = useServerFn(getAdminStats);
  const q = useQuery({ queryKey: ["admin-stats"], queryFn: () => fn(), staleTime: 60_000 });
  if (q.isLoading) return <PageLoader />;
  if (q.error || !q.data) return <p className="card-premium p-5 text-sm text-destructive">{(q.error as Error)?.message ?? t("adm.err")}</p>;
  const s = q.data;
  const n = (v: number) => v.toLocaleString(locale);

  return (
    <div className="space-y-7">
      <div className="flex items-center justify-between text-xs text-muted-foreground">
        <span>{t("adm.updated")} {new Date(s.generatedAt).toLocaleTimeString(locale, { hour: "2-digit", minute: "2-digit" })}</span>
        <Button variant="secondary" size="sm" onClick={() => q.refetch()} disabled={q.isFetching}>
          <RefreshCw className={`h-3.5 w-3.5 ${q.isFetching ? "animate-spin" : ""}`} /> {t("adm.refresh")}
        </Button>
      </div>

      <div className="grid grid-cols-2 gap-3 xl:grid-cols-4">
        <Kpi icon={RI.people} label={t("adm.k.users")} value={n(s.users.total)} hint={`${n(s.users.admins)} ${t("adm.k.admins")}`} />
        <Kpi icon={RI.flame} label={t("adm.k.new")} value={n(s.users.new7)} hint={`${n(s.users.new30)} ${t("adm.k.in30")}`} />
        <Kpi icon={RI.stats} label={t("adm.k.active")} value={n(s.users.active7)} hint={`${pct(s.users.active7, s.users.total)} · ${n(s.users.active30)} ${t("adm.k.in30")}`} />
        <Kpi icon={RI.ai} label={t("adm.k.ai")} value={n(s.aiTotals.msgs7)} hint={`${n(s.aiTotals.threads)} ${t("adm.k.threads")}`} />
        <Kpi icon={RI.openbook} label={t("adm.k.reading")} value={`${n(s.reading.minutes30)} min`} hint={`${n(s.reading.readers30)} ${t("adm.k.readers")}`} />
        <Kpi icon={RI.hourglass} label={t("adm.k.disabled")} value={n(s.users.disabled)} hint={t("adm.k.disabled_h")} />
      </div>

      <section>
        <div className="mb-4 flex items-end justify-between gap-3"><h2 className="font-display text-2xl font-semibold">{t("dash.quick")}</h2><span className="text-xs text-muted-foreground">{t("dash.essentials")}</span></div>
        <div className="grid grid-cols-2 gap-3 sm:grid-cols-3 xl:grid-cols-5">
          <Quick icon={RI.trophy} label="Abonnements & Grâce à vie" onClick={() => onNavigate?.("subs")} />
          <Quick icon={RI.people} label={t("adm.tab.users")} onClick={() => onNavigate?.("users")} />
          <Quick icon={RI.guide} label="Manuel" onClick={() => onNavigate?.("manual")} />
          <Quick icon={RI.harp} label={t("madm.tab")} onClick={() => onNavigate?.("music")} />
          <Quick icon={RI.bible} label={t("ac.tab.bibles")} onClick={() => onNavigate?.("bibles")} />
          <Quick icon={RI.templates} label={t("ac.tab.docs")} onClick={() => onNavigate?.("docs")} />
          <Quick icon={RI.commentary} label={t("ac.tab.questions")} onClick={() => onNavigate?.("questions")} />
          <Quick icon={RI.clock} label={t("ac.tab.audit")} onClick={() => onNavigate?.("audit")} />
          <Quick icon={RI.ai} label={t("ac.tab.ai")} onClick={() => onNavigate?.("ai")} />
        </div>
      </section>

      <div className="grid gap-4 xl:grid-cols-2">
        <Chart title={t("adm.c.signups")} data={s.signups} empty={t("adm.empty")} />
        <Chart title={t("adm.c.ai")} data={s.ai} empty={t("adm.empty")} />
      </div>

      <div className="grid gap-4 xl:grid-cols-3">
        <Panel title={t("adm.p.content")}><Bars rows={Object.entries(s.content).map(([k, v]) => ({ label: t(`adm.t.${k}` as Parameters<typeof t>[0]), n: v }))} empty={t("adm.empty")} /></Panel>
        <Panel title={t("adm.p.books")}><Bars rows={s.reading.topBooks.map((b) => ({ label: b.name, n: b.n }))} empty={t("adm.empty")} /></Panel>
        <Panel title={t("adm.p.topai")}><Bars rows={s.topUsers.map((u) => ({ label: u.email, n: u.n }))} empty={t("adm.empty")} /></Panel>
        <Panel title={t("adm.p.providers")}><Bars rows={Object.entries(s.users.providers).map(([k, v]) => ({ label: k, n: v }))} empty={t("adm.empty")} /></Panel>
        <Panel title={t("adm.p.bibles")}>
        <ul className="divide-y divide-border text-sm">
          {s.translations.map((tr) => (
            <li key={tr.id} className="flex items-center justify-between gap-2 py-2">
              <span className="min-w-0 truncate">{tr.name} <span className="text-xs uppercase text-muted-foreground">{tr.language}</span></span>
              <span className={`shrink-0 text-xs tabular-nums ${tr.verses < 31000 ? "text-gold" : "text-muted-foreground"}`}>{n(tr.verses)}</span>
            </li>
          ))}
        </ul>
        <p className="mt-2 flex items-center gap-1 text-[11px] text-muted-foreground"><ShieldCheck className="h-3 w-3" /> {t("adm.p.bibles_h")}</p>
        </Panel>
      </div>
    </div>
  );
}

const pct = (a: number, b: number) => (b ? `${Math.round((a / b) * 100)} %` : "0 %");

function Kpi({ icon: Icon, label, value, hint }: { icon: React.ComponentType<{ size?: number; className?: string }>; label: string; value: string; hint: string }) {
  return (
    <div className="dashboard-metric">
      <span className="dashboard-icon"><Icon /></span>
      <div className="min-w-0"><p className="text-sm text-muted-foreground">{label}</p><p className="font-display text-3xl font-semibold tabular-nums">{value}</p><p className="truncate text-[11px] text-muted-foreground">{hint}</p></div>
    </div>
  );
}

function Panel({ title, children }: { title: string; children: React.ReactNode }) {
  return (
    <section className="dashboard-panel">
      <h2 className="mb-3 text-xs font-semibold uppercase tracking-[0.16em] text-muted-foreground">{title}</h2>
      {children}
    </section>
  );
}

function Quick({ icon: Icon, label, onClick }: { icon: React.ComponentType<{ size?: number; className?: string }>; label: string; onClick: () => void }) {
  return <Button variant="ghost" className="dashboard-quick h-auto" onClick={onClick}><span className="dashboard-icon"><Icon /></span><span className="text-center text-sm font-semibold">{label}</span></Button>;
}

function Chart({ title, data, empty }: { title: string; data: AdminStats["signups"]; empty: string }) {
  const max = Math.max(1, ...data.map((d) => d.n));
  const total = data.reduce((a, d) => a + d.n, 0);
  return (
    <Panel title={`${title} · ${total}`}>
      {total === 0 ? <p className="text-sm text-muted-foreground">{empty}</p> : null}
      <div className="flex h-28 items-end gap-[3px]" role="img" aria-label={`${title}: ${total}`}>
        {data.map((d) => (
          <div key={d.day} title={`${d.day} : ${d.n}`} className="flex-1 rounded-t bg-gold/80 transition-colors hover:bg-gold" style={{ height: `${Math.max(3, (d.n / max) * 100)}%`, opacity: d.n ? 1 : 0.25 }} />
        ))}
      </div>
      <div className="mt-1 flex justify-between text-[10px] text-muted-foreground"><span>{data[0]?.day.slice(5)}</span><span>{data.at(-1)?.day.slice(5)}</span></div>
    </Panel>
  );
}

function Bars({ rows, empty }: { rows: { label: string; n: number }[]; empty: string }) {
  if (!rows.length) return <p className="text-sm text-muted-foreground">{empty}</p>;
  const max = Math.max(1, ...rows.map((r) => r.n));
  return (
    <ul className="space-y-2">
      {rows.map((r) => (
        <li key={r.label} className="text-sm">
          <div className="flex justify-between gap-2"><span className="min-w-0 truncate">{r.label}</span><span className="tabular-nums text-muted-foreground">{r.n.toLocaleString()}</span></div>
          <div className="mt-1 h-1.5 rounded-full bg-secondary"><div className="h-full rounded-full bg-primary" style={{ width: `${(r.n / max) * 100}%` }} /></div>
        </li>
      ))}
    </ul>
  );
}
