import { createFileRoute, Link } from "@tanstack/react-router";
import { useQuery } from "@tanstack/react-query";
import { useCallback, useEffect, useRef, useState } from "react";
import { z } from "zod";
import {
  ArrowLeft,
  BookOpen,
  ChevronLeft,
  ChevronRight,
  EyeOff,
  Image as ImageIcon,
  ListMusic,
  Maximize,
  Minimize,
  Moon,
  Search,
  Sliders,
} from "lucide-react";
import { useI18n } from "@/i18n/I18nProvider";
import {
  booksQuery,
  chapterQuery,
  DEFAULT_TR,
  refLabel,
  stripTags,
  translationsQuery,
} from "@/lib/bible";
import { normalizeBookForTranslation } from "@/lib/embedded-bibles";
import { usePreferredTranslation } from "@/lib/preferred-translation";
import {
  DEFAULT_PROJECTION_SETTINGS,
  loadProjectionQueue,
  loadProjectionSettings,
  parseQuickRef,
  saveProjectionQueue,
  saveProjectionSettings,
  SOLID_BACKDROPS,
  stepVerse,
  type ProjectionQueueItem,
  type ProjectionSettings,
} from "@/lib/projection";
import { ProjectionDrawer, type DrawerTab } from "@/components/projection/ProjectionDrawer";

const searchSchema = z.object({
  t: z.string().optional(),
  b: z.coerce.number().int().min(1).max(66).optional(),
  c: z.coerce.number().int().min(1).optional(),
  v: z.coerce.number().int().min(1).optional(),
});

export const Route = createFileRoute("/projection")({
  staticData: { sitemap: true },
  validateSearch: searchSchema,
  head: () => ({
    meta: [
      { title: "Projection BibleShow — Bible Light" },
      {
        name: "description",
        content: "Projetez les versets bibliques en plein écran sur vidéoprojecteur ou télévision avec 174 arrière-plans haute définition.",
      },
      { property: "og:title", content: "Projection BibleShow — Bible Light" },
      {
        property: "og:description",
        content: "Mode projection plein écran pour cultes, prédications et écrans d'église, avec double version et arrière-plans.",
      },
      { property: "og:type", content: "website" },
      { name: "twitter:card", content: "summary_large_image" },
    ],
  }),
  component: ProjectionPage,
});

