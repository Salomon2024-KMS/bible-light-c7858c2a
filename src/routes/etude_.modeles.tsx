import { useState } from "react";
import { createFileRoute, Link, useNavigate } from "@tanstack/react-router";
import { useQuery } from "@tanstack/react-query";
import { CalendarDays, Sparkles } from "lucide-react";
import { toast } from "sonner";
import { AppScreen } from "@/components/layout/AppScreen";
import { meta } from "@/components/layout/SignInGate";
import { useI18n } from "@/i18n/I18nProvider";
import { booksQuery } from "@/lib/bible";
import { savePlan } from "@/lib/reading-plans";
import { CustomPlan } from "@/components/plan/CustomPlan";
import { ReminderSettings } from "@/components/plan/ReadingReminder";
import { MyPlans } from "@/components/plan/MyPlans";
import { TEMPLATES, buildTemplate, type TemplateId } from "@/lib/plan-templates";

export const Route = createFileRoute("/etude_/modeles")({
  staticData: { sitemap: true },
  head: () => meta("La Bible en un an — Plans de lecture", "Lisez la Bible en un an avec un plan quotidien gratuit, ainsi que des plans pour le Nouveau Testament, les Psaumes, les Proverbes et des parcours thématiques."),
  component: TemplatesPage,
});

function TemplatesPage() {
  const { t, locale } = useI18n();
  const { data: books } = useQuery(booksQuery);
  const navigate = useNavigate();
  const [busy, setBusy] = useState<TemplateId | null>(null);

  const start = async (id: TemplateId, title: string) => {
    if (!books) return;
    setBusy(id);
    try {
      const planId = await savePlan(title, null, buildTemplate(id, books, locale === "fr"));
      toast.success(t("track.saved"));
      await navigate({ to: "/etude/plans/$id", params: { id: planId } });
    } catch (e) {
      toast.error((e as Error).message);
      setBusy(null);
    }
  };

  return (
    <AppScreen title={t("tpl.page")} subtitle={t("tpl.page.hint")}>
      <p className="text-sm text-muted-foreground">{t("tpl.intro")}</p>
      <ReminderSettings />
      <>
        <MyPlans />
        {(["classic", "theme"] as const).map((g) => (
          <section key={g} className="space-y-3">
            <h2 className="text-xs font-semibold uppercase tracking-widest text-muted-foreground">{t(g === "classic" ? "tpl.classic" : "tpl.themes")}</h2>
            {TEMPLATES.filter((x) => x.group === g).map((x) => (
              <div key={x.id} className="card-premium flex items-center gap-3 p-4">
                <CalendarDays className="h-5 w-5 shrink-0 text-gold" />
                <div className="min-w-0 flex-1">
                  <p className="font-semibold">{t(x.title)}</p>
                  <p className="text-xs text-muted-foreground">{t(x.hint)}</p>
                </div>
                <button type="button" disabled={!books || busy !== null} onClick={() => start(x.id, t(x.title))} className="rounded-full bg-primary px-4 py-1.5 text-xs text-primary-foreground disabled:opacity-50">
                  {busy === x.id ? t("common.loading") : t("tpl.start")}
                </button>
              </div>
            ))}
          </section>
        ))}
        {books ? <CustomPlan books={books} /> : null}
        <Link to="/etude/plan" className="card-premium flex items-center gap-3 p-4 hover:border-gold">
          <Sparkles className="h-5 w-5 text-gold" />
          <span className="text-sm font-semibold">{t("tpl.ai")}</span>
        </Link>
      </>
    </AppScreen>
  );
}
