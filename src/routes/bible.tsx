import { useEffect, useMemo, useRef, useState } from "react";
import { bookLabel } from "@/lib/book-names-ln";
import { createFileRoute, Link, useNavigate } from "@tanstack/react-router";
import { useQuery } from "@tanstack/react-query";
import { z } from "zod";
import { MeditationButton } from "@/components/bible/MeditationPlayer";
import { Check, ChevronLeft, ChevronsLeft, ChevronsRight, ChevronDown, Globe, Languages, Moon, Sun, Pause, Play, Search, Settings2, Volume2, Columns3, GraduationCap, Download } from "lucide-react";
import { useBibleAudio } from "@/hooks/useBibleAudio";
import { useHumanBibleAudio } from "@/hooks/useHumanBibleAudio";
import { HumanAudioControls } from "@/components/bible/HumanAudioControls";
import { Button } from "@/components/ui/button";
import { buildReadingPosition, canResumeChapter, nextReadingChapter, pickBottomVisibleVerse } from "@/lib/bible-reading";
import { PageLoader } from "@/components/layout/PageLoader";
import { logReading } from "@/lib/personal";
import { Sheet, SheetContent, SheetHeader, SheetTitle } from "@/components/ui/sheet";
import { Slider } from "@/components/ui/slider";
import { Switch } from "@/components/ui/switch";
import { usePreferredTranslation } from "@/lib/preferred-translation";
import { useI18n } from "@/i18n/I18nProvider";
import { useTheme } from "@/components/theme/ThemeProvider";
import { supabase } from "@/integrations/supabase/client";
import { useAuth } from "@/hooks/useAuth";
import { fontClass, useReaderSettings } from "@/hooks/useReaderSettings";
import { useChapterStudy } from "@/hooks/useStudyData";
import {
  DEFAULT_TR,
  LAST_READ_KEY,
  booksQuery,
  chapterHeadingsQuery,
  chapterNotesQuery,
  chapterQuery,
  parseReference,
  stripTags,
  translationsQuery,
  type Position,
  type Verse,
  isListedOnline,
} from "@/lib/bible";
import {
  FIRST_NT_BOOK,
  isEmbeddedTranslation,
  isNtOnlyTranslation,
  normalizeBookForTranslation,
} from "@/lib/embedded-bibles";
import { autoCacheBook, onOnlineCacheChange, registerOfflineShell } from "@/lib/offline";
import { downloadOnlineBibleInBackground } from "@/lib/online-bibles";
import { KjvTokens } from "@/components/bible/KjvTokens";
import { VerseSheet } from "@/components/bible/VerseSheet";
import { AskPassage } from "@/components/bible/AskPassage";

const searchSchema = z.object({
  t: z.string().optional(),
  b: z.coerce.number().int().min(1).max(66).optional(),
  c: z.coerce.number().int().min(1).optional(),
  v: z.coerce.number().int().min(1).optional(),
});

const LANG_LABELS: Record<string, string> = {
  fr: "Français", en: "English", hbo: "עברית — Hébreu", grc: "Ελληνικά — Grec",
  ln: "Lingala", kg: "Kikongo", lu: "Tshiluba", sw: "Kiswahili", es: "Español", pt: "Português",
  la: "Latina — Latin", arc: "Araméen", cop: "Copte", he: "עברית — Hébreu",
};
const langLabel = (code: string) => LANG_LABELS[code] ?? code.toUpperCase();

export const Route = createFileRoute("/bible")({
  staticData: { sitemap: true },
  validateSearch: searchSchema,
  head: () => ({
    meta: [
      { title: "Bible — Bible Light" },
      { name: "description", content: "Lisez la Bible (Louis Segond, Darby, Martin, Crampon, King James…) avec Strong, notes et surlignages." },
      { property: "og:title", content: "Bible — Bible Light" },
      { property: "og:description", content: "Un lecteur biblique fluide et premium, avec Strong et références croisées." },
      { property: "og:type", content: "website" },
      { name: "twitter:card", content: "summary" },
    ],
  }),
  component: BiblePage,
});

