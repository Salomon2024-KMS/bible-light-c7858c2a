import { useState, type ReactNode } from "react";
import { Link, useNavigate } from "@tanstack/react-router";
import { useQuery, useQueryClient } from "@tanstack/react-query";
import { Bell, BookOpen, Brain, CalendarCheck, ChevronLeft, ChevronRight, LayoutDashboard, LogIn, LogOut, Menu, Settings, Shield, X, type LucideIcon } from "lucide-react";
import { useStaffRole } from "@/hooks/useStaffRole";
import { DropdownMenu, DropdownMenuContent, DropdownMenuItem, DropdownMenuLabel, DropdownMenuSeparator, DropdownMenuTrigger } from "@/components/ui/dropdown-menu";
import { supabase } from "@/integrations/supabase/client";
import { useAuth } from "@/hooks/useAuth";
import { Button } from "@/components/ui/button";
import { UserAvatar } from "@/components/profile/UserAvatar";
import logo from "@/assets/bible-light-logo.png.asset.json";
import { useI18n } from "@/i18n/I18nProvider";
import { listPlans } from "@/lib/reading-plans";
import { pList } from "@/lib/local-db";
import type { MemoryVerse } from "@/lib/personal";
import { dashboardNotificationIndicator, summarizeDashboardNotifications } from "@/lib/dashboard-notifications";

export type DashboardNavItem = {
  key: string;
  label: string;
  icon: LucideIcon;
  onClick?: () => void;
  to?: string;
  active?: boolean;
};

