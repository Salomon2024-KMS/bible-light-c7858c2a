import { useMemo, useState } from "react";
import { createFileRoute, Link } from "@tanstack/react-router";
import { useQuery, useMutation, useQueryClient } from "@tanstack/react-query";
import { useServerFn } from "@tanstack/react-start";
import { toast } from "sonner";
import { MeditationAdmin } from "@/components/admin/MeditationAdmin";
import { ManualAdmin } from "@/components/admin/ManualAdmin";
import { VisualsAdmin } from "@/components/admin/VisualsAdmin";
import { SubscriptionsAdmin } from "@/components/admin/SubscriptionsAdmin";
import { BarChart3, Crown, Image as ImageIcon, Music, BookMarked, Bot, Library, FileText, History, MessageCircleQuestion, Users } from "lucide-react";
import { DashboardShell } from "@/components/layout/DashboardShell";
import { PageLoader } from "@/components/layout/PageLoader";
import { useAuth } from "@/hooks/useAuth";
import { useI18n } from "@/i18n/I18nProvider";
import { AdminDashboard } from "@/components/admin/AdminDashboard";
import { amIAdmin, listUsers, updateUser, type AdminUser } from "@/lib/admin.functions";
import { BiblesPanel, DocsPanel, QuestionsPanel, AuditPanel, AiAdminPanel } from "@/components/admin/AdminContent";

const STAFF = ["super_admin", "admin", "content_manager", "moderator"] as const;
type Role = (typeof STAFF)[number];

export const Route = createFileRoute("/admin")({
  staticData: { sitemap: false },
  ssr: false,
  head: () => ({
    meta: [
      { title: "Administration des comptes — Bible Light" },
      { name: "description", content: "Gestion des comptes utilisateurs de Bible Light." },
      { property: "og:title", content: "Administration des comptes — Bible Light" },
      { property: "og:description", content: "Consulter, modifier et désactiver les comptes." },
      { property: "og:type", content: "website" },
      { name: "twitter:card", content: "summary" },
      { name: "robots", content: "noindex" },
    ],
  }),
  component: AdminPage,
});

function AdminPage() {
  const { t } = useI18n();
  const { user, ready } = useAuth();
  const check = useServerFn(amIAdmin);
  const role = useQuery({ queryKey: ["am-admin", user?.id], queryFn: () => check(), enabled: !!user });

  let body: React.ReactNode;
  if (!ready || (user && role.isLoading)) body = <PageLoader />;
  else if (!user) body = <Link to="/auth" className="card-premium block p-5 text-sm font-semibold">{t("profile.account")} →</Link>;
  else if (!role.data?.admin) body = <p className="card-premium p-5 text-sm">{t("admin.denied")}</p>;
  else body = <AdminTabs selfId={user.id} superAdmin={role.data.roles.includes("super_admin") || role.data.roles.includes("admin")} perms={role.data.perms} userLabel={user.user_metadata?.["display_name"] || user.email || t("admin.title")} roleLabel={role.data.roles.map((r) => t(`ac.role.${r}`)).join(", ")} />;
  return body;
}

type TabKey = "dash" | "users" | "subs" | "bibles" | "manual" | "docs" | "visuals" | "music" | "questions" | "audit" | "ai";
const TABS: { k: TabKey; perm: string; label: string }[] = [
  { k: "dash", perm: "users_view", label: "adm.tab.dash" },
  { k: "users", perm: "users_view", label: "adm.tab.users" },
  { k: "subs", perm: "users_view", label: "sub.adm.tab" },
  { k: "bibles", perm: "content", label: "ac.tab.bibles" },
  { k: "manual", perm: "content", label: "Manuel" },
  { k: "docs", perm: "content", label: "ac.tab.docs" },
  { k: "visuals", perm: "content", label: "Visuels" },
  { k: "music", perm: "content", label: "madm.tab" },
  { k: "questions", perm: "questions", label: "ac.tab.questions" },
  { k: "audit", perm: "audit", label: "ac.tab.audit" },
  { k: "ai", perm: "ai", label: "ac.tab.ai" },
];

const TAB_ICONS = { dash: BarChart3, users: Users, subs: Crown, bibles: BookMarked, manual: Library, docs: FileText, visuals: ImageIcon, music: Music, questions: MessageCircleQuestion, audit: History, ai: Bot } as const;

