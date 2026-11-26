import { createFileRoute, Link } from "@tanstack/react-router";
import { RI } from "@/components/ui/RealIcons";
import { AppScreen } from "@/components/layout/AppScreen";
import { Button } from "@/components/ui/button";
import { useI18n } from "@/i18n/I18nProvider";

export const Route = createFileRoute("/manuel")({
  staticData: { sitemap: true },
  head: () => ({
    meta: [
      { title: "Manuel — Bibliothèque chrétienne | Bible Light" },
      { name: "description", content: "Bibliothèque de livres chrétiens et de leurs enseignements, chapitre par chapitre." },
      { property: "og:title", content: "Manuel — Bibliothèque chrétienne | Bible Light" },
      { property: "og:description", content: "Livres chrétiens et leçons à lire chapitre par chapitre." },
      { property: "og:type", content: "website" },
      { name: "twitter:card", content: "summary" },
    ],
  }),
  component: ManualPage,
});

function ManualPage() {
  const { t } = useI18n();
  const tabs = [
    { id: "study", label: t("manual.study"), icon: RI.dictionary },
    { id: "hymn", label: t("manual.hymn"), icon: RI.harp },
    { id: "song", label: t("manual.song"), icon: RI.song },
    { id: "brochure", label: t("manual.brochure"), icon: RI.openbook },
  ];
  return (
    <AppScreen title={t("manual.title")}>
      <div role="group" aria-label={t("manual.title")} className="grid grid-cols-2 gap-2">
        {tabs.map(({ id, label, icon: Icon }) => (
          <Button
            key={id}
            asChild
            variant="outline"
            className="h-28 min-w-0 flex-col gap-2 whitespace-normal px-2 py-3 text-center shadow-none"
          >
            <Link to="/manuel/section/$category" params={{ category: id }}>
              <Icon size={28} className="shrink-0" />
              <span className="max-w-full break-words text-sm leading-tight">{label}</span>
            </Link>
          </Button>
        ))}
      </div>
    </AppScreen>
  );
}