export function DashboardShell({
  eyebrow,
  title,
  userLabel,
  roleLabel,
  groups,
  children,
}: {
  eyebrow: string;
  title: string;
  userLabel: string;
  roleLabel: string;
  groups: { label: string; items: DashboardNavItem[] }[];
  children: ReactNode;
}) {
  const { t } = useI18n();
  const { user, ready } = useAuth();
  const staff = useStaffRole();
  if (staff.roleLabel) roleLabel = staff.roleLabel;
  const avatarSrc = (user?.user_metadata?.["avatar_url"] || user?.user_metadata?.["picture"]) as string | undefined;
  const navigate = useNavigate();
  const queryClient = useQueryClient();
  const { data: plans } = useQuery({ queryKey: ["reading-plans", user?.id], queryFn: listPlans, enabled: ready });
  const { data: memoryVerses } = useQuery({
    queryKey: ["memory"],
    queryFn: () => pList<MemoryVerse>("memory_verses", { order: "due_at", asc: true }),
    enabled: ready,
  });
  const notif = summarizeDashboardNotifications(plans, memoryVerses);
  const lives = useQuery({
    queryKey: ["open-lives", user?.id],
    enabled: ready && Boolean(user),
    refetchInterval: 10000,
    queryFn: async () => {
      const { data, error } = await supabase.rpc("list_open_lives");
      if (error) throw error;
      return data ?? [];
    },
  });
  const indicator = dashboardNotificationIndicator(lives.isSuccess ? lives.data : undefined, notif.pendingCount);
  const hasLive = indicator === "live";
  const signOut = async () => {
    await queryClient.cancelQueries();
    queryClient.clear();
    await supabase.auth.signOut();
    navigate({ to: "/auth", replace: true });
  };
  const [collapsed, setCollapsed] = useState(false);
  const [mobileOpen, setMobileOpen] = useState(false);

  const navigation = (
    <>
      <div className="flex h-20 items-center gap-3 border-b border-sidebar-border px-4">
        <img src={logo.url} alt="Bible Light" className="h-11 w-11 shrink-0 rounded-xl object-cover shadow-gold" />
        {!collapsed ? (
          <div className="min-w-0">
            <p className="font-display text-xl font-semibold text-sidebar-foreground">Bible Light</p>
            <p className="truncate text-[10px] font-semibold uppercase tracking-[0.18em] text-gold">{eyebrow}</p>
          </div>
        ) : null}
      </div>
      <nav className="flex-1 space-y-6 overflow-y-auto px-3 py-5" aria-label={title}>
        {groups.map((group) => (
          <div key={group.label}>
            {!collapsed ? <p className="mb-2 px-2 text-[11px] font-semibold uppercase tracking-[0.14em] text-sidebar-foreground/55">{group.label}</p> : null}
            <ul className="space-y-1">
              {group.items.map((item) => {
                const Icon = item.icon;
                const content = <><Icon className="h-[18px] w-[18px] shrink-0" strokeWidth={1.8} />{!collapsed ? <span className="truncate">{item.label}</span> : null}</>;
                const cls = `flex min-h-11 w-full items-center gap-3 rounded-lg px-3 text-sm transition-colors ${item.active ? "bg-sidebar-accent text-sidebar-accent-foreground" : "text-sidebar-foreground/78 hover:bg-sidebar-accent/55 hover:text-sidebar-foreground"}`;
                return (
                  <li key={item.key}>
                    {item.to ? <Link to={item.to} className={cls} onClick={() => setMobileOpen(false)}>{content}</Link> : <Button variant="ghost" className={cls} onClick={() => { item.onClick?.(); setMobileOpen(false); }}>{content}</Button>}
                  </li>
                );
              })}
            </ul>
          </div>
        ))}
      </nav>
      <Button variant="ghost" size="icon" aria-label={collapsed ? t("common.open") : t("common.close")} onClick={() => setCollapsed((v) => !v)} className="mx-auto mb-4 hidden text-sidebar-foreground hover:bg-sidebar-accent md:inline-flex">
        {collapsed ? <ChevronRight /> : <ChevronLeft />}
      </Button>
    </>
  );

  return (
    <div className="dashboard-shell min-h-screen bg-muted/45 pb-24 md:flex">
      <aside className={`fixed inset-y-0 left-0 z-50 hidden flex-col bg-sidebar transition-[width] duration-200 md:flex ${collapsed ? "w-[72px]" : "w-64"}`}>{navigation}</aside>
      {mobileOpen ? (
        <div className="fixed inset-0 z-50 md:hidden">
          <Button variant="ghost" aria-label={t("common.close")} className="absolute inset-0 h-full w-full rounded-none bg-foreground/35" onClick={() => setMobileOpen(false)} />
          <aside className="relative flex h-full w-[82%] max-w-xs flex-col bg-sidebar shadow-lifted">{navigation}<Button variant="ghost" size="icon" aria-label={t("common.close")} className="absolute right-3 top-3 text-sidebar-foreground" onClick={() => setMobileOpen(false)}><X /></Button></aside>
        </div>
      ) : null}
      <div className={`min-w-0 flex-1 transition-[margin] duration-200 ${collapsed ? "md:ml-[72px]" : "md:ml-64"}`}>
        <header className="sticky top-0 z-40 flex h-16 items-center justify-between border-b border-border bg-background px-4 md:px-7">
          <div className="flex min-w-0 items-center gap-3">
            <Button variant="ghost" size="icon" aria-label={t("common.open")} className="md:hidden" onClick={() => setMobileOpen(true)}><Menu /></Button>
            <div className="min-w-0">
              <p className="truncate font-display text-xl font-semibold md:text-2xl">{title}</p>
              <p className="hidden text-xs text-muted-foreground sm:block">{eyebrow}</p>
            </div>
          </div>
          <div className="flex items-center gap-3">
            <DropdownMenu>
              <DropdownMenuTrigger asChild>
                <Button variant="ghost" size="icon" aria-label={t("dash.notifications")} className="relative">
                  <Bell />
                  {indicator !== "none" ? <span aria-hidden="true" data-testid="notification-indicator" className={`absolute right-2 top-2 h-1.5 w-1.5 rounded-full ${hasLive ? "bg-live live-blink" : "bg-gold"}`} /> : null}
                  {hasLive ? <span className="sr-only">{t("dash.notif.live")}</span> : null}
                </Button>
              </DropdownMenuTrigger>
              <DropdownMenuContent align="end" className="w-72">
                <DropdownMenuLabel>{t("dash.notifications")}</DropdownMenuLabel>
                <DropdownMenuSeparator />
                <DropdownMenuItem asChild>
                  <Link to="/live" search={{ tab: "lives" }} className={hasLive ? "font-semibold text-live" : "text-muted-foreground"}>
                    <span aria-hidden="true" data-testid="live-menu-indicator" className={`mr-2 h-2 w-2 shrink-0 rounded-full ${hasLive ? "bg-live live-blink" : "bg-muted-foreground/40"}`} />
                    <span>{t("dash.notif.live")}</span>
                  </Link>
                </DropdownMenuItem>
                <DropdownMenuSeparator />
                <DropdownMenuItem onSelect={() => navigate({ to: "/" })}><BookOpen className="mr-2 h-4 w-4 shrink-0" /><span className="truncate">{t("dash.notif.votd")}</span></DropdownMenuItem>
                <DropdownMenuItem onSelect={() => notif.plan.status === "pending" ? navigate({ to: "/etude/plans/$id", params: { id: notif.plan.planId } }) : navigate({ to: "/etude/plan" })}>
                  <CalendarCheck className="mr-2 h-4 w-4 shrink-0" />
                  <span className="truncate">
                    {notif.plan.status === "pending"
                      ? `${t("dash.notif.plan_prefix")} ${notif.plan.passages} ${t("dash.notif.plan_suffix")}`
                      : notif.plan.status === "done" ? t("dash.notif.plan_done") : t("dash.notif.plan_choose")}
                  </span>
                </DropdownMenuItem>
                <DropdownMenuItem onSelect={() => navigate({ to: "/memoriser" })}>
                  <Brain className="mr-2 h-4 w-4 shrink-0" />
                  <span className="truncate">
                    {notif.memory.status === "due"
                      ? notif.memory.count === 1 ? t("dash.notif.mem_one") : `${notif.memory.count} ${t("dash.notif.mem_many")}`
                      : notif.memory.status === "done" ? t("dash.notif.mem_done") : t("dash.notif.mem_start")}
                  </span>
                </DropdownMenuItem>
              </DropdownMenuContent>
            </DropdownMenu>
            <DropdownMenu>
              <DropdownMenuTrigger asChild>
                <button type="button" className="flex min-w-0 items-center gap-2.5 rounded-full text-left transition-opacity hover:opacity-90">
                  <UserAvatar src={avatarSrc} size="sm" />
                  <span className="hidden min-w-0 sm:block"><span className="block max-w-48 truncate text-sm font-semibold">{userLabel}</span><span className="block text-xs text-muted-foreground">{roleLabel}</span></span>
                </button>
              </DropdownMenuTrigger>
              <DropdownMenuContent align="end" className="w-60">
                <DropdownMenuLabel className="truncate">{user?.email ?? roleLabel}</DropdownMenuLabel>
                <DropdownMenuSeparator />
                <DropdownMenuItem onSelect={() => navigate({ to: "/profil" })}><LayoutDashboard className="mr-2 h-4 w-4" />{t("dash.overview")}</DropdownMenuItem>
                <DropdownMenuItem onSelect={() => navigate({ to: "/parametres" })}><Settings className="mr-2 h-4 w-4" />{t("profile.subtitle")}</DropdownMenuItem>
                {staff.isStaff ? (
                  <DropdownMenuItem onSelect={() => navigate({ to: "/admin" })}><Shield className="mr-2 h-4 w-4" />{t("dash.management")}</DropdownMenuItem>
                ) : null}
                <DropdownMenuSeparator />
                {user ? (
                  <DropdownMenuItem onSelect={signOut}><LogOut className="mr-2 h-4 w-4" />{t("auth.signout")}</DropdownMenuItem>
                ) : (
                  <DropdownMenuItem onSelect={() => navigate({ to: "/auth" })}><LogIn className="mr-2 h-4 w-4" />Se connecter / S'inscrire</DropdownMenuItem>
                )}
              </DropdownMenuContent>
            </DropdownMenu>
          </div>
        </header>
        <main className="mx-auto w-full max-w-[1480px] p-4 md:p-7">{children}</main>
      </div>
    </div>
  );
}
