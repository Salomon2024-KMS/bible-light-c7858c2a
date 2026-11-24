import { createFileRoute, Link } from "@tanstack/react-router";
import { Download, Globe } from "lucide-react";
import logo from "@/assets/bible-light-logo.png.asset.json";
import { RI } from "@/components/ui/RealIcons";
import { useI18n } from "@/i18n/I18nProvider";

const PLAY_URL = "https://play.google.com/store/apps/details?id=app.biblelight.app";

export const Route = createFileRoute("/application")({
  staticData: { sitemap: true },
  head: () => ({
    meta: [
      { title: "Application officielle BIBLE LIGHT — Android" },
      { name: "description", content: "Téléchargez l'application officielle BIBLE LIGHT : Bible LSG et lingala hors-ligne, cantiques, livres d'étude et quiz." },
      { property: "og:title", content: "Application officielle BIBLE LIGHT" },
      { property: "og:description", content: "La Bible, les cantiques et le quiz sur votre téléphone, même sans Internet." },
      { property: "og:type", content: "website" },
      { name: "twitter:card", content: "summary" },
    ],
  }),
  component: AppLanding,
});

function AppLanding() {
  const { t } = useI18n();
  const features = [
    { icon: RI.bible, label: t("app.f1") },
    { icon: RI.harp, label: t("app.f2") },
    { icon: RI.academy, label: t("app.f3") },
    { icon: RI.plan, label: t("app.f4") },
  ];
  return (
    <div className="mx-auto w-full max-w-lg px-5 pb-28 pt-10">
      <section className="text-center">
        <img src={logo.url} alt="BIBLE LIGHT" width={112} height={112} className="mx-auto h-28 w-28 rounded-3xl object-cover" />
        <p className="mt-6 text-xs font-semibold uppercase tracking-[0.2em] text-gold">{t("app.eyebrow")}</p>
        <h1 className="mt-2 font-display text-4xl font-semibold leading-tight">{t("app.title")}</h1>
        <p className="mt-3 text-muted-foreground">{t("app.lead")}</p>
        <a href={PLAY_URL} target="_blank" rel="noopener noreferrer" className="mt-7 inline-flex items-center gap-2 rounded-2xl bg-gold px-6 py-3.5 font-semibold text-gold-foreground">
          <Download className="h-5 w-5" />{t("app.play")}
        </a>
        <p className="mt-3 text-xs text-muted-foreground">{t("app.android")}</p>
      </section>
      <div className="my-8 hairline-gold" />
      <section className="grid grid-cols-2 gap-3">
        {features.map(({ icon: Icon, label }) => (
          <div key={label} className="dashboard-quick"><Icon size={52} /><span className="text-center text-sm font-semibold">{label}</span></div>
        ))}
      </section>
      <section className="mt-8 dashboard-panel">
        <h2 className="font-display text-2xl font-semibold">{t("app.about")}</h2>
        <p className="mt-3 leading-relaxed text-muted-foreground">{t("app.about.text")}</p>
      </section>
      <Link to="/" className="mt-6 flex items-center justify-center gap-2 text-sm font-semibold text-gold"><Globe className="h-4 w-4" />{t("app.web")}</Link>
    </div>
  );
}
