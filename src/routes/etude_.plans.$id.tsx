import { createFileRoute, Link, useNavigate } from "@tanstack/react-router";
import { useQuery, useQueryClient } from "@tanstack/react-query";
import { BookOpen, Check, MessageSquare, PlayCircle, Trash2 } from "lucide-react";
import { toast } from "sonner";
import { AppScreen } from "@/components/layout/AppScreen";
import { PageLoader } from "@/components/layout/PageLoader";
import { useAuth } from "@/hooks/useAuth";
import { useI18n } from "@/i18n/I18nProvider";
import { booksQuery } from "@/lib/bible";
import { deletePlan, firstRef, listPlans, nextDay, setCompleted, type ReadingPlan } from "@/lib/reading-plans";

export const Route = createFileRoute("/etude_/plans/$id")({
  staticData: { sitemap: false },
  ssr: false,
  head: () => ({
    meta: [
      { title: "Suivi du plan de lecture — Bible Light" },
      { name: "description", content: "Cochez les jours terminés et reprenez votre plan là où vous vous êtes arrêté." },
      { property: "og:title", content: "Suivi du plan de lecture — Bible Light" },
      { property: "og:description", content: "Progression jour par jour de votre plan de lecture biblique." },
      { property: "og:type", content: "website" },
      { name: "twitter:card", content: "summary" },
    ],
  }),
  component: PlanDetail,
});

function PlanDetail() {
  const { id } = Route.useParams();
  const { t } = useI18n();
  const { user, ready } = useAuth();
  const qc = useQueryClient();
  const navigate = useNavigate();
  const key = ["reading-plans", user?.id];
  const { data, isLoading } = useQuery({ queryKey: key, queryFn: listPlans, enabled: ready });
  const { data: books } = useQuery(booksQuery);
  const plan = data?.find((p) => p.id === id);

  if (!ready || isLoading) return <AppScreen title={t("plan.title")}><PageLoader /></AppScreen>;
  if (!plan) return <AppScreen title={t("plan.title")}><p className="text-sm">{t("track.notfound")}</p></AppScreen>;

  const toggle = async (day: number) => {
    const next = plan.completed.includes(day) ? plan.completed.filter((d) => d !== day) : [...plan.completed, day];
    qc.setQueryData<ReadingPlan[]>(key, (old) => old?.map((p) => (p.id === id ? { ...p, completed: next } : p)));
    try {
      await setCompleted(id, next);
    } catch (e) {
      toast.error((e as Error).message);
      void qc.invalidateQueries({ queryKey: key });
    }
  };
  const nd = nextDay(plan);
  const ndRef = nd ? firstRef(nd.passages, books) : null;
  const pct = Math.round((plan.completed.length / Math.max(plan.days.length, 1)) * 100);

  return (
    <AppScreen title={plan.title} subtitle={`${plan.completed.length}/${plan.days.length} ${t("track.daysdone")} · ${pct}%`}>
      <div className="h-2 overflow-hidden rounded-full bg-secondary">
        <div className="h-full bg-gold transition-all" style={{ width: `${pct}%` }} />
      </div>
      {nd ? (
        <div className="card-premium surface-dawn space-y-2 p-4">
          <p className="text-xs uppercase tracking-widest text-muted-foreground">{t("track.next")} {nd.day}</p>
          <p className="font-display text-lg">{nd.passages}</p>
          {nd.theme ? <p className="text-sm text-muted-foreground">{nd.theme}</p> : null}
          <div className="flex flex-wrap gap-2">
            {ndRef ? (
              <Link to="/bible" search={{ b: ndRef.book, c: ndRef.chapter, v: ndRef.verse }} className="inline-flex items-center gap-1 rounded-full bg-primary px-4 py-2 text-sm text-primary-foreground">
                <PlayCircle className="h-4 w-4" /> {t("track.resume")}
              </Link>
            ) : null}
            <button onClick={() => void toggle(nd.day)} className="inline-flex items-center gap-1 rounded-full bg-secondary px-4 py-2 text-sm">
              <Check className="h-4 w-4" /> {t("track.markdone")}
            </button>
          </div>
        </div>
      ) : (
        <p className="card-premium p-4 text-gold">{t("track.finished")}</p>
      )}
      <ul className="space-y-2">
        {plan.days.map((d) => {
          const done = plan.completed.includes(d.day);
          const ref = firstRef(d.passages, books);
          return (
            <li key={d.day} className={`card-premium flex items-start gap-3 p-3 ${done ? "opacity-60" : ""}`}>
              <button
                onClick={() => void toggle(d.day)}
                aria-label={t("track.markdone")}
                aria-pressed={done}
                className={`mt-0.5 grid h-6 w-6 shrink-0 place-items-center rounded-full border ${done ? "border-gold bg-gold text-primary-foreground" : "border-border"}`}
              >
                {done ? <Check className="h-3.5 w-3.5" /> : null}
              </button>
              <div className="min-w-0 flex-1">
                <p className={`text-sm font-semibold ${done ? "line-through" : ""}`}>{t("track.day")} {d.day} — {d.passages}</p>
                {d.theme ? <p className="text-xs text-muted-foreground">{d.theme}</p> : null}
              </div>
              {ref ? (
                <Link to="/bible" search={{ b: ref.book, c: ref.chapter, v: ref.verse }} aria-label={t("track.read")} className="text-muted-foreground hover:text-gold">
                  <BookOpen className="h-4 w-4" />
                </Link>
              ) : null}
            </li>
          );
        })}
      </ul>
      <div className="flex flex-wrap gap-4 text-sm">
        {plan.thread_id ? (
          <Link to="/ia/$threadId" params={{ threadId: plan.thread_id }} className="inline-flex items-center gap-1 text-gold">
            <MessageSquare className="h-4 w-4" /> {t("track.conversation")}
          </Link>
        ) : null}
        <button
          onClick={async () => {
            if (!confirm(t("track.confirmdelete"))) return;
            await deletePlan(id);
            void qc.invalidateQueries({ queryKey: key });
            await navigate({ to: "/etude/plan" });
          }}
          className="inline-flex items-center gap-1 text-destructive"
        >
          <Trash2 className="h-4 w-4" /> {t("track.delete")}
        </button>
      </div>
    </AppScreen>
  );
}
