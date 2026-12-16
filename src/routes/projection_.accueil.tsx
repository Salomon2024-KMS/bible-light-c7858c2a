import { createFileRoute, Link } from "@tanstack/react-router";
import { MonitorPlay, Phone, Radio, Search } from "lucide-react";
import { useI18n } from "@/i18n/I18nProvider";

export const Route = createFileRoute("/projection_/accueil")({
  staticData: { sitemap: true },
  head: () => ({ meta: [
    { title: "Projection Bible Light — Mode Visuel ou Mode Live" },
    { name: "description", content: "Choisissez le Mode Visuel pour projeter versets et chants, ou le Mode Live pour diffuser un culte en direct." },
    { property: "og:title", content: "Projection Bible Light" },
    { property: "og:description", content: "Mode Visuel et Mode Live pour vos cultes." },
  ] }),
  component: ProjectionHub,
});

function ProjectionHub() {
  const { t } = useI18n();
  return (
    <div className="mx-auto w-full max-w-3xl px-4 pb-28 pt-8">
      <h1 className="font-display text-3xl font-semibold">{t("tile.projection")}</h1>
      <p className="mt-2 text-muted-foreground">{t("projhub.subtitle")}</p>
      <div className="mt-8 grid gap-4 sm:grid-cols-2">
        <Link to="/projection" className="group rounded-2xl border border-border bg-card p-6 transition-colors hover:border-primary focus-visible:outline-2 focus-visible:outline-primary">
          <MonitorPlay size={40} className="text-primary" strokeWidth={1.7} />
          <h2 className="mt-4 text-xl font-semibold">{t("projhub.visual")}</h2>
          <p className="mt-1 text-sm text-muted-foreground">{t("projhub.visualDesc")}</p>
        </Link>
        <Link to="/projection/studio" className="group rounded-2xl border border-border bg-card p-6 transition-colors hover:border-primary focus-visible:outline-2 focus-visible:outline-primary">
          <Radio size={40} className="text-primary" strokeWidth={1.7} />
          <h2 className="mt-4 text-xl font-semibold">{t("projhub.live")}</h2>
          <p className="mt-1 text-sm text-muted-foreground">{t("projhub.liveDesc")}</p>
        </Link>
        <Link to="/live" className="group rounded-2xl border border-border bg-card p-6 transition-colors hover:border-primary focus-visible:outline-2 focus-visible:outline-primary">
          <Search size={40} className="text-primary" strokeWidth={1.7} />
          <h2 className="mt-4 text-xl font-semibold">{t("projhub.find")}</h2>
          <p className="mt-1 text-sm text-muted-foreground">{t("projhub.findDesc")}</p>
        </Link>
        <Link to="/appels" className="group rounded-2xl border border-border bg-card p-6 transition-colors hover:border-primary focus-visible:outline-2 focus-visible:outline-primary">
          <Phone size={40} className="text-primary" strokeWidth={1.7} />
          <h2 className="mt-4 text-xl font-semibold">{t("projhub.calls")}</h2>
          <p className="mt-1 text-sm text-muted-foreground">{t("projhub.callsDesc")}</p>
        </Link>
      </div>
    </div>
  );
}
