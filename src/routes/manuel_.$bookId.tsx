import { createFileRoute, Link } from "@tanstack/react-router";
import { useQuery } from "@tanstack/react-query";
import { useEffect, useState } from "react";
import { ArrowLeft, ChevronRight, Search } from "lucide-react";
import { AppScreen } from "@/components/layout/AppScreen";
import { PageLoader } from "@/components/layout/PageLoader";
import { authorLabel, manualBookQuery, splitHymnTitle } from "@/lib/manual";
import { autoCacheManualBook } from "@/lib/offline";

export const Route = createFileRoute("/manuel_/$bookId")({
  staticData: { sitemap: false },
  head: () => ({
    meta: [
      { title: "Livre — Manuel | Bible Light" },
      { name: "description", content: "Chapitres et leçons d'un livre chrétien de la bibliothèque Manuel." },
      { property: "og:title", content: "Livre — Manuel | Bible Light" },
      { property: "og:description", content: "Chapitres et leçons d'un livre chrétien." },
      { property: "og:type", content: "book" },
      { name: "twitter:card", content: "summary" },
    ],
  }),
  component: BookPage,
});

function BookPage() {
  const { bookId } = Route.useParams();
  const { data, isLoading } = useQuery(manualBookQuery(bookId));
  useEffect(() => { void autoCacheManualBook(bookId); }, [bookId]);
  const [q, setQ] = useState("");
  const back = (
    <Link to="/manuel" className="mb-2 inline-flex items-center gap-1 text-sm text-muted-foreground hover:text-foreground">
      <ArrowLeft className="h-4 w-4" /> Manuel
    </Link>
  );
  if (isLoading) return <PageLoader />;
  if (!data) return <AppScreen title="Livre introuvable">{back}</AppScreen>;
  const { book } = data;
  const cat = (book as { category?: string }).category;
  const isHymn = cat === "hymn" || cat === "song";
  const term = q.trim().toLowerCase();
  const all = data.chapters;
  const chapters = term
    ? all.filter((c) => {
        const num = isHymn ? (splitHymnTitle(c.title, c.number).num ?? "").toLowerCase() : String(c.number);
        return num === term || (c.title ?? "").toLowerCase().includes(term);
      })
    : all;
  return (
    <AppScreen title={book.title} subtitle={`Auteur : ${authorLabel(book.author)}`}>
      {back}
      {book.description ? <p className="text-sm leading-relaxed text-muted-foreground">{book.description}</p> : null}
      <h2 className="text-xs font-semibold uppercase tracking-[0.18em] text-muted-foreground">{cat === "song" ? "Chansons" : isHymn ? "Chants" : "Chapitres"}</h2>
      {data.chapters.length > 20 ? (
        <label className="flex items-center gap-2 rounded-xl border border-border bg-card px-3 py-2">
          <Search className="h-4 w-4 shrink-0 text-muted-foreground" />
          <input value={q} onChange={(e) => setQ(e.target.value)} inputMode="search" placeholder={cat === "song" ? "Numéro ou titre de la chanson" : isHymn ? "Numéro ou titre du chant" : "Numéro ou titre"} className="min-w-0 flex-1 bg-transparent text-sm outline-none placeholder:text-muted-foreground" />
        </label>
      ) : null}
      {!chapters.length ? (
        <p className="card-premium p-5 text-sm text-muted-foreground">{term ? "Aucun résultat." : "Aucun contenu publié pour ce recueil."}</p>
      ) : (
        <ul className="space-y-2">
          {chapters.map((c) => {
            const h = isHymn ? splitHymnTitle(c.title, c.number) : null;
            return (
            <li key={c.id}>
              <Link to="/manuel/$bookId/$chapter" params={{ bookId, chapter: String(c.number) }} className="flex items-center gap-4 rounded-xl border border-border bg-card px-4 py-3 transition-colors hover:border-gold">
                <span className="w-10 shrink-0 font-display text-lg font-semibold text-gold">{h ? h.num : String(c.number).padStart(2, "0")}</span>
                <span className="min-w-0 flex-1">
                  <span className="block text-sm font-medium">{h ? h.name || `Chant ${h.num}` : `Chapitre ${c.number}`}</span>
                  {!h && c.title ? <span className="block break-words text-xs text-muted-foreground">{c.title}</span> : null}
                </span>
                <ChevronRight className="h-4 w-4 shrink-0 text-muted-foreground" />
              </Link>
            </li>
            );
          })}
        </ul>
      )}
    </AppScreen>
  );
}
