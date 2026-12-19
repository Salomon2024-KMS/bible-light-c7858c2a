import { useEffect, useState } from "react";
import { autoCacheManualBook } from "@/lib/offline";
import { createFileRoute, Link, useNavigate } from "@tanstack/react-router";
import { ImageIcon, Moon, Pause, Sun, Volume2 } from "lucide-react";
import { HymnPlayButton } from "@/components/manual/HymnPlayButton";
import { RichLesson, lessonSpeechParagraphs } from "@/components/manual/RichLesson";
import { PassageSheet } from "@/components/manual/PassageSheet";
import { passageSource } from "@/lib/passage";
import { useI18n } from "@/i18n/I18nProvider";
import { useTheme } from "@/components/theme/ThemeProvider";
import { MeditationButton } from "@/components/bible/MeditationPlayer";
import { useBibleAudio } from "@/hooks/useBibleAudio";
import { useQuery } from "@tanstack/react-query";
import { ArrowLeft, ChevronLeft, ChevronRight } from "lucide-react";
import { PageLoader } from "@/components/layout/PageLoader";
import { authorLabel, manualBookQuery, splitHymnTitle } from "@/lib/manual";

export const Route = createFileRoute("/manuel_/$bookId_/$chapter")({
  staticData: { sitemap: false },
  head: () => ({
    meta: [
      { title: "Leçon — Manuel | Bible Light" },
      { name: "description", content: "Leçon d'un chapitre de la bibliothèque chrétienne Manuel." },
      { property: "og:title", content: "Leçon — Manuel | Bible Light" },
      { property: "og:description", content: "Lire une leçon chrétienne chapitre par chapitre." },
      { property: "og:type", content: "article" },
      { name: "twitter:card", content: "summary" },
    ],
  }),
  component: LessonPage,
});

const iconBtn = "grid h-9 w-9 shrink-0 place-items-center rounded-full text-muted-foreground transition-colors hover:bg-accent hover:text-foreground disabled:opacity-40";

