import { createFileRoute, Link } from "@tanstack/react-router";
import { useQuery } from "@tanstack/react-query";
import { ChevronRight } from "lucide-react";
import { RI } from "@/components/ui/RealIcons";
import { AppScreen } from "@/components/layout/AppScreen";
import { PageLoader } from "@/components/layout/PageLoader";
import { authorLabel, manualBooksQuery } from "@/lib/manual";
import { useI18n } from "@/i18n/I18nProvider";
import { useEffect } from "react";
import { autoCacheManualBook } from "@/lib/offline";

export const Route = createFileRoute("/generaux")({
  staticData: { sitemap: true },
  head: () => ({
    meta: [
      { title: "Biographies des Généraux de Dieu | Bible Light" },
      { name: "description", content: "Histoire, parcours et exploits des hommes de Dieu, à lire chapitre par chapitre." },
      { property: "og:title", content: "Biographies des Généraux de Dieu | Bible Light" },
      { property: "og:description", content: "Histoire, parcours et exploits des hommes de Dieu." },
      { property: "og:type", content: "website" },
      { name: "twitter:card", content: "summary" },
    ],
  }),
  component: GeneralsPage,
});

function GeneralsPage() {
  const { t } = useI18n();
  const { data, isLoading, error } = useQuery(manualBooksQuery("generals"));
  // Téléchargement silencieux en arrière-plan : les biographies ne sont pas dans le paquet.
  useEffect(() => {
    if (!data?.length) return;
    const run = async () => { for (const b of data) await autoCacheManualBook(b.id); };
    const w = window as Window & { requestIdleCallback?: (cb: () => void) => number };
    if (w.requestIdleCallback) w.requestIdleCallback(() => void run()); else setTimeout(() => void run(), 1500);
  }, [data]);
  return (
    <AppScreen title={t("home.generals")} subtitle={t("home.generals.hint")}>
      {isLoading ? (
        <PageLoader />
      ) : error ? (
        <p className="text-sm text-destructive">Impossible de charger les biographies.</p>
      ) : !data?.length ? (
        <section className="card-premium p-6 text-center">
          <RI.people size={56} className="mx-auto" />
          <p className="mt-3 font-display text-lg font-semibold">Biographies en préparation</p>
          <p className="mt-1 text-sm text-muted-foreground">Aucune biographie n'est encore publiée. Les biographies ajoutées apparaîtront ici.</p>
        </section>
      ) : (
        <ul className="space-y-3">
          {data.map((b) => (
            <li key={b.id}>
              <Link to="/manuel/$bookId" params={{ bookId: b.id }} className="card-premium surface-dawn flex items-center gap-4 p-4 transition-transform active:scale-[0.98]">
                <span className="grid h-14 w-14 shrink-0 place-items-center"><RI.people size={52} /></span>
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