function ProjectionPage() {
  const { t, locale } = useI18n();
  const search = Route.useSearch();
  const preferredTr = usePreferredTranslation() || DEFAULT_TR;

  const [tr, setTr] = useState(search.t ?? preferredTr);
  const [book, setBook] = useState(search.b ?? 43);
  const [chapter, setChapter] = useState(search.c ?? 3);
  const [verse, setVerse] = useState(search.v ?? 16);

  const handleChangeTr = useCallback((nextTr: string) => {
    setTr(nextTr);
    const norm = normalizeBookForTranslation(nextTr, book, chapter);
    if (norm.book !== book) {
      setBook(norm.book);
      setChapter(norm.chapter);
      setVerse(1);
      setPendingLastVerse(false);
    }
  }, [book, chapter]);
  const [pendingLastVerse, setPendingLastVerse] = useState(false);

  const [settings, setSettings] = useState<ProjectionSettings>(DEFAULT_PROJECTION_SETTINGS);
  const [queue, setQueue] = useState<ProjectionQueueItem[]>([]);
  const [blackout, setBlackout] = useState(false);
  const [clearText, setClearText] = useState(false);
  const [isFs, setIsFs] = useState(false);
  const [hudVisible, setHudVisible] = useState(true);
  const [drawerOpen, setDrawerOpen] = useState(false);
  const [drawerTab, setDrawerTab] = useState<DrawerTab>("passage");
  const [quickQuery, setQuickQuery] = useState("");
  const [quickError, setQuickError] = useState(false);
  const hideTimer = useRef<number | null>(null);

  useEffect(() => {
    setSettings(loadProjectionSettings());
    setQueue(loadProjectionQueue());
  }, []);

  const { data: books = [] } = useQuery(booksQuery);
  const { data: translations = [] } = useQuery(translationsQuery);
  const { data: verses = [] } = useQuery(chapterQuery(tr, book, chapter));
  const { data: secondVerses = [] } = useQuery({
    ...chapterQuery(settings.secondTr || DEFAULT_TR, book, chapter),
    enabled: Boolean(settings.secondTr),
  });

  useEffect(() => {
    if (pendingLastVerse && verses.length > 0) {
      setVerse(verses[verses.length - 1]?.verse ?? 1);
      setPendingLastVerse(false);
    } else if (verses.length > 0 && verse > verses.length) {
      setVerse(verses.length);
    }
  }, [pendingLastVerse, verses, verse]);

  const wakeHud = useCallback(() => {
    setHudVisible(true);
    if (hideTimer.current !== null) window.clearTimeout(hideTimer.current);
    hideTimer.current = window.setTimeout(() => {
      setHudVisible(false);
    }, 3500);
  }, []);

  useEffect(() => {
    wakeHud();
    return () => {
      if (hideTimer.current !== null) window.clearTimeout(hideTimer.current);
    };
  }, [wakeHud]);

  useEffect(() => {
    const onFsChange = () => setIsFs(Boolean(document.fullscreenElement));
    document.addEventListener("fullscreenchange", onFsChange);
    return () => document.removeEventListener("fullscreenchange", onFsChange);
  }, []);

  const updateSettings = useCallback((patch: Partial<ProjectionSettings>) => {
    setSettings((prev) => {
      const next = { ...prev, ...patch };
      saveProjectionSettings(next);
      return next;
    });
  }, []);

  const navigateStep = useCallback(
    (dir: -1 | 1) => {
      const next = stepVerse(books, book, chapter, verse, verses.length, dir);
      setBook(next.book);
      setChapter(next.chapter);
      if (next.toLastVerse) {
        setPendingLastVerse(true);
      } else {
        setPendingLastVerse(false);
        setVerse(next.verse);
      }
    },
    [books, book, chapter, verse, verses.length],
  );

  const toggleFullscreen = useCallback(() => {
    if (document.fullscreenElement) {
      void document.exitFullscreen().catch(() => {});
    } else {
      void document.documentElement.requestFullscreen?.().catch(() => {});
    }
  }, []);

  useEffect(() => {
    const onKey = (e: KeyboardEvent) => {
      const tag = (e.target as HTMLElement | null)?.tagName;
      if (tag === "INPUT" || tag === "TEXTAREA" || tag === "SELECT") return;
      if (e.key === "ArrowRight" || e.key === " " || e.key === "PageDown") {
        e.preventDefault();
        navigateStep(1);
      } else if (e.key === "ArrowLeft" || e.key === "PageUp") {
        e.preventDefault();
        navigateStep(-1);
      } else if (e.key === "b" || e.key === "B") {
        setBlackout((v) => !v);
      } else if (e.key === "c" || e.key === "C") {
        setClearText((v) => !v);
      } else if (e.key === "f" || e.key === "F") {
        toggleFullscreen();
      } else if (e.key === "Escape") {
        if (drawerOpen) setDrawerOpen(false);
        else if (blackout) setBlackout(false);
        else if (clearText) setClearText(false);
      }
    };
    window.addEventListener("keydown", onKey);
    return () => window.removeEventListener("keydown", onKey);
  }, [navigateStep, toggleFullscreen, drawerOpen, blackout, clearText]);

  const handleQuickJump = (e: React.FormEvent) => {
    e.preventDefault();
    const parsed = parseQuickRef(quickQuery, books);
    if (!parsed) {
      setQuickError(true);
      return;
    }
    setQuickError(false);
    setBook(parsed.book);
    setChapter(parsed.chapter);
    setVerse(parsed.verse);
    setQuickQuery("");
    setBlackout(false);
    setClearText(false);
  };

  const addToQueue = () => {
    const label = refLabel(books, book, chapter, verse, locale);
    const item: ProjectionQueueItem = { book, chapter, verse, tr, label };
    setQueue((prev) => {
      const next = [...prev, item];
      saveProjectionQueue(next);
      return next;
    });
  };

  const openTab = (tab: DrawerTab) => {
    setDrawerTab(tab);
    setDrawerOpen(true);
  };

  const activeVerse = verses.find((v) => v.verse === verse);
  const activeSecondVerse = settings.secondTr ? secondVerses.find((v) => v.verse === verse) : undefined;
  const refText = refLabel(books, book, chapter, verse, locale);
  const trName = translations.find((item) => item.id === tr)?.name ?? tr.toUpperCase();
  const secondTrName = translations.find((item) => item.id === settings.secondTr)?.name ?? settings.secondTr.toUpperCase();
  const solidBackdrop = SOLID_BACKDROPS.find((s) => s.id === settings.bgId);
  const fontClass =
    settings.font === "display" ? "font-display" : settings.font === "sans" ? "font-sans" : "scripture";
  const showControls = hudVisible || drawerOpen;

  return (
    <div
      onMouseMove={wakeHud}
      onClick={() => wakeHud()}
      className="projection-stage fixed inset-0 z-50 flex flex-col overflow-hidden select-none"
    >
      {/* Backdrop layer */}
      {solidBackdrop ? (
        <div aria-hidden className="absolute inset-0" style={{ background: solidBackdrop.css }} />
      ) : (
        <img
          src={settings.bgUrl || DEFAULT_PROJECTION_SETTINGS.bgUrl}
          alt=""
          aria-hidden
          className="absolute inset-0 h-full w-full object-cover transition-all duration-500"
          style={{
            filter: settings.blur > 0 ? `blur(${settings.blur}px)` : undefined,
            transform: settings.blur > 0 ? "scale(1.06)" : undefined,
          }}
        />
      )}

      {/* Adjustable dark scrim */}
      <div
        aria-hidden
        className="projection-blackout absolute inset-0 transition-opacity duration-300"
        style={{ opacity: blackout ? 1 : settings.overlay }}
      />

      {/* Top HUD */}
      <header
        onClick={(e) => e.stopPropagation()}
        className={`projection-hud relative z-30 flex flex-wrap items-center justify-between gap-2 border-b px-3 py-2.5 transition-opacity duration-300 sm:px-5 ${
          showControls ? "opacity-100" : "pointer-events-none opacity-0"
        }`}
      >
        <div className="flex items-center gap-2">
          <Link to="/" aria-label={t("projection.quit")} className="projection-btn inline-flex h-9 items-center gap-1.5 rounded-full px-3 text-xs font-medium">
            <ArrowLeft className="h-4 w-4" />
            <span className="hidden sm:inline">{t("projection.quit")}</span>
          </Link>
          <button
            type="button"
            onClick={() => openTab("passage")}
            className="projection-btn inline-flex h-9 items-center gap-1.5 rounded-full px-3 text-xs font-semibold"
          >
            <BookOpen className="h-3.5 w-3.5 text-gold" />
            <span>{refText}</span>
          </button>
        </div>

        <form onSubmit={handleQuickJump} className="relative flex-1 max-w-xs">
          <Search className="pointer-events-none absolute left-3 top-1/2 h-3.5 w-3.5 -translate-y-1/2 opacity-60" />
          <input
            type="text"
            value={quickQuery}
            onChange={(e) => { setQuickQuery(e.target.value); setQuickError(false); }}
            placeholder={t("projection.searchPlaceholder")}
            className={`w-full rounded-full border bg-card/15 py-1.5 pl-8 pr-3 text-xs text-inherit outline-none placeholder:opacity-60 focus:border-gold ${
              quickError ? "border-destructive" : "border-border/30"
            }`}
          />
        </form>

        <div className="flex items-center gap-1.5">
          <button type="button" onClick={() => openTab("backgrounds")} title={t("projection.tab.backgrounds")} className="projection-btn grid h-9 w-9 place-items-center rounded-full">
            <ImageIcon className="h-4 w-4" />
          </button>
          <button type="button" onClick={() => openTab("style")} title={t("projection.tab.style")} className="projection-btn grid h-9 w-9 place-items-center rounded-full">
            <Sliders className="h-4 w-4" />
          </button>
          <button type="button" onClick={() => openTab("queue")} title={t("projection.tab.queue")} className="projection-btn grid h-9 w-9 place-items-center rounded-full">
            <ListMusic className="h-4 w-4" />
          </button>
          <button
            type="button"
            onClick={() => setClearText((v) => !v)}
            title={t("projection.clearText")}
            className={`grid h-9 w-9 place-items-center rounded-full border transition ${clearText ? "bg-gold text-gold-foreground border-gold" : "projection-btn"}`}
          >
            <EyeOff className="h-4 w-4" />
          </button>
          <button
            type="button"
            onClick={() => setBlackout((v) => !v)}
            title={t("projection.blackout")}
            className={`grid h-9 w-9 place-items-center rounded-full border transition ${blackout ? "bg-gold text-gold-foreground border-gold" : "projection-btn"}`}
          >
            <Moon className="h-4 w-4" />
          </button>
          <button
            type="button"
            onClick={toggleFullscreen}
            title={isFs ? t("projection.exitFullscreen") : t("projection.fullscreen")}
            className="projection-btn grid h-9 w-9 place-items-center rounded-full"
          >
            {isFs ? <Minimize className="h-4 w-4" /> : <Maximize className="h-4 w-4" />}
          </button>
        </div>
      </header>

      {/* Center projection canvas */}
      <main className="relative z-10 flex flex-1 items-center justify-center px-6 py-8 sm:px-14 md:px-20">
        {!blackout && !clearText && (
          <div
            className={`w-full max-w-6xl transition-all duration-300 ${
              settings.align === "center" ? "text-center" : "text-left"
            }`}
          >
            {activeSecondVerse ? (
              <div className="grid gap-8 md:grid-cols-2">
                <div className="space-y-3">
                  <p className="projection-ref text-xs font-semibold uppercase tracking-[0.22em] opacity-90">{trName}</p>
                  <p
                    className={`projection-text leading-snug ${fontClass}`}
                    style={{ fontSize: `clamp(1.25rem, ${Math.max(20, Math.round(settings.fontSize * 0.72))}px, 4.2vw)` }}
                  >
                    {activeVerse ? stripTags(activeVerse.text) : "…"}
                  </p>
                </div>
                <div className="space-y-3">
                  <p className="projection-ref text-xs font-semibold uppercase tracking-[0.22em] opacity-90">{secondTrName}</p>
                  <p
                    className={`projection-text leading-snug ${fontClass}`}
                    style={{ fontSize: `clamp(1.25rem, ${Math.max(20, Math.round(settings.fontSize * 0.72))}px, 4.2vw)` }}
                  >
                    {stripTags(activeSecondVerse.text)}
                  </p>
                </div>
              </div>
            ) : (
              <p
                className={`projection-text leading-snug ${fontClass}`}
                style={{ fontSize: `clamp(1.4rem, ${settings.fontSize}px, 6.2vw)` }}
              >
                {activeVerse ? stripTags(activeVerse.text) : "…"}
              </p>
            )}

            {settings.showRef && (
              <p className="projection-ref mt-6 font-display text-xl tracking-wide sm:text-2xl md:text-3xl">
                {refText}
                {!activeSecondVerse && <span className="ml-2 text-sm uppercase tracking-[0.2em] opacity-80">· {trName}</span>}
              </p>
            )}
          </div>
        )}
      </main>

      {/* Bottom navigation HUD */}
      <footer
        onClick={(e) => e.stopPropagation()}
        className={`relative z-30 flex items-center justify-center gap-4 pb-5 pt-2 transition-opacity duration-300 ${
          showControls ? "opacity-100" : "pointer-events-none opacity-0"
        }`}
      >
        <button
          type="button"
          onClick={() => navigateStep(-1)}
          aria-label={t("projection.prev")}
          className="projection-btn inline-flex h-11 items-center gap-1.5 rounded-full px-4 text-xs font-semibold"
        >
          <ChevronLeft className="h-5 w-5" />
          <span className="hidden sm:inline">{t("projection.prev")}</span>
        </button>
        <span className="projection-hud rounded-full border px-4 py-2 text-xs font-semibold">
          {refText} ({verse}/{Math.max(1, verses.length)})
        </span>
        <button
          type="button"
          onClick={() => navigateStep(1)}
          aria-label={t("projection.next")}
          className="projection-btn inline-flex h-11 items-center gap-1.5 rounded-full px-4 text-xs font-semibold"
        >
          <span className="hidden sm:inline">{t("projection.next")}</span>
          <ChevronRight className="h-5 w-5" />
        </button>
      </footer>

      <ProjectionDrawer
        open={drawerOpen}
        tab={drawerTab}
        onTabChange={setDrawerTab}
        onClose={() => setDrawerOpen(false)}
        books={books}
        translations={translations}
        verses={verses}
        tr={tr}
        book={book}
        chapter={chapter}
        verse={verse}
        onChangeTr={handleChangeTr}
        onSelectRef={(b, c, v) => { setBook(b); setChapter(c); setVerse(v); setPendingLastVerse(false); }}
        settings={settings}
        onChangeSettings={updateSettings}
        queue={queue}
        onAddToQueue={addToQueue}
        onRemoveQueueItem={(idx) => {
          setQueue((prev) => {
            const next = prev.filter((_, i) => i !== idx);
            saveProjectionQueue(next);
            return next;
          });
        }}
        onClearQueue={() => { setQueue([]); saveProjectionQueue([]); }}
        onJumpQueueItem={(item) => {
          setTr(item.tr);
          setBook(item.book);
          setChapter(item.chapter);
          setVerse(item.verse);
          setBlackout(false);
          setClearText(false);
        }}
      />
    </div>
  );
}