function BiblePage() {
  const { t, locale } = useI18n();
  const search = Route.useSearch();
  const navigate = useNavigate({ from: "/bible" });
  const { user } = useAuth();
  const [settings, setSettings] = useReaderSettings();
  const { theme, setTheme } = useTheme();
  const { data: books } = useQuery(booksQuery);
  const { data: translations } = useQuery(translationsQuery);
  const prefTr = usePreferredTranslation();

  // Resume last reading when no explicit position is given.
  useEffect(() => {
    if (search.b) return;
    let pos: Position | null = null;
    try {
      pos = JSON.parse(localStorage.getItem(LAST_READ_KEY) ?? "null");
    } catch {
      /* ignore */
    }
    const go = (p: Position) => navigate({ search: { t: p.t, b: p.b, c: p.c, v: p.v }, replace: true });
    if (pos) go(pos);
    else if (user) {
      supabase.from("reading_progress").select("*").maybeSingle().then(({ data }) => {
        go(data ? { t: data.translation_id, b: data.book, c: data.chapter, v: data.verse } : { t: prefTr, b: 43, c: 1 });
      });
    } else go({ t: prefTr, b: 43, c: 1 });
  }, [search.b, user, navigate, prefTr]);

  const tr = search.t ?? prefTr;
  const b = search.b ?? 43;
  const c = search.c ?? 1;
  const ntOnly = isNtOnlyTranslation(tr);
  useEffect(() => {
    if (!search.b || !ntOnly || b >= FIRST_NT_BOOK) return;
    const norm = normalizeBookForTranslation(tr, b, c);
    navigate({ search: { t: tr, b: norm.book, c: norm.chapter }, replace: true });
  }, [search.b, ntOnly, tr, b, c, navigate]);
  const book = books?.find((x) => x.num === b);
  const translation = translations?.find((x) => x.id === tr);
  const { data: verses, isLoading, error } = useQuery({ ...chapterQuery(tr, b, c), enabled: !!search.b });
  const { data: headings } = useQuery({
    ...chapterHeadingsQuery(tr, b, c),
    enabled: !!search.b && isEmbeddedTranslation(tr),
  });
  const { data: bundled } = useQuery({
    ...chapterNotesQuery(tr, b, c),
    enabled: !!search.b && isEmbeddedTranslation(tr),
  });
  const study = useChapterStudy(user?.id, b, c);
  const headerRef = useRef<HTMLDivElement>(null);
  const listRef = useRef<HTMLDivElement>(null);
  const [visibleVerse, setVisibleVerse] = useState<number | null>(null);
  const visibleVerseRef = useRef<number | null>(null);
  const programmaticScrollUntilRef = useRef(0);
  const remoteSaveTimerRef = useRef<number | null>(null);
  const lastSavedVerseRef = useRef<number | null>(null);

  const saveReadingProgress = (verseNum: number | undefined, flushRemote = false) => {
    if (!search.b) return;
    const pos: Position = buildReadingPosition(tr, b, c, verseNum);
    localStorage.setItem(LAST_READ_KEY, JSON.stringify(pos));
    if (!user) return;
    const persistRemote = () => {
      supabase
        .from("reading_progress")
        .upsert({ user_id: user.id, translation_id: tr, book: b, chapter: c, verse: pos.v ?? 1, updated_at: new Date().toISOString() })
        .then(() => undefined);
    };
    if (remoteSaveTimerRef.current !== null) {
      window.clearTimeout(remoteSaveTimerRef.current);
      remoteSaveTimerRef.current = null;
    }
    if (flushRemote) persistRemote();
    else remoteSaveTimerRef.current = window.setTimeout(persistRemote, 1200);
  };

  const measureBottomVisibleVerse = () => {
    const container = listRef.current;
    if (!container) return null;
    const viewportTop = Math.max(0, headerRef.current?.getBoundingClientRect().bottom ?? 0);
    const bottomNav = document.querySelector("nav.fixed.bottom-0");
    const navTop = bottomNav ? bottomNav.getBoundingClientRect().top : window.innerHeight;
    const viewportBottom = navTop > viewportTop ? Math.min(window.innerHeight, navTop) : window.innerHeight;
    const nodes = container.querySelectorAll<HTMLElement>("[data-v]");
    const rects = Array.from(nodes, (el) => {
      const r = el.getBoundingClientRect();
      return { verse: Number(el.dataset["v"]), top: r.top, bottom: r.bottom };
    }).filter((item) => Number.isInteger(item.verse) && item.verse >= 1);
    return pickBottomVisibleVerse(rects, viewportTop, viewportBottom);
  };

  // Save initial chapter/verse progress before scroll measurement takes over.
  useEffect(() => {
    if (!search.b) return;
    visibleVerseRef.current = null;
    lastSavedVerseRef.current = search.v ?? null;
    setVisibleVerse(null);
    saveReadingProgress(search.v, true);
  }, [tr, b, c, search.v, search.b, user]);

  // Scroll to target verse.
  const [flashVerse, setFlashVerse] = useState<number | null>(null);
  useEffect(() => {
    if (!verses) return;
    if (!search.v) {
      setFlashVerse(null);
      programmaticScrollUntilRef.current = 0;
      window.scrollTo({ top: 0 });
      return;
    }
    setFlashVerse(search.v);
    programmaticScrollUntilRef.current = performance.now() + 650;
    let raf2 = 0;
    const raf1 = requestAnimationFrame(() => {
      raf2 = requestAnimationFrame(() => {
        listRef.current?.querySelector(`[data-v="${search.v}"]`)?.scrollIntoView({ block: "center", behavior: "smooth" });
      });
    });
    const timer = window.setTimeout(() => {
      setFlashVerse((cur) => (cur === search.v ? null : cur));
    }, 2500);
    return () => {
      cancelAnimationFrame(raf1);
      cancelAnimationFrame(raf2);
      window.clearTimeout(timer);
    };
  }, [verses, search.v]);

  // Track the bottom-most visible verse on screen so "Continue reading" resumes where the eye stopped.
  useEffect(() => {
    if (!search.b || !verses?.length) return;
    let rafId = 0;
    const syncVisible = (flushRemote = false, force = false) => {
      if (!force && performance.now() < programmaticScrollUntilRef.current) return;
      const bottomVerse = measureBottomVisibleVerse();
      if (bottomVerse === null) return;
      if (visibleVerseRef.current !== bottomVerse) {
        visibleVerseRef.current = bottomVerse;
        setVisibleVerse(bottomVerse);
      }
      if (flushRemote || lastSavedVerseRef.current !== bottomVerse) {
        lastSavedVerseRef.current = bottomVerse;
        saveReadingProgress(bottomVerse, flushRemote);
      }
    };
    const scheduleSync = () => {
      if (rafId) return;
      rafId = requestAnimationFrame(() => {
        rafId = 0;
        syncVisible(false);
      });
    };
    const clearProgrammaticGuard = () => {
      programmaticScrollUntilRef.current = 0;
    };
    const onScrollEnd = () => {
      programmaticScrollUntilRef.current = 0;
      syncVisible(false, true);
    };
    const onPageLeave = () => {
      if (document.visibilityState === "hidden") syncVisible(true);
    };
    const onPageHide = () => syncVisible(true);
    const settleDelay = search.v ? 700 : 120;
    const settleTimer = window.setTimeout(() => {
      programmaticScrollUntilRef.current = 0;
      syncVisible(false, true);
    }, settleDelay);

    window.addEventListener("scroll", scheduleSync, { passive: true });
    window.addEventListener("resize", scheduleSync, { passive: true });
    window.addEventListener("scrollend", onScrollEnd, { passive: true });
    window.addEventListener("wheel", clearProgrammaticGuard, { passive: true });
    window.addEventListener("touchstart", clearProgrammaticGuard, { passive: true });
    window.addEventListener("pointerdown", clearProgrammaticGuard, { passive: true });
    document.addEventListener("visibilitychange", onPageLeave);
    window.addEventListener("pagehide", onPageHide);
    return () => {
      window.clearTimeout(settleTimer);
      if (rafId) cancelAnimationFrame(rafId);
      window.removeEventListener("scroll", scheduleSync);
      window.removeEventListener("resize", scheduleSync);
      window.removeEventListener("scrollend", onScrollEnd);
      window.removeEventListener("wheel", clearProgrammaticGuard);
      window.removeEventListener("touchstart", clearProgrammaticGuard);
      window.removeEventListener("pointerdown", clearProgrammaticGuard);
      document.removeEventListener("visibilitychange", onPageLeave);
      window.removeEventListener("pagehide", onPageHide);
      if (performance.now() >= programmaticScrollUntilRef.current) {
        syncVisible(true, true);
      } else if (remoteSaveTimerRef.current !== null) {
        window.clearTimeout(remoteSaveTimerRef.current);
        remoteSaveTimerRef.current = null;
      }
    };
  }, [tr, b, c, search.b, search.v, verses, user]);

  const [picker, setPicker] = useState(false);
  const [pickBook, setPickBook] = useState<number | null>(null);
  const [pickChapter, setPickChapter] = useState<number | null>(null);
  const [panel, setPanel] = useState(false);
  const [selected, setSelected] = useState<Verse | null>(null);
  const { data: pickVerses, isLoading: pickVersesLoading } = useQuery({
    ...chapterQuery(tr, pickBook ?? b, pickChapter ?? c),
    enabled: picker && pickBook !== null && pickChapter !== null,
  });
  const [trOpen, setTrOpen] = useState(false);
  const trRef = useRef<HTMLDivElement>(null);
  useEffect(() => {
    if (!trOpen) return;
    const onDown = (e: PointerEvent) => {
      if (!trRef.current?.contains(e.target as Node)) setTrOpen(false);
    };
    document.addEventListener("pointerdown", onDown);
    return () => document.removeEventListener("pointerdown", onDown);
  }, [trOpen]);
  const [word, setWord] = useState<string | null>(null);
  const [goto, setGoto] = useState("");
  const [audioOpen, setAudioOpen] = useState(false);
  const [voiceMode, setVoiceMode] = useState<"device" | "human">("device");
  const [versePicker, setVersePicker] = useState(false);
  const [bookQuery, setBookQuery] = useState("");
  const [searchCollapsed, setSearchCollapsed] = useState(false);
  useEffect(() => {
    let previous = window.scrollY;
    let layoutSettlesAt = 0;
    let collapsed = false;
    const onScroll = () => {
      const current = window.scrollY;
      if (performance.now() >= layoutSettlesAt) {
        const desired = current <= 8 ? false : Math.abs(current - previous) >= 4 ? current > previous : collapsed;
        if (desired !== collapsed) {
          collapsed = desired;
          setSearchCollapsed(desired);
          // Removing the form changes scroll anchoring; ignore that synthetic reversal.
          layoutSettlesAt = performance.now() + 200;
        }
      }
      previous = current;
    };
    window.addEventListener("scroll", onScroll, { passive: true });
    return () => window.removeEventListener("scroll", onScroll);
  }, []);

  const goChapter = (nb: number, nc: number) => navigate({ search: { t: tr, b: nb, c: nc } });
  const goToVerse = (nb: number, nc: number, nv?: number) => {
    const pos = buildReadingPosition(tr, nb, nc, nv);
    localStorage.setItem(LAST_READ_KEY, JSON.stringify(pos));
    navigate({ search: nv ? { t: tr, b: nb, c: nc, v: nv } : { t: tr, b: nb, c: nc } });
  };
  const selectVerse = (v: Verse, strongId: string | null = null) => {
    setWord(strongId);
    setSelected(v);
  };
  const prev = () => {
    const minBook = ntOnly ? FIRST_NT_BOOK : 1;
    if (c > 1) goChapter(b, c - 1);
    else if (b > minBook) goChapter(b - 1, books?.find((x) => x.num === b - 1)?.chapters ?? 1);
  };
  const next = () => {
    if (book && c < book.chapters) goChapter(b, c + 1);
    else if (b < 66) goChapter(b + 1, 1);
  };

  const submitGoto = (e: React.FormEvent) => {
    e.preventDefault();
    if (!books || !goto.trim()) return;
    const ref = parseReference(goto, books);
    if (ref) navigate({ search: { t: tr, b: ref.book, c: ref.chapter, v: ref.verse } });
    else navigate({ to: "/recherche", search: { q: goto, t: tr } });
    setGoto("");
  };

  useEffect(() => { registerOfflineShell(); }, []);
  useEffect(() => {
    if (translation?.online) {
      void downloadOnlineBibleInBackground(translation.id);
    } else {
      void autoCacheBook(translation as never, b);
    }
  }, [translation, b]);
  const [cachedOnline, setCachedOnline] = useState<string[]>([]);
  useEffect(() => onOnlineCacheChange(setCachedOnline), []);
  const offlineTranslations = useMemo(() => (translations ?? []).filter((x) => !isListedOnline(x)), [translations]);
  const onlineTranslations = useMemo(() => (translations ?? []).filter((x) => isListedOnline(x)), [translations]);

  const autoplay = useRef<{ source: string; target: string } | null>(null);
  const chapterId = `${tr}.${b}.${c}`;
  const audio = useBibleAudio({
    id: chapterId,
    texts: verses?.map((v) => stripTags(v.text)) ?? [],
    lang: translation?.language ?? "fr",
    title: `${book ? bookLabel(book, locale) : ""} ${c}`,
    onChapterEnd: () => {
      const following = book ? nextReadingChapter(b, c, book.chapters) : null;
      if (!following) { autoplay.current = null; return; }
      autoplay.current = { source: chapterId, target: `${tr}.${following.b}.${following.c}` };
      void goChapter(following.b, following.c).catch(() => { autoplay.current = null; });
    },
  });
  useEffect(() => {
    const pending = autoplay.current;
    if (!pending) return;
    if (!audio.continuous || (chapterId !== pending.source && chapterId !== pending.target) || error) {
      autoplay.current = null;
      return;
    }
    if (canResumeChapter(pending.target, chapterId, verses?.length ?? 0, audio.continuous)) {
      autoplay.current = null;
      audio.speakFrom(0);
    }
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [chapterId, verses, audio.continuous, error]);

  const stopReading = () => { autoplay.current = null; audio.stop(); };
  const humanAudio = useHumanBibleAudio({
    lang: translation?.language ?? "fr",
    book: b,
    chapter: c,
    title: `${book ? bookLabel(book, locale) : ""} ${c}`,
    onChapterEnd: () => {
      const following = book ? nextReadingChapter(b, c, book.chapters) : null;
      if (following) void goChapter(following.b, following.c).catch(() => humanAudio.stop());
      return following;
    },
  });
  const selectVoice = (mode: "device" | "human") => {
    stopReading();
    humanAudio.stop();
    setVoiceMode(mode);
  };
  const hideSearch = searchCollapsed || audio.playing || humanAudio.playing || autoplay.current !== null;

  // Reading time log (stats).
  useEffect(() => {
    if (!search.b) return;
    const start = Date.now();
    return () => {
      const secs = Math.min(1800, Math.round((Date.now() - start) / 1000));
      if (secs >= 5) void logReading(b, c, secs);
    };
  }, [b, c, search.b]);

  const isKjv = !!translation?.has_strongs;
  const bookName = book ? bookLabel(book, locale) : "";
  const grouped = useMemo(() => ({ OT: books?.filter((x) => x.testament === "OT") ?? [], NT: books?.filter((x) => x.testament === "NT") ?? [] }), [books]);
  const visibleTestaments: readonly ("OT" | "NT")[] = ntOnly ? ["NT"] : ["OT", "NT"];

  const atStart = b <= (ntOnly ? FIRST_NT_BOOK : 1) && c === 1;
  const atEnd = b === 66 && !!book && c >= book.chapters;
  const iconBtn = "grid h-9 w-9 shrink-0 place-items-center rounded-full text-muted-foreground transition-colors hover:bg-accent hover:text-foreground";

  return (
    <div className="mx-auto w-full max-w-2xl px-4 pb-32 pt-0">
      {/* Top bar + chapter navigation */}
      <div ref={headerRef} className="sticky top-0 z-20 -mx-4 mb-2 bg-background/95 backdrop-blur">
        <div className="flex items-center gap-1 border-b border-border px-4 py-2">
          <h1 className="min-w-0 flex-1 truncate font-display text-lg font-semibold">
            <span className="sr-only">Bible — {bookName} {c} · </span>
            {book ? (book.testament === "OT" ? t("reader.ot") : t("reader.nt")) : ""}
          </h1>
          <div ref={trRef} className="relative shrink-0">
            <button
              type="button"
              onClick={() => setTrOpen((o) => !o)}
              aria-label="Traduction"
              aria-expanded={trOpen}
              className="flex max-w-[9rem] items-center gap-1.5 rounded-full border border-gold/40 bg-card px-3 py-1.5 text-xs font-semibold shadow-sm transition-colors hover:border-gold sm:max-w-[11rem]"
            >
              <Languages className="h-3.5 w-3.5 shrink-0 text-gold" />
              <span className="truncate">{translation?.name ?? "…"}</span>
              <ChevronDown className={`h-3.5 w-3.5 shrink-0 text-gold transition-transform ${trOpen ? "rotate-180" : ""}`} />
            </button>
            {trOpen ? (
              <div className="fixed inset-x-3 top-14 z-50 max-h-[calc(100dvh-8rem)] overflow-y-auto overscroll-contain rounded-xl border border-gold/25 bg-card shadow-2xl sm:absolute sm:inset-x-auto sm:right-0 sm:top-full sm:mt-2 sm:max-h-[70vh] sm:w-72">
                <div className="border-b border-gold/25 bg-muted/60 px-3 py-2 text-[11px] font-bold uppercase tracking-wider text-foreground">
                  {t("reader.versions_offline")}
                </div>
                {Object.entries(
                  offlineTranslations.reduce<Record<string, typeof offlineTranslations>>((acc, x) => {
                    (acc[x.language] ??= []).push(x);
                    return acc;
                  }, {}),
                ).map(([lang, list]) => (
                  <div key={`off-${lang}`}>
                    <div className="sticky top-0 border-b border-border/60 bg-card px-3 py-1.5 text-[10px] font-bold uppercase tracking-widest text-gold">
                      {langLabel(lang)}
                    </div>
                    {list?.map((x) => (
                      <button
                        key={x.id}
                        type="button"
                        onClick={() => { setTrOpen(false); navigate({ search: { ...search, t: x.id } }); }}
                        className={`flex w-full items-center gap-2 px-3 py-2.5 text-left text-sm transition-colors hover:bg-accent/60 ${x.id === tr ? "bg-gold/10 font-semibold" : ""}`}
                      >
                        <span className="min-w-0 flex-1 truncate">{x.name}</span>
                        {x.has_strongs ? <span className="shrink-0 rounded border border-gold/40 px-1 text-[9px] font-bold text-gold">Strong</span> : null}
                        {x.id === tr ? <Check className="h-4 w-4 shrink-0 text-gold" /> : null}
                      </button>
                    ))}
                  </div>
                ))}
                {onlineTranslations.length > 0 ? (
                  <>
                    <div className="border-y border-gold/25 bg-muted/60 px-3 py-2">
                      <p className="flex items-center gap-1.5 text-[11px] font-bold uppercase tracking-wider text-foreground">
                        <Globe className="h-3.5 w-3.5 text-gold" />
                        {t("reader.versions_online")}
                      </p>
                      <p className="mt-0.5 text-[10px] text-muted-foreground">{t("reader.versions_online_hint")}</p>
                    </div>
                    {Object.entries(
                      onlineTranslations.reduce<Record<string, typeof onlineTranslations>>((acc, x) => {
                        (acc[x.language] ??= []).push(x);
                        return acc;
                      }, {}),
                    ).map(([lang, list]) => (
                      <div key={`on-${lang}`}>
                        <div className="sticky top-0 border-b border-border/60 bg-card px-3 py-1.5 text-[10px] font-bold uppercase tracking-widest text-gold">
                          {langLabel(lang)}
                        </div>
                        {list?.map((x) => {
                          const isCached = cachedOnline.includes(x.id);
                          return (
                            <button
                              key={x.id}
                              type="button"
                              onClick={() => { setTrOpen(false); navigate({ search: { ...search, t: x.id } }); }}
                              className={`flex w-full items-center gap-2 px-3 py-2.5 text-left text-sm transition-colors hover:bg-accent/60 ${x.id === tr ? "bg-gold/10 font-semibold" : ""}`}
                            >
                              <span className="min-w-0 flex-1 truncate">{x.name}</span>
                              {isCached ? (
                                <span className="shrink-0 rounded border border-emerald-600/30 bg-emerald-600/10 px-1.5 py-0.5 text-[9px] font-semibold text-emerald-700 dark:text-emerald-400">
                                  {t("reader.cached_offline")}
                                </span>
                              ) : (
                                <Globe className="h-3.5 w-3.5 shrink-0 text-muted-foreground" />
                              )}
                              {x.id === tr ? <Check className="h-4 w-4 shrink-0 text-gold" /> : null}
                            </button>
                          );
                        })}
                      </div>
                    ))}
                  </>
                ) : null}
              </div>
            ) : null}
          </div>
          <button type="button" onClick={() => setTheme(theme === "dark" ? "light" : "dark")} aria-label={t("reader.dark")} title={t("reader.dark")} className={iconBtn}>
            {theme === "dark" ? <Sun className="h-[18px] w-[18px]" /> : <Moon className="h-[18px] w-[18px]" />}
          </button>
          <button type="button" onClick={() => setAudioOpen(true)} aria-label={t("reader.audio")} className={`${iconBtn} ${audio.playing ? "text-gold" : ""}`}>
            <Volume2 className="h-[18px] w-[18px]" />
          </button>
          <MeditationButton className={iconBtn} />
          <Link to="/passage" search={{ b, c }} aria-label={t("study.study_btn")} className={`${iconBtn} hidden sm:grid`}>
            <GraduationCap className="h-[18px] w-[18px]" />
          </Link>
          <Link to="/interlineaire" search={{ b, c }} aria-label={t("interlinear.open")} title={t("interlinear.title")} className={`${iconBtn} hidden sm:grid`}>
            <Languages className="h-[18px] w-[18px]" />
          </Link>
          <Link to="/comparer" search={{ b, c }} aria-label={t("reader.compare")} className={`${iconBtn} hidden sm:grid`}>
            <Columns3 className="h-[18px] w-[18px]" />
          </Link>
          <button type="button" onClick={() => setPanel(true)} aria-label={t("reader.settings")} className={iconBtn}>
            <Settings2 className="h-[18px] w-[18px]" />
          </button>
        </div>
        <div className="flex items-center gap-2 border-b border-border bg-card/70 px-2 py-1.5">
          <button type="button" onClick={prev} disabled={atStart} aria-label={t("reader.prev")} className="grid h-11 w-11 place-items-center rounded-full text-primary transition-colors hover:bg-accent disabled:opacity-30 dark:text-gold">
            <ChevronsLeft className="h-6 w-6" />
          </button>
          <div className="flex min-w-0 flex-1 flex-col items-center leading-tight">
            <button type="button" onClick={() => { setPickBook(null); setPickChapter(null); setBookQuery(""); setPicker(true); }} className="max-w-full truncate rounded px-2 font-display text-base font-semibold hover:text-gold">
              {bookName}
            </button>
            <div className="flex items-center gap-1 text-sm text-muted-foreground">
              <button type="button" onClick={() => { setPickBook(b); setPickChapter(null); setPicker(true); }} className="rounded px-1.5 hover:text-foreground">
                {t("reader.chapter")} {c}/{book?.chapters ?? "…"}
              </button>
              {verses?.length ? (
                <>
                  <span aria-hidden>·</span>
                  <button type="button" onClick={() => setVersePicker(true)} className="rounded px-1.5 hover:text-foreground">
                    {t("audio.verse")} {visibleVerse ?? search.v ?? 1}
                  </button>
                </>
              ) : null}
            </div>
          </div>
          <button type="button" onClick={next} disabled={atEnd} aria-label={t("reader.next")} className="grid h-11 w-11 place-items-center rounded-full text-primary transition-colors hover:bg-accent disabled:opacity-30 dark:text-gold">
            <ChevronsRight className="h-6 w-6" />
          </button>
        </div>
        {!hideSearch ? <form onSubmit={submitGoto} className="mx-4 my-2 flex items-center gap-2 rounded-full border border-border bg-card px-3 py-1">
          <Search className="h-4 w-4 text-muted-foreground" />
          <input value={goto} onChange={(e) => setGoto(e.target.value)} placeholder={t("reader.goto")} className="min-w-0 flex-1 bg-transparent text-sm outline-none" />
        </form> : null}
      </div>

      {isKjv ? <p className="mb-4 text-xs text-muted-foreground">{t("reader.strong_hint")}</p> : null}

      {/* Text */}
      <div ref={listRef} dir={translation?.language === "he" ? "rtl" : undefined} lang={translation?.language === "he" ? "hbo" : translation?.language === "grc" ? "grc" : undefined} className={`${fontClass(settings.font)} text-foreground`} style={{ fontSize: settings.size, lineHeight: settings.spacing }}>
        {isLoading || !search.b ? <PageLoader /> : null}
        {error ? (
          (error as Error).message === "ONLINE_REQUIRED" ? (
            <div className="card-premium my-8 space-y-3 p-5 text-center font-sans">
              <Globe className="mx-auto h-6 w-6 text-gold" />
              <p className="text-sm text-foreground">{t("reader.online_required")}</p>
              <button
                type="button"
                onClick={() => navigate({ search: { ...search, t: DEFAULT_TR } })}
                className="rounded-full bg-primary px-4 py-2 text-xs font-semibold text-primary-foreground"
              >
                {t("reader.switch_offline")}
              </button>
            </div>
          ) : (
            <p className="text-sm text-destructive">{t("common.error")}</p>
          )
        ) : null}
        {bundled?.intro && verses && verses.length > 0 ? (
          <details className="mb-3 rounded-xl border border-border bg-card px-3 py-2 font-sans text-[0.85em] leading-relaxed">
            <summary className="cursor-pointer font-semibold text-gold">{t("reader.book_intro")}</summary>
            <p className="mt-2 whitespace-pre-line text-muted-foreground">{bundled.intro}</p>
          </details>
        ) : null}
        {verses?.map((v) => {
          const hl = study.data?.highlights.get(v.verse);
          const note = study.data?.notes.get(v.verse);
          const bm = study.data?.bookmarks.has(v.verse);
          const heading = headings?.[v.verse];
          const studyNotes = bundled?.notes[v.verse];
          return (
            <div key={v.verse}>
              {heading ? (
                <h3 className="mt-5 mb-1 px-2 font-display text-[0.95em] font-semibold tracking-tight text-gold">
                  {heading}
                </h3>
              ) : null}
              <div
                data-v={v.verse}
                role="button"
                tabIndex={0}
                onClick={() => selectVerse(v)}
                onKeyDown={(e) => e.key === "Enter" && selectVerse(v)}
                className={`flex cursor-pointer gap-3 whitespace-pre-wrap border-b border-l-2 border-b-border/60 px-2 py-3 transition-colors duration-700 last:border-b-0 hover:bg-accent/40 ${flashVerse === v.verse ? "border-l-gold bg-accent/60" : "border-l-transparent"}`}
                style={hl ? { background: `var(--hl-${hl})` } : undefined}
              >
                <div className="min-w-0 flex-1">
                  {isKjv ? <KjvTokens raw={v.text} onWord={(id) => selectVerse(v, id)} /> : v.text}
                </div>
                {settings.numbers ? (
                  <span className="shrink-0 select-none pt-0.5 font-sans text-[0.62em] font-semibold leading-none text-muted-foreground">
                    {v.verse}
                    {bm ? <span className="block text-gold">★</span> : null}
                    {note ? <span className="block text-gold">✎</span> : null}
                  </span>
                ) : null}
              </div>
              {studyNotes ? (
                <details className="mx-2 mb-2 font-sans text-[0.78em] leading-relaxed text-muted-foreground">
                  <summary className="cursor-pointer py-1 font-semibold text-gold">
                    {t("reader.study_notes")} ({studyNotes.length})
                  </summary>
                  <ul className="space-y-1.5 border-l-2 border-gold/40 pl-3">
                    {studyNotes.map((text, i) => (
                      <li key={i}>{text}</li>
                    ))}
                  </ul>
                </details>
              ) : null}
            </div>
          );
        })}
      </div>

      {!isLoading && !error && verses && verses.length === 0 ? (
        <div className="py-16 text-center">
          <p className="font-display text-xl text-foreground">{t("reader.pending")}</p>
          <p className="mt-2 text-sm text-muted-foreground">{t("reader.pending.hint")}</p>
        </div>
      ) : null}

      {translation ? (
        <p className="mt-8 text-[11px] text-muted-foreground">
          {translation.name} — {t("reader.license")} : {translation.license}
        </p>
      ) : null}

      {book && verses?.length ? (
        <AskPassage
          reference={`${bookLabel(book, locale)} ${c}${search.v ? `:${search.v}` : ""}`}
          translation={tr}
        />
      ) : null}


      {/* Book / chapter / verse picker */}
      <Sheet open={picker} onOpenChange={(open) => { setPicker(open); if (!open) setPickChapter(null); }}>
        <SheetContent side="bottom" className="max-h-[85vh] overflow-y-auto">
          <SheetHeader>
            <SheetTitle className="font-display text-2xl">
              {pickBook && pickChapter
                ? `${(() => { const pb = books?.find((x) => x.num === pickBook); return pb ? bookLabel(pb, locale) : ""; })()} ${pickChapter} — ${t("audio.verse")}`
                : pickBook
                  ? `${(() => { const pb = books?.find((x) => x.num === pickBook); return pb ? bookLabel(pb, locale) : ""; })()} — ${t("reader.chapter")}`
                  : t("reader.books")}
            </SheetTitle>
          </SheetHeader>
          {pickBook && pickChapter ? (
            <div className="mx-auto max-w-lg space-y-3 p-4">
              <div className="flex items-center justify-between gap-2">
                <button type="button" onClick={() => setPickChapter(null)} className="inline-flex items-center gap-1 rounded-full border border-border px-3 py-1.5 text-xs font-medium hover:border-gold">
                  <ChevronLeft className="h-3.5 w-3.5" /> {t("reader.chapter")}
                </button>
                <button
                  type="button"
                  onClick={() => { goToVerse(pickBook, pickChapter, 1); setPicker(false); setPickBook(null); setPickChapter(null); }}
                  className="rounded-full border border-gold/40 px-3 py-1.5 text-xs font-semibold text-gold hover:bg-gold/10"
                >
                  {t("reader.chapter")} {pickChapter}
                </button>
              </div>
              {pickVersesLoading ? (
                <PageLoader />
              ) : (
                <div className="grid grid-cols-6 gap-2">
                  {pickVerses?.map((v) => (
                    <button
                      key={v.verse}
                      type="button"
                      onClick={() => { goToVerse(pickBook, pickChapter, v.verse); setPicker(false); setPickBook(null); setPickChapter(null); }}
                      className={`rounded-lg border py-2 text-sm ${pickBook === b && pickChapter === c && search.v === v.verse ? "border-gold bg-accent font-semibold" : "border-border"}`}
                    >
                      {v.verse}
                    </button>
                  ))}
                </div>
              )}
            </div>
          ) : pickBook ? (
            <div className="mx-auto max-w-lg space-y-3 p-4">
              <button type="button" onClick={() => setPickBook(null)} className="inline-flex items-center gap-1 rounded-full border border-border px-3 py-1.5 text-xs font-medium hover:border-gold">
                <ChevronLeft className="h-3.5 w-3.5" /> {t("reader.books")}
              </button>
              <div className="grid grid-cols-6 gap-2">
                {Array.from({ length: books?.find((x) => x.num === pickBook)?.chapters ?? 0 }, (_, i) => i + 1).map((n) => (
                  <button
                    key={n}
                    type="button"
                    onClick={() => setPickChapter(n)}
                    className={`rounded-lg border py-2 text-sm ${pickBook === b && n === c ? "border-gold bg-accent font-semibold" : "border-border"}`}
                  >
                    {n}
                  </button>
                ))}
              </div>
            </div>
          ) : (
            <div className="mx-auto max-w-lg space-y-5 p-4">
              <input value={bookQuery} onChange={(e) => setBookQuery(e.target.value)} placeholder={`${t("reader.books")}…`} aria-label={t("reader.books")} className="w-full rounded-full border border-border bg-card px-4 py-2 text-sm outline-none focus:border-gold" />
              {visibleTestaments.map((g) => {
                const q = bookQuery.trim().toLowerCase();
                const list = grouped[g].filter((x) => !q || x.name_fr.toLowerCase().includes(q) || x.name_en.toLowerCase().includes(q));
                if (!list.length) return null;
                return (
                <div key={g}>
                  <p className="mb-2 text-xs font-semibold uppercase tracking-[0.18em] text-muted-foreground">{g === "OT" ? t("reader.ot") : t("reader.nt")}</p>
                  <div className="grid grid-cols-2 gap-2">
                    {list.map((x) => (
                      <button
                        key={x.num}
                        type="button"
                        onClick={() => setPickBook(x.num)}
                        className={`truncate rounded-lg border px-3 py-2 text-left text-sm ${x.num === b ? "border-gold bg-accent" : "border-border"}`}
                      >
                        {bookLabel(x, locale)}
                      </button>
                    ))}
                  </div>
                </div>
                );
              })}
            </div>
          )}
        </SheetContent>
      </Sheet>

      {/* Verse picker */}
      <Sheet open={versePicker} onOpenChange={setVersePicker}>
        <SheetContent side="bottom" className="max-h-[75vh] overflow-y-auto">
          <SheetHeader>
            <SheetTitle className="font-display text-2xl">{bookName} {c} — {t("audio.verse")}</SheetTitle>
          </SheetHeader>
          <div className="mx-auto grid max-w-lg grid-cols-6 gap-2 p-4">
            {verses?.map((v) => (
              <button key={v.verse} type="button" onClick={() => { goToVerse(b, c, v.verse); setVersePicker(false); }} className={`rounded-lg border py-2 text-sm ${search.v === v.verse ? "border-gold bg-accent font-semibold" : "border-border"}`}>
                {v.verse}
              </button>
            ))}
          </div>
        </SheetContent>
      </Sheet>

      {/* Display settings */}
      <Sheet open={panel} onOpenChange={setPanel}>
        <SheetContent side="bottom">
          <SheetHeader>
            <SheetTitle className="font-display text-2xl">{t("reader.settings")}</SheetTitle>
          </SheetHeader>
          <div className="mx-auto max-w-lg space-y-6 p-4">
            <div>
              <p className="mb-3 text-sm">{t("reader.size")} · {settings.size}px</p>
              <Slider min={14} max={30} step={1} value={[settings.size]} onValueChange={([v]) => setSettings({ size: v ?? 19 })} />
            </div>
            <div>
              <p className="mb-3 text-sm">{t("reader.spacing")} · {settings.spacing.toFixed(1)}</p>
              <Slider min={1.3} max={2.4} step={0.1} value={[settings.spacing]} onValueChange={([v]) => setSettings({ spacing: v ?? 1.8 })} />
            </div>
            <div>
              <p className="mb-2 text-sm">{t("reader.font")}</p>
              <div className="grid grid-cols-3 gap-2">
                {(["serif", "sans", "display"] as const).map((f) => (
                  <button key={f} type="button" onClick={() => setSettings({ font: f })} className={`rounded-lg border py-2 ${fontClass(f)} ${settings.font === f ? "border-gold bg-accent" : "border-border"}`}>
                    {t(`reader.font.${f}`)}
                  </button>
                ))}
              </div>
            </div>
            <label className="flex items-center justify-between text-sm">
              {t("reader.numbers")}
              <Switch checked={settings.numbers} onCheckedChange={(v) => setSettings({ numbers: v })} />
            </label>
            <label className="flex items-center justify-between text-sm">
              {t("reader.dark")}
              <Switch checked={theme === "dark"} onCheckedChange={(v) => setTheme(v ? "dark" : "light")} />
            </label>
            <Link
              to="/interlineaire"
              search={{ b, c }}
              onClick={() => setPanel(false)}
              className="flex items-center justify-between rounded-xl border border-border px-4 py-3 text-sm font-medium transition hover:border-gold"
            >
              <span className="inline-flex items-center gap-2">
                <Languages className="h-4 w-4 text-gold" /> {t("interlinear.title")}
              </span>
              <span className="text-xs text-muted-foreground">{bookName} {c}</span>
            </Link>
          </div>
        </SheetContent>
      </Sheet>

      {/* Audio player */}
      <Sheet open={audioOpen} onOpenChange={setAudioOpen}>
        <SheetContent side="bottom" className="max-h-[85dvh] overflow-y-auto">
          <SheetHeader>
            <SheetTitle className="font-display text-2xl">{t("audio.title")} — {bookName} {c}</SheetTitle>
          </SheetHeader>
          <div className="mx-auto max-w-lg space-y-5 p-4">
            <div className="grid grid-cols-2 gap-2" role="group" aria-label={t("audio.voice_type")}>
              <Button variant={voiceMode === "device" ? "default" : "outline"} aria-pressed={voiceMode === "device"} onClick={() => selectVoice("device")} className="h-auto whitespace-normal">{t("audio.device")}</Button>
              <Button variant={voiceMode === "human" ? "default" : "outline"} aria-pressed={voiceMode === "human"} onClick={() => selectVoice("human")} className="h-auto whitespace-normal">{t("audio.human")}</Button>
            </div>
            {voiceMode === "human" ? <HumanAudioControls audio={humanAudio} onPlay={() => { stopReading(); humanAudio.play(); }} /> : <>
            <div className="flex items-center gap-3">
              <button type="button" onClick={() => (audio.playing || autoplay.current ? stopReading() : audio.play())} aria-label={audio.playing ? t("reader.audio.stop") : t("reader.audio")} className="grid h-14 w-14 place-items-center rounded-full bg-primary text-primary-foreground">
                {audio.playing ? <Pause className="h-6 w-6" /> : <Play className="h-6 w-6" />}
              </button>
              <div className="text-sm">
                <p>{audio.playing ? `${t("audio.verse")} ${audio.index + 1} / ${verses?.length ?? 0}` : t("audio.resume_hint")}</p>
                {audio.sleepAt ? <p className="text-xs text-gold">{t("audio.sleep_on")} {new Date(audio.sleepAt).toLocaleTimeString([], { hour: "2-digit", minute: "2-digit" })}</p> : null}
              </div>
            </div>
            <div>
              <p className="mb-2 text-sm">{t("audio.speed")} · {audio.rate.toFixed(2)}×</p>
              <div className="grid grid-cols-6 gap-2">
                {[0.75, 0.9, 1, 1.15, 1.3, 1.5].map((r) => (
                  <button key={r} type="button" onClick={() => audio.setRate(r)} className={`rounded-lg border py-1.5 text-xs ${audio.rate === r ? "border-gold bg-accent" : "border-border"}`}>{r}×</button>
                ))}
              </div>
            </div>
            <label className="flex items-center justify-between text-sm">
              {t("audio.continuous")}
              <Switch checked={audio.continuous} onCheckedChange={audio.setContinuous} />
            </label>
            <div>
              <p className="mb-2 text-sm">{t("audio.sleep")}</p>
              <div className="grid grid-cols-5 gap-2">
                {[null, 10, 20, 30, 60].map((m) => (
                  <button key={m ?? 0} type="button" onClick={() => audio.setSleep(m)} className={`rounded-lg border py-1.5 text-xs ${(m === null && !audio.sleepAt) ? "border-gold bg-accent" : "border-border"}`}>{m ? `${m} min` : t("audio.off")}</button>
                ))}
              </div>
            </div>
            <p className="text-xs text-muted-foreground">{t("audio.note")}</p>
            </>}
            <Link to="/hors-ligne" className="inline-flex items-center gap-2 text-xs underline"><Download className="h-3.5 w-3.5" />{t("offline.title")}</Link>
          </div>
        </SheetContent>
      </Sheet>

      <VerseSheet
        verse={selected}
        translation={tr}
        translationName={translation?.name ?? ""}
        signedIn={!!user}
        initialWord={word}
        highlight={selected ? study.data?.highlights.get(selected.verse) : undefined}
        bookmarked={!!(selected && study.data?.bookmarks.has(selected.verse))}
        note={selected ? study.data?.notes.get(selected.verse) : undefined}
        onHighlight={(color) => selected && study.setHighlight.mutate({ verse: selected.verse, color })}
        onBookmark={(on) => selected && study.toggleBookmark.mutate({ verse: selected.verse, on })}
        onSaveNote={(content) => selected && study.saveNote.mutate({ verse: selected.verse, content })}
        onClose={() => { setSelected(null); setWord(null); }}
      />
    </div>
  );
}
