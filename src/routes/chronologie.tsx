import { createFileRoute, Link } from "@tanstack/react-router";
import { useQuery } from "@tanstack/react-query";
import { useMemo, useState } from "react";
import { AppScreen } from "@/components/layout/AppScreen";
import { useI18n } from "@/i18n/I18nProvider";
import { booksQuery, DEFAULT_TR, refLabel } from "@/lib/bible";
import { eventsQuery, formatYear } from "@/lib/encyclo";

export const Route = createFileRoute("/chronologie")({
  staticData: { sitemap: true },
  head: () => ({
    meta: [
      { title: "Chronologie biblique interactive — Bible Light" },
      { name: "description", content: "450 événements bibliques, de la Création aux Actes des apôtres, reliés à leurs passages." },
      { property: "og:title", content: "Chronologie biblique interactive — Bible Light" },
      { property: "og:description", content: "Une frise interactive de l'Ancien au Nouveau Testament." },
      { property: "og:type", content: "website" },
      { name: "twitter:card", content: "summary" },
    ],
  }),
  component: TimelinePage,
});

function TimelinePage() {
  const { t, locale } = useI18n();
  const books = useQuery(booksQuery).data;
  const { data } = useQuery(eventsQuery);
  const [filter, setFilter] = useState<"all" | "ot" | "nt">("all");
  const [open, setOpen] = useState<number | null>(null);
  const events = useMemo(
    () => (data ?? []).filter((e) => filter === "all" || (filter === "ot" ? (e.book ?? 0) <= 39 : (e.book ?? 0) >= 40)),
    [data, filter],
  );
  const groups = useMemo(() => {
    const m = new Map<string, typeof events>();
    events.forEach((e) => {
      const y = e.start_year ?? 0;
      const key = y < 0 ? `${Math.ceil(Math.abs(y) / 500) * 500}` : "nt";
      m.set(key, [...(m.get(key) ?? []), e]);
    });
    return [...m.entries()];
  }, [events]);

  return (
    <AppScreen title={t("timeline.title")} subtitle={t("timeline.subtitle")}>
      <div className="flex gap-2">
        {(["all", "ot", "nt"] as const).map((k) => (
          <button key={k} onClick={() => setFilter(k)} className={`rounded-full px-3 py-1.5 text-sm ${filter === k ? "bg-primary text-primary-foreground" : "border border-border"}`}>
            {t(`timeline.${k}`)}
          </button>
        ))}
      </div>
      <p className="text-xs text-muted-foreground">{t("timeline.note")}</p>
      {groups.map(([k, list]) => (
        <section key={k}>
          <h2 className="sticky top-0 z-10 bg-background/90 py-1 font-display text-xl text-gold backdrop-blur">
            {k === "nt" ? t("timeline.nt") : `${Number(k)} – ${Number(k) - 500} ${t("timeline.bc")}`}
          </h2>
          <ol className="ml-2 space-y-1 border-l border-gold/50">
            {list.map((e) => (
              <li key={e.id} className="relative pl-5">
                <span className="absolute -left-[5px] top-3 h-2.5 w-2.5 rounded-full bg-gold" />
                <button onClick={() => setOpen(open === e.id ? null : e.id)} className="w-full py-2 text-left">
                  <span className="block text-xs text-muted-foreground">{formatYear(e.start_year, t("timeline.bc"), t("timeline.ad"))}{e.duration ? ` · ${e.duration}` : ""}</span>
                  <span className="text-sm">{e.title}</span>
                </button>
                {open === e.id && e.book ? (
                  <Link to="/bible" search={{ t: DEFAULT_TR, b: e.book, c: e.chapter!, v: e.verse! }} className="mb-2 inline-block rounded-md bg-accent px-2 py-1 text-xs text-gold">
                    {refLabel(books, e.book, e.chapter!, e.verse!, locale)}
                  </Link>
                ) : null}
              </li>
            ))}
          </ol>
        </section>
      ))}
      <p className="text-xs text-muted-foreground">{t("common.source")} : {t("licence.theographic")}</p>
    </AppScreen>
  );
}
