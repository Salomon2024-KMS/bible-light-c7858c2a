import { createFileRoute, Link } from "@tanstack/react-router";
import { useState } from "react";
import { ArrowLeft, ScrollText } from "lucide-react";
import logo from "@/assets/bible-light-logo.png.asset.json";
import { AppScreen } from "@/components/layout/AppScreen";
import { FoundersManifesto } from "@/components/layout/FoundersManifesto";
import { useI18n } from "@/i18n/I18nProvider";
import { MANIFESTO_FATHERS } from "@/lib/manifesto";

export const Route = createFileRoute("/a-propos")({
  staticData: { sitemap: true },
  head: () => {
    const title = "À propos de l’application — Bible Light";
    const description = "Le Manifeste des Pères : les cinq hommes de foi dont les enseignements ont inspiré Bible Light.";
    return { meta: [
      { title }, { name: "description", content: description },
      { property: "og:title", content: title }, { property: "og:description", content: description },
      { property: "og:type", content: "website" }, { name: "twitter:card", content: "summary" },
    ] };
  },
  component: AboutPage,
});

function AboutPage() {
  const { t } = useI18n();
  const [reading, setReading] = useState(false);
  return (
    <AppScreen title={t("about.title")} subtitle={t("app.tagline")}>
      {reading && <FoundersManifesto review onDone={() => setReading(false)} />}
      <Link to="/parametres" className="inline-flex items-center gap-2 text-sm text-primary focus-visible:outline-2 focus-visible:outline-ring">
        <ArrowLeft className="size-4" />{t("about.back")}
      </Link>
      <section className="rounded-2xl border border-border bg-card p-5 text-center">
        <img src={logo.url} alt="Bible Light" width={160} height={160} className="mx-auto h-auto w-32" />
        <p className="mt-3 text-sm text-muted-foreground">{t("about.intro")}</p>
      </section>
      <section className="space-y-4 rounded-2xl border border-border bg-card p-5">
        <h2 className="font-display text-xl font-semibold">{t("about.fathers")}</h2>
        <ul className="grid grid-cols-2 gap-4 sm:grid-cols-5">
          {MANIFESTO_FATHERS.map((father) => <li key={father.key} className="min-w-0 text-center">
            <img src={father.portrait} alt="" width={160} height={160} loading="lazy" style={{ objectPosition: father.position }}
              className="mx-auto aspect-square w-20 rounded-full border-2 border-gold object-cover" />
            <p className="mt-2 text-sm font-semibold">{t(`manifesto.${father.key}.name`)}</p>
            <p className="text-xs text-muted-foreground">{t(`manifesto.${father.key}.theme`)}</p>
          </li>)}
        </ul>
        <button type="button" onClick={() => setReading(true)} className="inline-flex min-h-11 w-full items-center justify-center gap-2 rounded-xl bg-primary px-4 py-2.5 text-sm font-semibold text-primary-foreground focus-visible:outline-2 focus-visible:outline-ring">
          <ScrollText aria-hidden="true" className="size-4" />{t("about.read")}
        </button>
      </section>
    </AppScreen>
  );
}
