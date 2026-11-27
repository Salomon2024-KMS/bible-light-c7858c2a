import { Link, createFileRoute, useNavigate } from "@tanstack/react-router";
import { supabase } from "@/integrations/supabase/client";
import { BarChart3, BookOpen, Brain, CalendarCheck, FileText, HandHeart, HelpCircle, Home, Moon, NotebookPen, Settings, Shield, Sparkles, Sun } from "lucide-react";
import { useAuth } from "@/hooks/useAuth";
import { useStaffRole } from "@/hooks/useStaffRole";
import { DashboardShell } from "@/components/layout/DashboardShell";
import { UserDashboard } from "@/components/profile/UserDashboard";
import { TranslationPrefs } from "@/components/profile/TranslationPrefs";
import { useI18n } from "@/i18n/I18nProvider";
import { locales, type LocaleCode } from "@/i18n/locales";
import { useTheme } from "@/components/theme/ThemeProvider";
import { ReminderSettings } from "@/components/plan/ReadingReminder";
import { AccountData } from "@/components/account/AccountData";
import { PremiumOfferCard } from "@/components/premium/PremiumOfferCard";
import { AppInstallCard } from "@/components/layout/AppInstallCard";
import { ReplayGuideButton } from "@/components/layout/FirstLaunchGuide";

export type ProfileTab = "overview" | "settings";

export const Route = createFileRoute("/profil")({
  staticData: { sitemap: false },
  validateSearch: (search: Record<string, unknown>): { tab?: ProfileTab } => {
    const raw = search["tab"];
    return raw === "settings" || raw === "overview" ? { tab: raw } : {};
  },
  head: () => ({
    meta: [
      { title: "Profil — Bible Light" },
      {
        name: "description",
        content: "Choisissez votre langue, votre apparence et gérez votre compte Bible Light.",
      },
      { property: "og:title", content: "Profil — Bible Light" },
      { property: "og:type", content: "website" },
      { name: "twitter:card", content: "summary" },
      {
        property: "og:description",
        content: "Langue, apparence et compte : vos préférences Bible Light.",
      },
    ],
  }),
  component: ProfilePage,
});