function AdminTabs({ selfId, superAdmin, perms, userLabel, roleLabel }: { selfId: string; superAdmin: boolean; perms: string[]; userLabel: string; roleLabel: string }) {
  const { t } = useI18n();
  const tabs = TABS.filter((x) => perms.includes(x.perm));
  const [tab, setTab] = useState<TabKey>(tabs[0]?.k ?? "dash");
  const canEdit = perms.includes("users");
  const navItems = tabs.map(({ k, label }) => ({ key: k, label: label === "Manuel" || label === "Visuels" ? label : t(label as Parameters<typeof t>[0]), icon: TAB_ICONS[k], active: tab === k, onClick: () => setTab(k) }));
  return <DashboardShell eyebrow={t("dash.control_center")} title={t("admin.title")} userLabel={userLabel} roleLabel={roleLabel} groups={[{ label: t("dash.pilotage"), items: navItems.slice(0, 3) }, { label: t("dash.management"), items: navItems.slice(3) }]}>
    <div className="space-y-6">
      {tab === "dash" ? <AdminDashboard onNavigate={setTab} /> : null}
      {tab === "users" ? <UserTable selfId={selfId} canEdit={canEdit} /> : null}
      {tab === "subs" ? <SubscriptionsAdmin canEdit={canEdit} superAdmin={superAdmin} /> : null}
      {tab === "bibles" ? <BiblesPanel /> : null}
      {tab === "manual" ? <ManualAdmin /> : null}
      {tab === "docs" ? <DocsPanel /> : null}
      {tab === "visuals" ? <VisualsAdmin /> : null}
      {tab === "music" ? <MeditationAdmin /> : null}
      {tab === "questions" ? <QuestionsPanel /> : null}
      {tab === "audit" ? <AuditPanel /> : null}
      {tab === "ai" ? <AiAdminPanel /> : null}
    </div>
  </DashboardShell>;
}

function exportCsv(rows: AdminUser[]) {
  // Neutralize spreadsheet formulas (=, +, -, @, tab, CR) before quoting.
  const esc = (v: string) => `"${(/^[=+\-@\t\r]/.test(v) ? `'${v}` : v).replace(/"/g, '""')}"`;
  const lines = [["email", "nom", "inscription", "derniere_connexion", "statut", "admin"].join(",")];
  for (const u of rows) lines.push([esc(u.email), esc(u.name), u.createdAt, u.lastSignIn ?? "", u.disabled ? "desactive" : "actif", esc(u.roles.join(" "))].join(","));
  const url = URL.createObjectURL(new Blob(["\ufeff" + lines.join("\n")], { type: "text/csv;charset=utf-8" }));
  const a = document.createElement("a");
  a.href = url;
  a.download = `bible-light-utilisateurs-${new Date().toISOString().slice(0, 10)}.csv`;
  a.click();
  URL.revokeObjectURL(url);
}

function UserTable({ selfId, canEdit }: { selfId: string; canEdit: boolean }) {
  const { t, locale } = useI18n();
  const list = useServerFn(listUsers);
  const users = useQuery({ queryKey: ["admin-users"], queryFn: () => list() });
  const [q, setQ] = useState("");
  const [editing, setEditing] = useState<string | null>(null);
  const [filter, setFilter] = useState<"all" | "active" | "disabled" | "admin" | "never">("all");
  const filtered = useMemo(() => {
    const s = q.trim().toLowerCase();
    return (users.data ?? [])
      .filter((u) => !s || u.email.toLowerCase().includes(s) || u.name.toLowerCase().includes(s))
      .filter((u) => filter === "all" || (filter === "active" && !u.disabled) || (filter === "disabled" && u.disabled) || (filter === "admin" && u.admin) || (filter === "never" && !u.lastSignIn));
  }, [users.data, q, filter]);
  const fmt = (d: string | null) => (d ? new Date(d).toLocaleDateString(locale) : t("admin.never"));

  if (users.error) return <p className="card-premium p-5 text-sm text-destructive">{(users.error as Error).message}</p>;
  return (
    <div className="space-y-3">
      <input
        value={q}
        onChange={(e) => setQ(e.target.value)}
        placeholder={t("admin.search")}
        className="w-full rounded-xl border border-border bg-background px-3 py-2 text-sm outline-none focus:border-gold"
      />
      <div className="flex flex-wrap items-center gap-2">
        {(["all", "active", "disabled", "admin", "never"] as const).map((k) => (
          <button key={k} onClick={() => setFilter(k)} className={`rounded-full px-3 py-1.5 text-xs ${filter === k ? "bg-primary text-primary-foreground" : "bg-secondary text-secondary-foreground"}`}>
            {t(`adm.f.${k}`)}
          </button>
        ))}
        <button onClick={() => exportCsv(filtered)} disabled={!filtered.length} className="ml-auto rounded-full border border-border px-3 py-1.5 text-xs font-semibold disabled:opacity-50">
          {t("adm.csv")}
        </button>
      </div>
      <p className="text-xs text-muted-foreground">{filtered.length} / {users.data?.length ?? 0}</p>
      {users.isLoading ? <p className="text-sm text-muted-foreground">…</p> : null}
      {filtered.map((u) =>
        editing === u.id ? (
          <EditCard key={u.id} u={u} selfId={selfId} onDone={() => setEditing(null)} />
        ) : (
          <div key={u.id} className="card-premium space-y-2 p-4">
            <div className="flex items-start justify-between gap-2">
              <div className="min-w-0">
                <p className="truncate font-semibold">{u.name || u.email}</p>
                <p className="truncate text-xs text-muted-foreground">{u.email}</p>
              </div>
              <span className={`shrink-0 rounded-full px-2 py-0.5 text-[11px] ${u.disabled ? "bg-destructive text-destructive-foreground" : "bg-secondary text-secondary-foreground"}`}>
                {u.disabled ? t("admin.disabled") : t("admin.active")}
              </span>
            </div>
            <p className="text-xs text-muted-foreground">
              {t("admin.created")} {fmt(u.createdAt)} · {t("admin.lastsign")} {fmt(u.lastSignIn)}
              {u.roles.length ? ` · ${u.roles.map((r) => t(`ac.role.${r}`)).join(", ")}` : ""}
            </p>
            {canEdit ? <div className="flex gap-2">
              <button onClick={() => setEditing(u.id)} className="rounded-full bg-secondary px-3 py-1.5 text-xs">{t("admin.edit")}</button>
              <ToggleButton u={u} selfId={selfId} />
            </div> : null}
          </div>
        ),
      )}
    </div>
  );
}

