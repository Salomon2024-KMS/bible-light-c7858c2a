import { Link } from "@tanstack/react-router";
import { useQuery } from "@tanstack/react-query";
import { PlayCircle } from "lucide-react";
import { useAuth } from "@/hooks/useAuth";
import { useI18n } from "@/i18n/I18nProvider";
import { booksQuery } from "@/lib/bible";
import { firstRef, listPlans, nextDay } from "@/lib/reading-plans";

/** List of the reader's tracked plans with progress and a one-tap "resume". */
export function MyPlans() {
  const { t } = useI18n();
  const { user } = useAuth();
  const { data: books } = useQuery(booksQuery);
  const { data } = useQuery({ queryKey: ["reading-plans", user?.id], queryFn: listPlans });
  if (!data?.length) return null;
  return (
    <section className="space-y-3">
      <h2 className="text-xs font-semibold uppercase tracking-widest text-muted-foreground">{t("track.mine")}</h2>
      {data.map((p) => {
        const done = p.completed.length;
        const total = p.days.length;
        const nd = nextDay(p);
        const ref = nd ? firstRef(nd.passages, books) : null;
        return (
          <div key={p.id} className="card-premium space-y-2 p-4">
            <Link to="/etude/plans/$id" params={{ id: p.id }} className="block font-semibold hover:text-gold">{p.title}</Link>
            <div className="h-1.5 overflow-hidden rounded-full bg-secondary">
              <div className="h-full bg-gold" style={{ width: `${total ? (done / total) * 100 : 0}%` }} />
            </div>
            <p className="text-xs text-muted-foreground">{done}/{total} {t("track.daysdone")}</p>
            {nd ? (
              <div className="flex flex-wrap items-center gap-2 text-sm">
                <span>{t("track.next")} {nd.day} — {nd.passages}</span>
                {ref ? (
                  <Link to="/bible" search={{ b: ref.book, c: ref.chapter, v: ref.verse }} className="inline-flex items-center gap-1 rounded-full bg-primary px-3 py-1 text-xs text-primary-foreground">
                    <PlayCircle className="h-3.5 w-3.5" /> {t("track.resume")}
                  </Link>
                ) : null}
              </div>
            ) : (
              <p className="text-sm text-gold">{t("track.finished")}</p>
            )}
          </div>
        );
      })}
    </section>
  );
}
