import { MyPlans } from "@/components/plan/MyPlans";
import { useState } from "react";
import { createFileRoute, Link, useNavigate } from "@tanstack/react-router";
import { toast } from "sonner";
import { CalendarCheck } from "lucide-react";
import { AppScreen } from "@/components/layout/AppScreen";
import { useAuth } from "@/hooks/useAuth";
import { useI18n } from "@/i18n/I18nProvider";
import { createThread } from "@/lib/ai-threads";

export const Route = createFileRoute("/etude_/plan")({
  staticData: { sitemap: false },
  head: () => ({
    meta: [
      { title: "Plan de lecture personnalisé — Bible Light" },
      { name: "description", content: "Décrivez vos objectifs et votre disponibilité : l'IA crée votre plan de lecture biblique." },
      { property: "og:title", content: "Plan de lecture personnalisé — Bible Light" },
      { property: "og:description", content: "Un plan de lecture biblique sur mesure, fondé sur les vrais textes." },
      { property: "og:type", content: "website" },
      { name: "twitter:card", content: "summary" },
    ],
  }),
  component: PlanPage,
});

const field = "w-full rounded-xl border border-border bg-background px-3 py-2 text-sm outline-none focus:border-gold";

function PlanPage() {
  const { t } = useI18n();
  const { user } = useAuth();
  const navigate = useNavigate();
  const [goals, setGoals] = useState("");
  const [days, setDays] = useState(30);
  const [minutes, setMinutes] = useState(15);
  const [perWeek, setPerWeek] = useState(7);
  const [level, setLevel] = useState<"beginner" | "inter" | "advanced">("beginner");
  const [busy, setBusy] = useState(false);

  const submit = async () => {
    if (!user) return navigate({ to: "/auth" });
    setBusy(true);
    try {
      const threadId = await createThread();
      const q = `${t("plan.prompt")}\n\n- ${t("plan.goals")} : ${goals.trim()}\n- ${t("plan.days")} : ${days}\n- ${t("plan.minutes")} : ${minutes}\n- ${t("plan.perweek")} : ${perWeek}\n- ${t("plan.level")} : ${t(`plan.level.${level}`)}`;
      await navigate({ to: "/ia/$threadId", params: { threadId }, search: { q } });
    } catch (e) {
      toast.error((e as Error).message);
      setBusy(false);
    }
  };

  return (
    <AppScreen title={t("plan.title")} subtitle={t("plan.subtitle")}>
      <form
        className="card-premium space-y-4 p-5"
        onSubmit={(e) => {
          e.preventDefault();
          void submit();
        }}
      >
        <label className="block space-y-1 text-sm font-semibold">
          {t("plan.goals")}
          <textarea required rows={4} maxLength={1000} value={goals} onChange={(e) => setGoals(e.target.value)} placeholder={t("plan.goals.ph")} className={`${field} font-normal`} />
        </label>
        <div className="grid grid-cols-2 gap-3">
          <label className="block space-y-1 text-xs text-muted-foreground">
            {t("plan.days")}
            <select value={days} onChange={(e) => setDays(+e.target.value)} className={field}>
              {[7, 14, 21, 30, 60, 90, 180, 365].map((n) => <option key={n} value={n}>{n}</option>)}
            </select>
          </label>
          <label className="block space-y-1 text-xs text-muted-foreground">
            {t("plan.minutes")}
            <select value={minutes} onChange={(e) => setMinutes(+e.target.value)} className={field}>
              {[5, 10, 15, 20, 30, 45, 60].map((n) => <option key={n} value={n}>{n}</option>)}
            </select>
          </label>
          <label className="block space-y-1 text-xs text-muted-foreground">
            {t("plan.perweek")}
            <select value={perWeek} onChange={(e) => setPerWeek(+e.target.value)} className={field}>
              {[3, 4, 5, 6, 7].map((n) => <option key={n} value={n}>{n}</option>)}
            </select>
          </label>
          <label className="block space-y-1 text-xs text-muted-foreground">
            {t("plan.level")}
            <select value={level} onChange={(e) => setLevel(e.target.value as typeof level)} className={field}>
              <option value="beginner">{t("plan.level.beginner")}</option>
              <option value="inter">{t("plan.level.inter")}</option>
              <option value="advanced">{t("plan.level.advanced")}</option>
            </select>
          </label>
        </div>
        <button type="submit" disabled={busy || !goals.trim()} className="inline-flex items-center gap-2 rounded-full bg-primary px-5 py-2.5 text-sm text-primary-foreground disabled:opacity-40">
          <CalendarCheck className="h-4 w-4" /> {t("plan.create")}
        </button>
        <p className="text-[11px] text-muted-foreground">{t("ai.disclaimer")}</p>
      </form>
      <MyPlans />
    </AppScreen>
  );
}
