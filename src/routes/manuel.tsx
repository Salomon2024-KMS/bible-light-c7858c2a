import { createFileRoute, Link } from "@tanstack/react-router";
import { useQuery } from "@tanstack/react-query";
import { useEffect, useState } from "react";
import { ChevronRight } from "lucide-react";
import { RI } from "@/components/ui/RealIcons";
import { AppScreen } from "@/components/layout/AppScreen";
import { PageLoader } from "@/components/layout/PageLoader";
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
  const [category, setCategory] = useState<ManualCategory>("study");
  useEffect(() => {
    const saved = localStorage.getItem("manual-category");
    if (saved === "hymn" || saved === "study" || saved === "song") setCategory(saved);
  }, []);
  const choose = (c: ManualCategory) => {
    setCategory(c);
    localStorage.setItem("manual-category", c);
  };
  const { data, isLoading, error } = useQuery(manualBooksQuery(category));
  useEffect(() => { void autoCacheManualLibrary(); }, []);
  const tabs: { id: ManualCategory; label: string; icon: typeof RI.bible }[] = [
    { id: "study", label: "Livres d'études", icon: RI.dictionary },
    { id: "hymn", label: "Cantiques", icon: RI.harp },
    { id: "song", label: "Paroles de chansons", icon: RI.song },
  ];
  return (
    <AppScreen title="Manuel" subtitle="Livres d'études, cantiques et paroles de chansons">
      <div role="tablist" className="grid grid-cols-3 gap-2 rounded-2xl border border-border bg-card p-1">
        {tabs.map(({ id, label, icon: Icon }) => (
          <button
            key={id}
            role="tab"
            aria-selected={category === id}
            onClick={() => choose(id)}
            className={`flex min-w-0 items-center justify-center gap-2 rounded-xl px-3 py-2.5 text-sm font-medium transition-colors ${category === id ? "bg-primary text-primary-foreground shadow-gold" : "text-muted-foreground hover:text-foreground"}`}
          >
            <Icon size={22} className="shrink-0" />
            <span className="truncate">{label}</span>
          </button>
        ))}
      </div>
      {isLoading ? <PageLoader /> : error ? (
        <p className="text-sm text-destructive">Impossible de charger la bibliothèque.</p>
      ) : !data?.length ? (
        <section className="card-premium p-6 text-center">
          {category === "study" ? <RI.dictionary size={56} className="mx-auto" /> : category === "hymn" ? <RI.harp size={56} className="mx-auto" /> : <RI.song size={56} className="mx-auto" />}
          <p className="mt-3 font-display text-lg font-semibold">{category === "study" ? "Livres d'études en préparation" : category === "hymn" ? "Cantiques en préparation" : "Paroles de chansons en préparation"}</p>
          <p className="mt-1 text-sm text-muted-foreground">{category === "study" ? "Aucun livre n'est encore publié. Les livres ajoutés apparaîtront ici." : category === "hymn" ? "Aucun recueil de cantiques n'est encore publié. Les recueils ajoutés apparaîtront ici." : "Aucune parole de chanson n'est encore publiée. Les chansons ajoutées apparaîtront ici."}</p>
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
                  <span className="block break-words text-xs text-muted-foreground">Auteur : {authorLabel(b.author)}</span>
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
