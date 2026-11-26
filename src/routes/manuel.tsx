import { createFileRoute, Link } from "@tanstack/react-router";
import { useQuery } from "@tanstack/react-query";
import { useEffect, useState } from "react";
import { ChevronRight } from "lucide-react";
import { RI } from "@/components/ui/RealIcons";
import { AppScreen } from "@/components/layout/AppScreen";
import { PageLoader } from "@/components/layout/PageLoader";
import { Button } from "@/components/ui/button";
import { useI18n } from "@/i18n/I18nProvider";
import { authorLabel, manualBooksQuery, type ManualCategory } from "@/lib/manual";
import { autoCacheManualLibrary } from "@/lib/offline";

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
  const [category, setCategory] = useState<ManualCategory | "brochure">("study");
  useEffect(() => {
    const saved = localStorage.getItem("manual-category");
    if (saved === "hymn" || saved === "study" || saved === "song" || saved === "brochure") setCategory(saved);
  }, []);
  const choose = (c: ManualCategory | "brochure") => {
    setCategory(c);
    localStorage.setItem("manual-category", c);
  };
  const { data, isLoading, error } = useQuery({
    ...manualBooksQuery(category === "brochure" ? "study" : category),
    enabled: category !== "brochure",
  });
  useEffect(() => { void autoCacheManualLibrary(); }, []);
  const tabs: { id: ManualCategory | "brochure"; label: string; icon: typeof RI.bible }[] = [
    { id: "study", label: t("manual.study"), icon: RI.dictionary },
    { id: "hymn", label: t("manual.hymn"), icon: RI.harp },
    { id: "song", label: t("manual.song"), icon: RI.song },
    { id: "brochure", label: t("manual.brochure"), icon: RI.openbook },
  ];
  return (
    <AppScreen title={t("manual.title")} subtitle={t("manual.subtitle")}>
      <div role="group" aria-label={t("manual.title")} className="grid grid-cols-2 gap-2">
        {tabs.map(({ id, label, icon: Icon }) => (
          <Button
            key={id}
            variant={category === id ? "default" : "outline"}
            aria-pressed={category === id}
            onClick={() => choose(id)}
            className="h-28 min-w-0 flex-col gap-2 whitespace-normal px-2 py-3 text-center shadow-none"
          >
            <Icon size={28} className="shrink-0" />
            <span className="max-w-full break-words text-sm leading-tight">{label}</span>
          </Button>
        ))}
      </div>
      {category === "brochure" ? (
        <section className="py-6 text-center">
          <RI.openbook size={56} className="mx-auto" />
          <p className="mt-3 font-display text-lg font-semibold">{t("manual.brochure.pending")}</p>
        </section>
      ) : isLoading ? <PageLoader /> : error ? (
        <p className="text-sm text-destructive">{t("manual.load.error")}</p>
      ) : !data?.length ? (
        <section className="card-premium p-6 text-center">
          {category === "study" ? <RI.dictionary size={56} className="mx-auto" /> : category === "hymn" ? <RI.harp size={56} className="mx-auto" /> : <RI.song size={56} className="mx-auto" />}
          <p className="mt-3 font-display text-lg font-semibold">{t(category === "study" ? "manual.study.pending" : category === "hymn" ? "manual.hymn.pending" : "manual.song.pending")}</p>
          <p className="mt-1 text-sm text-muted-foreground">{t(category === "study" ? "manual.study.empty" : category === "hymn" ? "manual.hymn.empty" : "manual.song.empty")}</p>
        </section>
      ) : (
        <ul className="space-y-3">
          {data.map((b) => (
            <li key={b.id}>
              <Link to="/manuel/$bookId" params={{ bookId: b.id }} className="card-premium surface-dawn flex items-center gap-4 p-4 transition-transform active:scale-[0.98]">
                <span className="grid h-14 w-14 shrink-0 place-items-center">
                  {category === "study" ? <RI.dictionary size={52} /> : category === "hymn" ? <RI.harp size={52} /> : <RI.song size={52} />}
                </span>
                <span className="min-w-0 flex-1">
                  <span className="block break-words font-display text-lg font-semibold leading-snug">{b.title}</span>
                  <span className="block break-words text-xs text-muted-foreground">{t("manual.author")} {authorLabel(b.author)}</span>
                </span>
                <ChevronRight className="h-4 w-4 shrink-0 text-muted-foreground" />
              </Link>
            </li>
          ))}
        </ul>
      )}
    </AppScreen>
  );
}
