import { Link, createFileRoute, useNavigate } from "@tanstack/react-router";
import { useQueryClient } from "@tanstack/react-query";
import { BarChart3, BookOpen, Brain, CalendarCheck, HandHeart, HelpCircle, Home, LogIn, LogOut, NotebookPen, Settings, ShieldCheck, Sparkles } from "lucide-react";
import { DashboardShell } from "@/components/layout/DashboardShell";
import { UserAvatar } from "@/components/profile/UserAvatar";
import { TranslationPrefs } from "@/components/profile/TranslationPrefs";
import { ReminderSettings } from "@/components/plan/ReadingReminder";
import { AccountData } from "@/components/account/AccountData";
import { Button } from "@/components/ui/button";
import { Switch } from "@/components/ui/switch";
import { setAiLauncherEnabled, useAiLauncherEnabled } from "@/lib/ai-launcher-pref";
import { useAuth } from "@/hooks/useAuth";
import { useI18n } from "@/i18n/I18nProvider";
import { locales, type LocaleCode } from "@/i18n/locales";
import { supabase } from "@/integrations/supabase/client";

export const Route = createFileRoute("/parametres")({
  staticData: { sitemap: false },
  head: () => ({
    meta: [
      { title: "Paramètres du compte — Bible Light" },
      {
        name: "description",
        content: "Gérez votre compte, votre langue, vos versions bibliques, vos rappels et vos données personnelles sur Bible Light.",
      },
      { property: "og:title", content: "Paramètres du compte — Bible Light" },
      { property: "og:type", content: "website" },
      { name: "twitter:card", content: "summary" },
      {
        property: "og:description",
        content: "Compte, langue, versions bibliques, rappels et confidentialité sur Bible Light.",
      },
    ],
  }),
  component: AccountSettingsPage,
});

function AccountSettingsPage() {
  const { t, locale, setLocale } = useI18n();
  const { user } = useAuth();
  const navigate = useNavigate();
  const queryClient = useQueryClient();
  const aiBubble = useAiLauncherEnabled();
  const avatarSrc = (user?.user_metadata?.["avatar_url"] || user?.user_metadata?.["picture"]) as string | undefined;
  const displayName = String(user?.user_metadata?.["display_name"] || user?.email || t("profile.title"));

  const signOut = async () => {
    await queryClient.cancelQueries();
    queryClient.clear();
    await supabase.auth.signOut();
    navigate({ to: "/auth", replace: true });
  };

  return (
    <DashboardShell
      eyebrow={t("dash.personal_space")}
      title={t("profile.subtitle")}
      userLabel={displayName}
      roleLabel={user ? t("dash.member") : t("dash.guest")}
      groups={[
        {
          label: t("dash.pilotage"),
          items: [
            { key: "overview", label: t("dash.overview"), icon: Home, to: "/profil" },
            { key: "stats", label: t("stats.title"), icon: BarChart3, to: "/statistiques" },
          ],
        },
        {
          label: t("nav.study"),
          items: [
            { key: "bible", label: t("nav.bible"), icon: BookOpen, to: "/bible" },
            { key: "plans", label: t("study.plans"), icon: CalendarCheck, to: "/etude" },
            { key: "journal", label: t("journal.title"), icon: NotebookPen, to: "/journal" },
            { key: "prayers", label: t("prayer.title"), icon: HandHeart, to: "/prieres" },
            { key: "memory", label: t("study.memorize"), icon: Brain, to: "/memoriser" },
            { key: "ai", label: t("ai.title"), icon: Sparkles, to: "/ia" },
          ],
        },
        {
          label: t("dash.account"),
          items: [
            { key: "settings", label: t("profile.subtitle"), icon: Settings, active: true, to: "/parametres" },
            { key: "help", label: t("help.link"), icon: HelpCircle, to: "/aide" },
          ],
        },
      ]}
    >
      <div className="grid gap-4 xl:grid-cols-2">
        <section className="dashboard-panel space-y-4">
          <p className="text-xs font-semibold uppercase tracking-[0.18em] text-muted-foreground">
            {t("profile.account.section")}
          </p>
          <div className="flex items-center gap-3.5">
            <UserAvatar src={avatarSrc} size="md" />
            <div className="min-w-0 flex-1">
              <p className="truncate font-semibold text-foreground">{displayName}</p>
              <p className="truncate text-xs text-muted-foreground">
                {user?.email ?? t("dash.guest")}
              </p>
            </div>
          </div>
          {user ? (
            <Button type="button" variant="outline" onClick={signOut} className="w-full sm:w-auto">
              <LogOut className="h-4 w-4" />
              {t("auth.signout")}
            </Button>
          ) : (
            <div className="space-y-3">
              <p className="text-sm text-muted-foreground">{t("profile.account.guest_desc")}</p>
              <Button asChild className="w-full sm:w-auto">
                <Link to="/auth">
                  <LogIn className="h-4 w-4" />
                  {t("profile.guest.cta")}
                </Link>
              </Button>
            </div>
          )}
        </section>

        <section className="dashboard-panel">
          <p className="text-xs font-semibold uppercase tracking-[0.18em] text-muted-foreground">
            {t("profile.language")}
          </p>
          <div className="mt-3 flex flex-wrap gap-2">
            {locales.map((l) => (
              <button
                key={l.code}
                type="button"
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

        <section className="dashboard-panel">
          <p className="text-xs font-semibold uppercase tracking-[0.18em] text-muted-foreground">
            {t("settings.ai.title")}
          </p>
          <div className="mt-3 grid grid-cols-[minmax(0,1fr)_auto] items-center gap-3">
            <label htmlFor="ai-bubble" className="min-w-0">
              <span className="block text-sm font-semibold text-foreground">{t("settings.ai.bubble")}</span>
              <span className="block text-xs text-muted-foreground">{t("settings.ai.bubbleHint")}</span>
            </label>
            <Switch id="ai-bubble" checked={aiBubble} onCheckedChange={setAiLauncherEnabled} />
          </div>
        </section>

        <TranslationPrefs />
        <ReminderSettings />

        {user ? (
          <AccountData />
        ) : (
          <section className="card-premium space-y-2 p-5">
            <p className="text-xs font-semibold uppercase tracking-[0.18em] text-muted-foreground">
              {t("acc.title")}
            </p>
            <Link to="/confidentialite" className="flex w-full items-center gap-2 rounded-xl bg-secondary px-3 py-2.5 text-sm">
              <ShieldCheck className="h-4 w-4" /> {t("acc.privacy")}
            </Link>
          </section>
        )}

        <Link to="/a-propos" className="card-premium flex items-center justify-between p-5 text-sm font-semibold">
          <span>{t("about.title")}</span>
          <span aria-hidden="true">→</span>
        </Link>

        <Link to="/aide" className="card-premium flex items-center justify-between p-5 text-sm font-semibold">
          <span>{t("help.link")}</span>
          <span aria-hidden="true">→</span>
        </Link>
      </div>
    </DashboardShell>
  );
}