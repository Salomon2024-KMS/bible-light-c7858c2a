import { Link, createFileRoute, redirect } from "@tanstack/react-router";
import { BarChart3, BookOpen, Brain, CalendarCheck, HandHeart, HelpCircle, Home, LogIn, NotebookPen, Settings, Shield, Sparkles } from "lucide-react";
import { useAuth } from "@/hooks/useAuth";
import { useStaffRole } from "@/hooks/useStaffRole";
import { DashboardShell } from "@/components/layout/DashboardShell";
import { UserDashboard } from "@/components/profile/UserDashboard";
import { UserAvatar } from "@/components/profile/UserAvatar";
import { Button } from "@/components/ui/button";
import { useI18n } from "@/i18n/I18nProvider";

export type ProfileTab = "overview" | "settings";

export const Route = createFileRoute("/profil")({
  staticData: { sitemap: false },
  validateSearch: (search: Record<string, unknown>): { tab?: ProfileTab } => {
    const raw = search["tab"];
    return raw === "settings" || raw === "overview" ? { tab: raw } : {};
  },
  beforeLoad: ({ search }) => {
    if (search.tab === "settings") {
      throw redirect({ to: "/parametres", replace: true });
    }
  },
  head: () => ({
    meta: [
      { title: "Profil — Bible Light" },
      {
        name: "description",
        content: "Retrouvez votre tableau de bord personnel, votre progression de lecture et votre espace Bible Light.",
      },
      { property: "og:title", content: "Profil — Bible Light" },
      { property: "og:type", content: "website" },
      { name: "twitter:card", content: "summary" },
      {
        property: "og:description",
        content: "Votre tableau de bord personnel et votre progression biblique sur Bible Light.",
      },
    ],
  }),
  component: ProfilePage,
});

function ProfilePage() {
  const { t } = useI18n();
  const { user, ready } = useAuth();

  if (!ready) {
    return (
      <main className="grid min-h-[70dvh] place-items-center px-4 pb-24">
        <p className="text-sm text-muted-foreground">{t("common.loading")}</p>
      </main>
    );
  }

  if (!user) {
    return (
      <main className="mx-auto flex min-h-[calc(100dvh-5rem)] max-w-lg flex-col px-4 pb-28 pt-5">
        <header className="flex items-center justify-between">
          <h1 className="font-display text-2xl font-semibold">{t("profile.title")}</h1>
          <Button asChild variant="ghost" size="icon" aria-label={t("profile.subtitle")}>
            <Link to="/parametres">
              <Settings className="h-5 w-5" />
            </Link>
          </Button>
        </header>
        <section className="my-auto flex flex-col items-center py-12 text-center">
          <UserAvatar size="lg" />
          <h2 className="mt-6 font-display text-2xl font-semibold text-foreground">
            {t("profile.guest.title")}
          </h2>
          <p className="mt-3 max-w-sm text-sm leading-relaxed text-muted-foreground">
            {t("profile.guest.desc")}
          </p>
          <Button asChild size="lg" className="mt-8 w-full max-w-xs rounded-xl font-semibold">
            <Link to="/auth">
              <LogIn className="h-4 w-4" />
              {t("profile.guest.cta")}
            </Link>
          </Button>
          <Button asChild variant="ghost" className="mt-3 text-muted-foreground">
            <Link to="/parametres">
              <Settings className="h-4 w-4" />
              {t("profile.subtitle")}
            </Link>
          </Button>
        </section>
      </main>
    );
  }

  return (
    <DashboardShell eyebrow={t("dash.personal_space")} title={t("dash.overview")} userLabel={String(user.user_metadata?.["display_name"] || user.email || t("profile.title"))} roleLabel={t("dash.member")} groups={[
      { label: t("dash.pilotage"), items: [{ key: "overview", label: t("dash.overview"), icon: Home, active: true, to: "/profil" }, { key: "stats", label: t("stats.title"), icon: BarChart3, to: "/statistiques" }] },
      { label: t("nav.study"), items: [{ key: "bible", label: t("nav.bible"), icon: BookOpen, to: "/bible" }, { key: "plans", label: t("study.plans"), icon: CalendarCheck, to: "/etude" }, { key: "journal", label: t("journal.title"), icon: NotebookPen, to: "/journal" }, { key: "prayers", label: t("prayer.title"), icon: HandHeart, to: "/prieres" }, { key: "memory", label: t("study.memorize"), icon: Brain, to: "/memoriser" }, { key: "ai", label: t("ai.title"), icon: Sparkles, to: "/ia" }] },
      { label: t("dash.account"), items: [{ key: "settings", label: t("profile.subtitle"), icon: Settings, to: "/parametres" }, { key: "help", label: t("help.link"), icon: HelpCircle, to: "/aide" }] },
    ]}>
      <AdminLink />
      <UserDashboard />
    </DashboardShell>
  );
}

/** Direct link to admin dashboard for staff accounts without locking them out of their own profile. */
function AdminLink() {
  const { t } = useI18n();
  const staff = useStaffRole();
  if (!staff.isStaff) return null;
  return (
    <div className="mb-5 flex justify-end">
      <Link to="/admin" className="inline-flex items-center gap-2 rounded-xl border border-border bg-card px-4 py-2 text-sm font-semibold text-foreground transition-colors hover:bg-accent">
        <Shield className="h-4 w-4 text-gold" strokeWidth={1.8} />
        {t("dash.management")} →
      </Link>
    </div>
  );
}
