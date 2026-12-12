import { createFileRoute, Link } from "@tanstack/react-router";
import { ChevronRight } from "lucide-react";
import { AppScreen } from "@/components/layout/AppScreen";
import { RI } from "@/components/ui/RealIcons";
import { useI18n } from "@/i18n/I18nProvider";
import { PILLARS, disciplinesOf } from "@/lib/disciplines";

export const Route = createFileRoute("/comprendre")({
  staticData: { sitemap: true },
  head: () => ({
    meta: [
      { title: "Comprendre la Bible — 35 disciplines | Bible Light" },
      { name: "description", content: "Interprétation, théologie, prédication, histoire : 35 disciplines d’études bibliques et leurs cours." },
      { property: "og:title", content: "Comprendre la Bible | Bible Light" },
      { property: "og:description", content: "35 disciplines d’études bibliques et théologiques, avec cours à lire chapitre par chapitre." },
      { property: "og:type", content: "website" },
      { name: "twitter:card", content: "summary" },
    ],
  }),
  component: UnderstandPage,
});

const ICONS = { interpretation: RI.magnifier, theologie: RI.bible, predication: RI.academy, histoire: RI.globe } as const;

function UnderstandPage() {
  const { t } = useI18n();
  return (
    <AppScreen title={t("tile.understand")} subtitle={t("space.understand.hint")}>
      <div className="grid grid-cols-2 gap-3">
        {PILLARS.map((p, i) => {
          const Icon = ICONS[p];
          return (
            <Link key={p} to="/comprendre/$pillar" params={{ pillar: p }}
              className="card-premium flex min-h-36 flex-col items-center justify-center gap-2 p-4 text-center transition-colors hover:border-gold focus-visible:outline-2 focus-visible:outline-ring">
              <Icon size={40} className="shrink-0" />
              <span className="text-xs text-muted-foreground">{["I", "II", "III", "IV"][i]}</span>
              <span className="font-display text-base font-semibold leading-tight">{t(`understand.pillar.${p}`)}</span>
              <span className="inline-flex items-center gap-1 text-xs text-muted-foreground">
                {t("understand.count").replace("{n}", String(disciplinesOf(p).length))}<ChevronRight className="size-3" />
              </span>
            </Link>
          );
        })}
      </div>
    </AppScreen>
  );
}