function LessonPage() {
  const { bookId, chapter } = Route.useParams();
  const n = Number(chapter);
  const { data, isLoading } = useQuery(manualBookQuery(bookId));
  useEffect(() => { void autoCacheManualBook(bookId); }, [bookId]);
  const ch = data?.chapters.find((c) => c.number === n);
  const { theme, setTheme } = useTheme();
  const navigate = useNavigate();
  const paras = lessonSpeechParagraphs(ch?.content ?? "");
  const audio = useBibleAudio({ id: `manual:${bookId}:${n}`, texts: paras, lang: "fr-FR", title: ch?.title ?? data?.book.title ?? "Manuel", onChapterEnd: () => {} });
  const [sel, setSel] = useState("");
  const { t } = useI18n();
  const [tapped, setTapped] = useState<{ index: number; text: string } | null>(null);
  useEffect(() => setTapped(null), [bookId, n]);
  useEffect(() => {
    const on = () => {
      const t = window.getSelection()?.toString().trim() ?? "";
      setSel(t.length >= 3 ? t.slice(0, 1200) : "");
    };
    document.addEventListener("selectionchange", on);
    return () => document.removeEventListener("selectionchange", on);
  }, []);
  const share = () => {
    const src = `${data?.book.title ?? ""}${data?.book.author ? ` — ${authorLabel(data.book.author)}` : ""}`;
    void navigate({ to: "/partager", search: { txt: sel, src } as never });
  };
  if (isLoading) return <PageLoader />;
  const idx = data && ch ? data.chapters.indexOf(ch) : -1;
  const prev = idx > 0 ? data!.chapters[idx - 1] : undefined;
  const next = data && idx >= 0 ? data.chapters[idx + 1] : undefined;
  const cat = (data?.book as { category?: string } | undefined)?.category;
  const isHymn = cat === "hymn" || cat === "song";
  const unit = cat === "song" ? "Chanson" : isHymn ? "Chant" : "Chapitre";
  const label = (c: { number: number; title: string | null }) => isHymn ? splitHymnTitle(c.title, c.number).num : String(c.number);
  const heading = ch && isHymn ? splitHymnTitle(ch.title, ch.number).name : ch?.title;
  return (
    <article className="mx-auto w-full max-w-2xl px-5 pb-28 pt-0">
      <div className="sticky top-0 z-30 -mx-5 flex items-center gap-1 border-b border-border bg-background/95 px-5 py-2 backdrop-blur">
        <Link to="/manuel/$bookId" params={{ bookId }} className="inline-flex min-w-0 flex-1 items-center gap-1 text-sm text-muted-foreground hover:text-foreground">
          <ArrowLeft className="h-4 w-4 shrink-0" /> <span className="truncate">{data?.book.title ?? "Manuel"}</span>
        </Link>
        <button type="button" onClick={() => setTheme(theme === "dark" ? "light" : "dark")} aria-label="Luminosité" className={iconBtn}>
          {theme === "dark" ? <Sun className="h-[18px] w-[18px]" /> : <Moon className="h-[18px] w-[18px]" />}
        </button>
        {isHymn ? (
          <HymnPlayButton key={ch?.id ?? "none"} src={ch?.audio_url ?? null} title={heading || `${unit} ${ch?.number ?? ""}`} album={data?.book.title ?? "Cantiques"} className={iconBtn} />
        ) : (
          <>
            <button type="button" onClick={() => (audio.playing ? audio.stop() : audio.play())} disabled={!paras.length} aria-label="Lecture audio" className={`${iconBtn} ${audio.playing ? "text-gold" : ""}`}>
              {audio.playing ? <Pause className="h-[18px] w-[18px]" /> : <Volume2 className="h-[18px] w-[18px]" />}
            </button>
            <MeditationButton className={iconBtn} />
          </>
        )}
      </div>
      {sel ? (
        <button type="button" onMouseDown={(e) => e.preventDefault()} onClick={share} className="fixed bottom-24 left-1/2 z-40 inline-flex -translate-x-1/2 items-center gap-2 rounded-full bg-primary px-5 py-3 text-sm font-semibold text-primary-foreground">
          <ImageIcon className="h-4 w-4" /> {t("passage.image")}
        </button>
      ) : null}
      {!data || !ch ? (
        <p className="card-premium mt-6 p-5 text-sm text-muted-foreground">Contenu introuvable.</p>
      ) : (
        <>
          <header className="mt-4">
            <p className="break-words text-sm text-muted-foreground">{data.book.title} · Auteur : {authorLabel(data.book.author)}</p>
            <p className="mt-4 text-xs font-semibold uppercase tracking-[0.25em] text-gold">{unit} {label(ch)}</p>
            {heading ? <h1 className="mt-1 break-words font-display text-3xl font-semibold leading-tight">{heading}</h1> : <h1 className="sr-only">{unit} {ch.number}</h1>}
          </header>
          <div className="mt-4 hairline-gold" />
          {ch.content ? <RichLesson content={ch.content} selected={tapped?.index ?? null} onSelect={(index, text) => setTapped({ index, text })} /> : <div className="mt-6 text-[17px] leading-8">Contenu de la leçon à venir.</div>}
          <PassageSheet
            text={tapped?.text ?? null}
            title={heading || `${unit} ${label(ch)}`}
            source={passageSource({ title: data.book.title, place: `${unit} ${label(ch)}`, author: data.book.author ? authorLabel(data.book.author) : undefined })}
            onClose={() => setTapped(null)}
          />
          <nav className="mt-10 grid grid-cols-2 gap-3">
            {prev ? (
              <Link to="/manuel/$bookId/$chapter" params={{ bookId, chapter: String(prev.number) }} className="flex items-center gap-2 rounded-xl border border-border bg-card p-3 text-sm">
                <ChevronLeft className="h-4 w-4 shrink-0" /> {unit} {label(prev)}
              </Link>
            ) : <span />}
            {next ? (
              <Link to="/manuel/$bookId/$chapter" params={{ bookId, chapter: String(next.number) }} className="flex items-center justify-end gap-2 rounded-xl border border-border bg-card p-3 text-sm">
                {unit} {label(next)} <ChevronRight className="h-4 w-4 shrink-0" />
              </Link>
            ) : <span />}
          </nav>
        </>
      )}
    </article>
  );
}
