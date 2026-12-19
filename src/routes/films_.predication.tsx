import { createFileRoute, Link } from "@tanstack/react-router";
import { ArrowLeft, ArrowUpRight } from "lucide-react";
import { AppScreen } from "@/components/layout/AppScreen";
import { useI18n } from "@/i18n/I18nProvider";
import { PREACHERS } from "@/lib/films";

export const Route = createFileRoute("/films_/predication")({
  staticData: { sitemap: true },
  head: () => ({
    meta: [
      { title: "Prédication | Light Films — Bible Light" },
      { name: "description", content: "Myles Munroe, Jacques Amessan, Athom’s Mbuma et Michael Orokpo : espaces de prédications et analyses dans Light Films." },
      { property: "og:title", content: "Prédication | Light Films — Bible Light" },
      { property: "og:description", content: "Quatre prédicateurs, leurs espaces de prédications et analyses dans Bible Light." },
      { property: "og:type", content: "website" },
      { name: "twitter:card", content: "summary" },
    ],
  }),
  component: PreachingPage,
});

function PreachingPage() {
  const { t } = useI18n();
  return (
    <AppScreen title={t("films.preaching")} subtitle={t("films.preaching.choose")}>
      <Link to="/films" className="inline-flex items-center gap-2 text-sm text-primary focus-visible:outline-2 focus-visible:outline-ring">
        <ArrowLeft className="size-4" />{t("films.backHub")}
      </Link>
      <div className="grid grid-cols-2 gap-3 sm:gap-5">
        {PREACHERS.map((preacher, index) => (
          <Link key={preacher.id} to="/films/predication/$preacher" params={{ preacher: preacher.id }}
            aria-label={`${t(preacher.titleKey)} ${preacher.name}`}
            className="group overflow-hidden rounded-2xl border border-border bg-card text-card-foreground transition-colors hover:border-gold focus-visible:outline-2 focus-visible:outline-offset-4 focus-visible:outline-ring">
            <div className="aspect-[4/3] overflow-hidden bg-muted">
              <img src={preacher.portrait} alt="" width={600} height={450}
                fetchPriority={index === 0 ? "high" : "auto"} loading={index > 1 ? "lazy" : "eager"}
                style={{ objectPosition: preacher.position }}
                className="size-full object-cover motion-safe:transition-transform motion-safe:duration-500 motion-safe:group-hover:scale-105" />
            </div>
            <div className="space-y-1.5 p-3 sm:p-5">
              <p className="text-[10px] font-semibold uppercase tracking-widest text-muted-foreground sm:text-xs">{t(preacher.titleKey)}</p>
              <h2 className="font-display text-base font-semibold leading-tight sm:text-xl">{preacher.name}</h2>
              <p className="flex items-center justify-between gap-2 pt-1 text-xs text-primary sm:text-sm">
                <span>{t("films.preaching.explore")}</span><ArrowUpRight aria-hidden="true" className="size-4 shrink-0" />
              </p>
            </div>
          </Link>
        ))}
      </div>
    </AppScreen>
  );
}