function useUpdate() {
  const { t } = useI18n();
  const fn = useServerFn(updateUser);
  const qc = useQueryClient();
  return useMutation({
    mutationFn: (data: { id: string; email?: string | undefined; name?: string; disabled?: boolean; roles?: Role[] | undefined }) => fn({ data }),
    onSuccess: () => {
      toast.success(t("admin.saved"));
      void qc.invalidateQueries({ queryKey: ["admin-users"] });
    },
    onError: (e) => toast.error((e as Error).message === "self" ? t("admin.self") : (e as Error).message),
  });
}

function ToggleButton({ u, selfId }: { u: AdminUser; selfId: string }) {
  const { t } = useI18n();
  const m = useUpdate();
  if (u.id === selfId) return null;
  return (
    <button
      disabled={m.isPending}
      onClick={() => m.mutate({ id: u.id, disabled: !u.disabled })}
      className={`rounded-full px-3 py-1.5 text-xs disabled:opacity-50 ${u.disabled ? "bg-primary text-primary-foreground" : "bg-destructive text-destructive-foreground"}`}
    >
      {u.disabled ? t("admin.enable") : t("admin.disable")}
    </button>
  );
}

function EditCard({ u, selfId, onDone }: { u: AdminUser; selfId: string; onDone: () => void }) {
  const { t } = useI18n();
  const m = useUpdate();
  const [name, setName] = useState(u.name);
  const [email, setEmail] = useState(u.email);
  const [roles, setRoles] = useState<Role[]>(u.roles);
  const field = "w-full rounded-xl border border-border bg-background px-3 py-2 text-sm outline-none focus:border-gold";
  return (
    <form
      className="card-premium space-y-3 p-4"
      onSubmit={(e) => {
        e.preventDefault();
        m.mutate(
          { id: u.id, name, email: email !== u.email ? email : undefined, roles: roles.slice().sort().join() !== u.roles.slice().sort().join() ? roles : undefined },
          { onSuccess: onDone },
        );
      }}
    >
      <label className="block text-xs text-muted-foreground">{t("admin.name")}<input value={name} onChange={(e) => setName(e.target.value)} className={field} maxLength={100} /></label>
      <label className="block text-xs text-muted-foreground">{t("admin.email")}<input type="email" value={email} onChange={(e) => setEmail(e.target.value)} className={field} required /></label>
      <fieldset className="space-y-1 text-sm">
        <legend className="text-xs text-muted-foreground">{t("ac.roles")}</legend>
        {STAFF.map((r) => (
          <label key={r} className="flex items-center gap-2">
            <input type="checkbox" checked={roles.includes(r)} disabled={u.id === selfId} onChange={(e) => setRoles(e.target.checked ? [...roles, r] : roles.filter((x) => x !== r))} /> {t(`ac.role.${r}`)}
          </label>
        ))}
      </fieldset>
      <div className="flex gap-2">
        <button type="submit" disabled={m.isPending} className="rounded-full bg-primary px-4 py-1.5 text-xs text-primary-foreground disabled:opacity-50">{t("admin.save")}</button>
        <button type="button" onClick={onDone} className="rounded-full bg-secondary px-4 py-1.5 text-xs">{t("admin.cancel")}</button>
      </div>
    </form>
  );
}