function ProfilePage() {
  const { t, locale, setLocale } = useI18n();
  const { theme, setTheme } = useTheme();
  const { user } = useAuth();
  const navigate = useNavigate();
  const { tab } = Route.useSearch();
  const activeTab: ProfileTab = tab === "settings" ? "settings" : "overview";
  const openTab = (next: ProfileTab) => navigate({ to: "/profil", search: { tab: next }, replace: true });

  return (
    <DashboardShell eyebrow={t("dash.personal_space")} title={activeTab === "settings" ? t("profile.subtitle") : t("dash.overview")} userLabel={user?.user_metadata?.["display_name"] || user?.email || t("profile.title")} roleLabel={user ? t("dash.member") : t("dash.guest")} groups={[
      { label: t("dash.pilotage"), items: [{ key: "overview", label: t("dash.overview"), icon: Home, active: activeTab === "overview", onClick: () => openTab("overview") }, { key: "stats", label: t("stats.title"), icon: BarChart3, to: "/statistiques" }] },
      { label: t("nav.study"), items: [{ key: "bible", label: t("nav.bible"), icon: BookOpen, to: "/bible" }, { key: "plans", label: t("study.plans"), icon: CalendarCheck, to: "/etude" }, { key: "journal", label: t("journal.title"), icon: NotebookPen, to: "/journal" }, { key: "prayers", label: t("prayer.title"), icon: HandHeart, to: "/prieres" }, { key: "memory", label: t("study.memorize"), icon: Brain, to: "/memoriser" }, { key: "ai", label: t("ai.title"), icon: Sparkles, to: "/ia" }] },
      { label: t("dash.account"), items: [{ key: "settings", label: t("profile.subtitle"), icon: Settings, active: activeTab === "settings", onClick: () => openTab("settings") }, { key: "docs", label: t("docs.link"), icon: FileText, to: "/documents" }, { key: "help", label: t("help.link"), icon: HelpCircle, to: "/aide" }] },
    ]}>
      <div className="mb-5 flex flex-wrap items-center justify-between gap-3">
        <div role="tablist" aria-label={t("dash.personal_space")} className="inline-flex rounded-xl border border-border bg-card p-1">
          <button type="button" role="tab" aria-selected={activeTab === "overview"} onClick={() => openTab("overview")} className={`rounded-lg px-4 py-2 text-sm font-medium transition-colors ${activeTab === "overview" ? "bg-primary text-primary-foreground" : "text-muted-foreground hover:text-foreground"}`}>
            {t("dash.overview")}
          </button>
          <button type="button" role="tab" aria-selected={activeTab === "settings"} onClick={() => openTab("settings")} className={`rounded-lg px-4 py-2 text-sm font-medium transition-colors ${activeTab === "settings" ? "bg-primary text-primary-foreground" : "text-muted-foreground hover:text-foreground"}`}>
            {t("profile.subtitle")}
          </button>
        </div>
        <AdminLink />
      </div>
      {activeTab === "overview" ? <UserDashboard /> : (
      <div className="grid gap-4 xl:grid-cols-2">
      <section className="dashboard-panel">
        <p className="text-xs font-semibold uppercase tracking-[0.18em] text-muted-foreground">
          {t("profile.language")}
        </p>
        <div className="mt-3 flex flex-wrap gap-2">
          {locales.map((l) => (
            <button
              key={l.code}
              onClick={() => setLocale(l.code as LocaleCode)}
              className={`rounded-full px-3.5 py-2 text-sm transition-colors ${
                locale === l.code
                  ? "bg-primary text-primary-foreground"
                  : "bg-secondary text-secondary-foreground"
              }`}
            >
              {l.label}
            </button>
          ))}
        </div>
      </section>

      <PremiumOfferCard />
      <AppInstallCard />
      <ReplayGuideButton />
      <TranslationPrefs />
      <ReminderSettings />

      <section className="dashboard-panel">
        <p className="text-xs font-semibold uppercase tracking-[0.18em] text-muted-foreground">
          {t("profile.theme")}
        </p>
        <div className="mt-3 grid grid-cols-2 gap-2">
          <button
            onClick={() => setTheme("light")}
            className={`flex items-center justify-center gap-2 rounded-xl px-3 py-2.5 text-sm transition-colors ${
              theme === "light"
                ? "bg-primary text-primary-foreground"
                : "bg-secondary text-secondary-foreground"
            }`}
          >
            <Sun className="h-4 w-4 shrink-0" strokeWidth={1.8} />
            {t("profile.theme.light")}
          </button>
          <button
            onClick={() => setTheme("dark")}
            className={`flex items-center justify-center gap-2 rounded-xl px-3 py-2.5 text-sm transition-colors ${
              theme === "dark"
                ? "bg-primary text-primary-foreground"
                : "bg-secondary text-secondary-foreground"
            }`}
          >
            <Moon className="h-4 w-4 shrink-0" strokeWidth={1.8} />
            {t("profile.theme.dark")}
          </button>
        </div>
      </section>

      <AccountData />
      {user ? (
        <button type="button" onClick={async () => { await supabase.auth.signOut(); navigate({ to: "/auth", replace: true }); }} className="card-premium block p-5 text-left text-sm font-semibold">Se déconnecter ({user.email}) →</button>
      ) : (
        <Link to="/auth" className="card-premium block p-5 text-sm font-semibold">Se connecter / S'inscrire →</Link>
      )}
      <Link to="/documents" className="card-premium block p-5 text-sm font-semibold">{t("docs.link")} →</Link>
      <Link to="/aide" className="card-premium block p-5 text-sm font-semibold">{t("help.link")} →</Link>
      </div>
      )}
    </DashboardShell>
  );
}

/** Direct link to admin dashboard for staff accounts without locking them out of their own profile. */
function AdminLink() {
  const { t } = useI18n();
  const staff = useStaffRole();
  if (!staff.isStaff) return null;
  return (
    <Link to="/admin" className="inline-flex items-center gap-2 rounded-xl border border-border bg-card px-4 py-2 text-sm font-semibold text-foreground transition-colors hover:bg-accent">
      <Shield className="h-4 w-4 text-gold" strokeWidth={1.8} />
      {t("dash.management")} →
    </Link>
  );
}
