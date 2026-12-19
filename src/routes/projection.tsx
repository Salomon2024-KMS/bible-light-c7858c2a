import { createFileRoute, Link } from "@tanstack/react-router";
import { useQuery, useQueryClient } from "@tanstack/react-query";
import { useCallback, useEffect, useRef, useState } from "react";
import { z } from "zod";
import {
  ArrowLeft,
  BookOpen,
  ChevronLeft,
  ChevronRight,
  EyeOff,
  ListMusic,
  Maximize,
  Minimize,
  Moon,
  Search,
  MonitorPlay,
  Radio,
  Send,
  SlidersHorizontal,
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
  loadProjectionSettings,
  parseQuickRef,
  saveProjectionSettings,
  stepVerse,
  type ProjectionSettings,
} from "@/lib/projection";
import { Button } from "@/components/ui/button";
import { Popover, PopoverContent, PopoverTrigger } from "@/components/ui/popover";
import { ProjectionItemEditor } from "@/components/projection/ProjectionItemEditor";
import { ProjectionCanvas } from "@/components/projection/ProjectionCanvas";
import { openProjectionChannel, type ProjectionFrame } from "@/lib/projection-sync";
import { ProjectionDrawer, type DrawerTab } from "@/components/projection/ProjectionDrawer";
import { ProjectionRemoteControls } from "@/components/projection/ProjectionRemoteControls";
import { useRemoteProjection } from "@/hooks/useRemoteProjection";
import { ProjectionProgramPanel } from "@/components/projection/ProjectionProgram";
import { ProjectionDisplay } from "@/components/projection/ProjectionDisplay";
import { ProjectionMediaGallery } from "@/components/projection/ProjectionMediaGallery";
import {
  importProjectionImage,
  loadProgram,
  saveProgram,
  loadProjectionMedia,
  saveProjectionMedia,
  resolveProgramFrame,
  moveProgramItem,
  updateProgramPresentation,
  upsertProgramItem,
  type ProgramItem,
  type ProjectionMedia,
  type ProjectionProgram,
} from "@/lib/projection-program";
import { useAuth } from "@/hooks/useAuth";

const searchSchema = z.object({
  t: z.string().optional(),
  b: z.coerce.number().int().min(1).max(66).optional(),
  c: z.coerce.number().int().min(1).optional(),
  v: z.coerce.number().int().min(1).optional(),
  share: z.boolean().optional(),
  item: z.string().optional(),
});

export const Route = createFileRoute("/projection")({
  staticData: { sitemap: true },
  validateSearch: searchSchema,
  head: () => ({
    meta: [
      { title: "Projection Bible Light" },
      {
        name: "description",
        content:
          "Projetez les versets bibliques en plein écran sur vidéoprojecteur ou télévision avec 174 arrière-plans haute définition.",
      },
      { property: "og:title", content: "Projection Bible Light" },
      {
        property: "og:description",
        content:
          "Mode projection plein écran pour cultes, prédications et écrans d'église, avec double version et arrière-plans.",
      },
      { property: "og:type", content: "website" },
      { name: "twitter:card", content: "summary_large_image" },
    ],
  }),
  component: ProjectionPage,
});

function ProjectionPage() {
  const { t, locale } = useI18n();
  const { user } = useAuth();
  const queryClient = useQueryClient();
  const search = Route.useSearch();
  const preferredTr = usePreferredTranslation() || DEFAULT_TR;

  const [tr, setTr] = useState(search.t ?? preferredTr);
  const [book, setBook] = useState(search.b ?? 43);
  const [chapter, setChapter] = useState(search.c ?? 3);
  const [verse, setVerse] = useState(search.v ?? 16);

  const handleChangeTr = useCallback(
    (nextTr: string) => {
      setTr(nextTr);
      const norm = normalizeBookForTranslation(nextTr, book, chapter);
      if (norm.book !== book) {
        setBook(norm.book);
        setChapter(norm.chapter);
        setVerse(1);
        setPendingLastVerse(false);
      }
    },
    [book, chapter],
  );
  const [pendingLastVerse, setPendingLastVerse] = useState(false);

  const [settings, setSettings] = useState<ProjectionSettings>(DEFAULT_PROJECTION_SETTINGS);
  const [program, setProgram] = useState<ProjectionProgram>({ name: "", items: [] });
  const [media, setMedia] = useState<ProjectionMedia[]>([]);
  const [activeProgramItem, setActiveProgramItem] = useState<ProgramItem | null>(null);
  const [programBusy, setProgramBusy] = useState(true);
  const [editor, setEditor] = useState<{
    item: ProgramItem | null;
    kind: ProgramItem["kind"];
  } | null>(null);
  const [programError, setProgramError] = useState<
    "" | "projection.storageError" | "projection.importError"
  >("");
  const programRef = useRef(program);
  const saveChain = useRef(Promise.resolve());
  const [blackout, setBlackout] = useState(false);
  const [clearText, setClearText] = useState(false);
  const [isFs, setIsFs] = useState(false);
  const [hudVisible, setHudVisible] = useState(true);
  const [drawerOpen, setDrawerOpen] = useState(false);
  const [drawerTab, setDrawerTab] = useState<DrawerTab>("display");
  const [quickQuery, setQuickQuery] = useState("");
  const [quickError, setQuickError] = useState(false);
  const hideTimer = useRef<number | null>(null);

  useEffect(() => {
    setSettings(loadProjectionSettings());
    let canceled = false;
    void Promise.all([loadProgram(), loadProjectionMedia()])
      .then(async ([saved, images]) => {
        if (saved.items.some((item) => item.id.startsWith("legacy-") && !item.frame.text)) {
          saved.items = await Promise.all(
            saved.items.map(async (item) => {
              if (!item.id.startsWith("legacy-") || item.frame.text) return item;
              try {
                const ref =
                  item.source ??
                  parseQuickRef(item.title, await queryClient.ensureQueryData(booksQuery));
                if (!ref) return item;
                const chapter = await queryClient.ensureQueryData(
                  chapterQuery(item.source?.tr ?? item.frame.translation, ref.book, ref.chapter),
                );
                const verse = chapter.find((entry) => entry.verse === ref.verse);
                return verse
                  ? { ...item, frame: { ...item.frame, text: stripTags(verse.text) } }
                  : item;
              } catch {
                return item;
              }
            }),
          );
          await saveProgram(saved);
        }
        if (canceled) return;
        programRef.current = saved;
        setProgram(saved);
        setMedia(images);
        const background = images.find((image) => image.id === loadProjectionSettings().bgId);
        if (background) setSettings((prev) => ({ ...prev, bgUrl: background.url }));
      })
      .catch(() => {
        if (!canceled) setProgramError("projection.storageError");
      })
      .finally(() => {
        if (!canceled) setProgramBusy(false);
      });
    return () => {
      canceled = true;
    };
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
      saveProjectionSettings({ ...next, bgUrl: next.bgId.startsWith("custom-") ? "" : next.bgUrl });
      return next;
    });
  }, []);

  const navigateStep = useCallback(
    (dir: -1 | 1) => {
      setActiveProgramItem(null);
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
      if (tag === "INPUT" || tag === "TEXTAREA" || tag === "SELECT" || editor) return;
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
  }, [navigateStep, toggleFullscreen, drawerOpen, blackout, clearText, editor]);

  const handleQuickJump = (e: React.FormEvent) => {
    e.preventDefault();
    const parsed = parseQuickRef(quickQuery, books);
    if (!parsed) {
      setQuickError(true);
      return;
    }
    setQuickError(false);
    setActiveProgramItem(null);
    setBook(parsed.book);
    setChapter(parsed.chapter);
    setVerse(parsed.verse);
    setQuickQuery("");
    setBlackout(false);
    setClearText(false);
  };

  const updateProgram = (next: ProjectionProgram) => {
    programRef.current = next;
    setProgram(next);
    setProgramError("");
    if (activeProgramItem) {
      const active = next.items.find((item) => item.id === activeProgramItem.id);
      if (active) setActiveProgramItem(active);
    }
    saveChain.current = saveChain.current
      .then(() => saveProgram(next))
      .catch(() => {
        setProgramError("projection.storageError");
      });
  };
  const editSettings = (patch: Partial<ProjectionSettings>) => {
    const next = { ...settings, ...patch };
    updateSettings(patch);
    if (activeProgramItem)
      updateProgram(updateProgramPresentation(programRef.current, activeProgramItem.id, next));
  };
  const importImages = async (files: File[]) => {
    if (!files.length) return;
    setProgramBusy(true);
    setProgramError("");
    try {
      const imported = await Promise.all(files.map(importProjectionImage));
      const next = [...media, ...imported];
      await saveProjectionMedia(next);
      setMedia(next);
      const first = imported[0];
      if (first) editSettings({ bgId: first.id, bgUrl: first.url });
    } catch {
      setProgramError("projection.importError");
    } finally {
      setProgramBusy(false);
    }
  };
  const removeMedia = async (id: string) => {
    setProgramBusy(true);
    try {
      const next = media.filter((image) => image.id !== id);
      await saveProjectionMedia(next);
      setMedia(next);
    } catch {
      setProgramError("projection.storageError");
    } finally {
      setProgramBusy(false);
    }
  };

  const openTab = (tab: DrawerTab) => {
    setDrawerTab(tab);
    setDrawerOpen(true);
  };

  const activeVerse = verses.find((v) => v.verse === verse);
  const activeSecondVerse = settings.secondTr
    ? secondVerses.find((v) => v.verse === verse)
    : undefined;
  const refText = refLabel(books, book, chapter, verse, locale);
  const trName = translations.find((item) => item.id === tr)?.name ?? tr.toUpperCase();
  const secondTrName =
    translations.find((item) => item.id === settings.secondTr)?.name ??
    settings.secondTr.toUpperCase();
  const [solo, setSolo] = useState(false);
  const [session, setSession] = useState("");
  const [connected, setConnected] = useState(false);
  const [popupBlocked, setPopupBlocked] = useState(false);
  const [publishedFrame, setPublishedFrame] = useState<ProjectionFrame | null>(null);
  const [remoteAuto, setRemoteAuto] = useState(true);
  const remote = useRemoteProjection(
    publishedFrame?.settings.bgId.startsWith("custom-") ? null : publishedFrame,
    user?.id,
  );
  const channelRef = useRef<ReturnType<typeof openProjectionChannel> | null>(null);
  const liveRef = useRef<ProjectionFrame | null>(null);
  const outputRef = useRef<Window | null>(null);
  const lastSeen = useRef(0);
  const frame: ProjectionFrame = {
    text: activeProgramItem?.frame.text ?? (activeVerse ? stripTags(activeVerse.text) : ""),
    secondText:
      activeProgramItem?.frame.secondText ??
      (activeSecondVerse ? stripTags(activeSecondVerse.text) : ""),
    reference: activeProgramItem?.frame.reference ?? refText,
    translation: activeProgramItem?.frame.translation ?? trName,
    secondTranslation: activeProgramItem?.frame.secondTranslation ?? secondTrName,
    settings,
    blackout,
    clearText,
  };
  const frameKey = JSON.stringify(frame);
  useEffect(() => {
    if (!frame.text) return;
    liveRef.current = frame;
    channelRef.current?.send({ type: "frame", frame });
    if (!remote.session || remoteAuto) setPublishedFrame(frame);
  }, [frameKey, session]);
  useEffect(() => {
    if (!remote.session || !remoteAuto || !frame.text) return;
    liveRef.current = frame;
    setPublishedFrame(frame);
    channelRef.current?.send({ type: "frame", frame });
  }, [frameKey, remote.session?.id, remoteAuto]);
  useEffect(() => {
    setSession(crypto.randomUUID());
  }, []);
  useEffect(() => {
    if (!session) return;
    const channel = openProjectionChannel(session, (message) => {
      if (message.type === "ready" || message.type === "ping") {
        lastSeen.current = Date.now();
        setConnected(true);
        if (liveRef.current) channel.send({ type: "frame", frame: liveRef.current });
      }
    });
    channelRef.current = channel;
    const timer = window.setInterval(
      () => setConnected(Date.now() - lastSeen.current < 6000),
      2000,
    );
    return () => {
      channel.close();
      channelRef.current = null;
      window.clearInterval(timer);
    };
  }, [session]);
  useEffect(() => {
    if (!activeVerse || liveRef.current) return;
    liveRef.current = frame;
    setPublishedFrame(frame);
    channelRef.current?.send({ type: "frame", frame });
  }, [activeVerse, session]);
  useEffect(() => {
    if (!liveRef.current) return;
    liveRef.current = { ...liveRef.current, blackout, clearText };
    setPublishedFrame(liveRef.current);
    channelRef.current?.send({ type: "frame", frame: liveRef.current });
  }, [blackout, clearText]);
  const sendLive = () => {
    if (!frame.text) return;
    liveRef.current = frame;
    setPublishedFrame(frame);
    channelRef.current?.send({ type: "frame", frame });
  };
  const playProgramItem = (item: ProgramItem) => {
    const nextFrame = resolveProgramFrame(item, media);
    if (!nextFrame.text) return;
    setActiveProgramItem(item);
    updateSettings(nextFrame.settings);
    if (item.source) {
      setTr(item.source.tr);
      setBook(item.source.book);
      setChapter(item.source.chapter);
      setVerse(item.source.verse);
      setPendingLastVerse(false);
    }
    setBlackout(false);
    setClearText(false);
    liveRef.current = nextFrame;
    setPublishedFrame(nextFrame);
    channelRef.current?.send({ type: "frame", frame: nextFrame });
  };
  // A paragraph sent from a book arrives as a saved program item: show it once the program is loaded.
  const openedItem = useRef("");
  useEffect(() => {
    if (programBusy || !search.item || openedItem.current === search.item) return;
    const item = programRef.current.items.find((entry) => entry.id === search.item);
    if (!item) return;
    openedItem.current = search.item;
    playProgramItem(item);
  }, [programBusy, search.item]);
  const saveItem = async (item: ProgramItem, display: boolean) => {
    const next = upsertProgramItem(programRef.current, item);
    try {
      await saveChain.current;
      await saveProgram(next);
      programRef.current = next;
      setProgram(next);
      setProgramError("");
      if (display || activeProgramItem?.id === item.id) playProgramItem(item);
      if (display) setDrawerTab("display");
    } catch {
      setProgramError("projection.storageError");
      throw new Error("storage");
    }
  };
  const editItem = (item: ProgramItem) => setEditor({ item, kind: item.kind });
  const saveAndDisplay = async () => {
    setProgramBusy(true);
    try {
      await saveChain.current;
      await saveProgram(programRef.current);
      sendLive();
      setDrawerTab("display");
    } catch {
      setProgramError("projection.storageError");
    } finally {
      setProgramBusy(false);
    }
  };
  const openOutput = () => {
    if (!session) return;
    if (outputRef.current && !outputRef.current.closed) {
      outputRef.current.focus();
      return;
    }
    const url = new URL("/projection/live", window.location.origin);
    url.searchParams.set("session", session);
    outputRef.current = window.open(
      url.href,
      `projection-${session}`,
      "popup,width=1280,height=720",
    );
    setPopupBlocked(!outputRef.current);
  };
  const showControls = !solo || hudVisible || drawerOpen;

  return (
    <div
      onMouseMove={wakeHud}
      onClick={() => wakeHud()}
      className="projection-stage fixed inset-0 z-50 flex flex-col overflow-hidden select-none"
    >
      {solo && (
        <div className="absolute inset-0">
          <ProjectionCanvas frame={frame} />
        </div>
      )}
      <h1 className="sr-only">{t("projection.title")}</h1>
      {/* Top HUD */}
      <header
        onClick={(e) => e.stopPropagation()}
        className={`projection-hud relative z-30 flex h-14 shrink-0 items-center justify-between gap-1.5 border-b px-2 py-2 transition-opacity duration-300 sm:px-5 ${
          showControls ? "opacity-100" : "pointer-events-none opacity-0"
        }`}
      >
        <div className="flex shrink-0 items-center gap-1">
          <Link
            to="/"
            aria-label={t("projection.quit")}
            className="projection-btn inline-flex h-9 items-center gap-1.5 rounded-full px-3 text-xs font-medium"
          >
            <ArrowLeft className="h-4 w-4" />
            <span className="hidden sm:inline">{t("projection.quit")}</span>
          </Link>
          <Button
            variant="ghost"
            type="button"
            onClick={() => openTab("display")}
            aria-label={t("projection.tab.display")}
            className="projection-btn inline-flex h-9 items-center gap-1.5 rounded-full px-3 text-xs font-semibold"
          >
            <BookOpen className="h-3.5 w-3.5 text-gold" />
            <span className="hidden min-[480px]:inline">{t("projection.tab.display")}</span>
          </Button>
        </div>

        <form onSubmit={handleQuickJump} className="relative min-w-0 flex-1 max-w-xs">
          <Search className="pointer-events-none absolute left-3 top-1/2 h-3.5 w-3.5 -translate-y-1/2 opacity-60" />
          <input
            type="text"
            value={quickQuery}
            onChange={(e) => {
              setQuickQuery(e.target.value);
              setQuickError(false);
            }}
            placeholder={t("projection.searchPlaceholder")}
            className={`w-full rounded-full border bg-card/15 py-1.5 pl-8 pr-3 text-xs text-inherit outline-none placeholder:opacity-60 focus:border-gold ${
              quickError ? "border-destructive" : "border-border/30"
            }`}
          />
        </form>

        <div className="flex shrink-0 items-center gap-1">
          <Button
            variant="ghost"
            size="sm"
            type="button"
            onClick={() => openTab("program")}
            title={t("projection.tab.queue")}
            aria-label={t("projection.tab.queue")}
            className="projection-btn h-9 gap-1.5 px-2"
          >
            <ListMusic className="h-4 w-4" />
            <span className="hidden min-[480px]:inline">
              {t("projection.tab.queue")} ({program.items.length})
            </span>
          </Button>
          <Popover>
            <PopoverTrigger asChild>
              <Button
                variant={blackout || clearText ? "secondary" : "outline"}
                size="sm"
                className={`h-9 px-2 ${blackout || clearText ? "border-gold ring-2 ring-gold" : ""}`}
                aria-label={t("projection.directControls")}
                title={t("projection.directControls")}
              >
                <SlidersHorizontal />
                <span className="hidden lg:inline">{t("projection.directControls")}</span>
              </Button>
            </PopoverTrigger>
            <PopoverContent align="end" className="w-60 space-y-1 p-2">
              <p className="px-2 py-1 text-sm font-semibold">{t("projection.directControls")}</p>
              <Button
                size="sm"
                variant={blackout ? "secondary" : "ghost"}
                aria-pressed={blackout}
                className="w-full justify-start"
                onClick={() => setBlackout((value) => !value)}
              >
                <Moon />
                {t("projection.blackout")}
              </Button>
              <Button
                size="sm"
                variant={clearText ? "secondary" : "ghost"}
                aria-pressed={clearText}
                className="w-full justify-start"
                onClick={() => setClearText((value) => !value)}
              >
                <EyeOff />
                {t("projection.clearText")}
              </Button>
              <Button
                size="sm"
                variant="ghost"
                className="w-full justify-start"
                onClick={toggleFullscreen}
              >
                {isFs ? <Minimize /> : <Maximize />}
                {t(isFs ? "projection.exitFullscreen" : "projection.fullscreen")}
              </Button>
              <Button
                size="sm"
                variant="ghost"
                className="w-full justify-start"
                onClick={sendLive}
                disabled={!frame.text}
              >
                <Send />
                {t("projection.sendLive")}
              </Button>
            </PopoverContent>
          </Popover>
          <ProjectionRemoteControls
            remote={remote}
            frame={frame}
            signedIn={Boolean(user)}
            auto={remoteAuto}
            onAuto={setRemoteAuto}
            resumeShare={search.share === true}
            returnTo={`/projection?${new URLSearchParams({ t: tr, b: String(book), c: String(chapter), v: String(verse), share: "true" })}`}
            settingsContent={
              <>
                <Button
                  size="sm"
                  variant="ghost"
                  className="w-full justify-start"
                  onClick={openOutput}
                  disabled={!session}
                >
                  <MonitorPlay />
                  {t("projection.openOutput")}
                </Button>
                <Button
                  size="sm"
                  variant="ghost"
                  className="w-full justify-start"
                  onClick={() => setSolo((value) => !value)}
                >
                  <Radio />
                  {t(solo ? "projection.solo" : "projection.regie")}
                </Button>
                <p role="status" className="border-t border-border px-2 pt-2 text-xs">
                  {t(
                    popupBlocked
                      ? "projection.popupBlocked"
                      : connected
                        ? "projection.connected"
                        : "projection.disconnected",
                  )}
                </p>
                {remote.session && settings.bgId.startsWith("custom-") && (
                  <p role="status" className="px-2 text-xs text-destructive">
                    {t("projection.localBackgroundOnly")}
                  </p>
                )}
              </>
            }
          />
        </div>
      </header>

      <div className="relative z-10 flex min-h-0 flex-1 items-center justify-center overflow-auto p-3">
        {!solo && (
          <div className="w-full max-w-6xl">
            <p className="mb-2 text-xs text-muted-foreground">{t("projection.preview")}</p>
            <div className="aspect-video w-full overflow-hidden rounded-md border border-border">
              <ProjectionCanvas frame={frame} />
            </div>
          </div>
        )}
      </div>
      {/* Bottom navigation HUD */}
      <footer
        onClick={(e) => e.stopPropagation()}
        className={`relative z-30 flex items-center justify-center gap-4 pb-5 pt-2 transition-opacity duration-300 ${
          showControls ? "opacity-100" : "pointer-events-none opacity-0"
        }`}
      >
        <Button
          variant="ghost"
          type="button"
          onClick={() => navigateStep(-1)}
          aria-label={t("projection.prev")}
          className="projection-btn inline-flex h-11 items-center gap-1.5 rounded-full px-4 text-xs font-semibold"
        >
          <ChevronLeft className="h-5 w-5" />
          <span className="hidden sm:inline">{t("projection.prev")}</span>
        </Button>
        <span className="projection-hud max-w-[50%] truncate rounded-full border px-4 py-2 text-xs font-semibold">
          {activeProgramItem?.title ?? `${refText} (${verse}/${Math.max(1, verses.length)})`}
        </span>
        <Button
          variant="ghost"
          type="button"
          onClick={() => navigateStep(1)}
          aria-label={t("projection.next")}
          className="projection-btn inline-flex h-11 items-center gap-1.5 rounded-full px-4 text-xs font-semibold"
        >
          <span className="hidden sm:inline">{t("projection.next")}</span>
          <ChevronRight className="h-5 w-5" />
        </Button>
      </footer>

      <ProjectionDrawer
        open={drawerOpen}
        tab={drawerTab}
        onClose={() => setDrawerOpen(false)}
        books={books}
        translations={translations}
        verses={verses}
        tr={tr}
        book={book}
        chapter={chapter}
        verse={verse}
        onChangeTr={(value) => {
          setActiveProgramItem(null);
          handleChangeTr(value);
        }}
        onSelectRef={(b, c, v) => {
          setActiveProgramItem(null);
          setBook(b);
          setChapter(c);
          setVerse(v);
          setPendingLastVerse(false);
        }}
        settings={settings}
        onChangeSettings={editSettings}
        onSave={() => {
          void saveAndDisplay();
        }}
        busy={programBusy}
        notice={
          programError ? (
            <p role="alert" className="text-sm text-destructive">
              {t(programError)}
            </p>
          ) : null
        }
        displayPanel={
          <ProjectionDisplay
            program={program}
            media={media}
            activeId={activeProgramItem?.id ?? ""}
            onPlay={playProgramItem}
            onEdit={editItem}
          />
        }
        programCount={program.items.length}
        mediaGallery={
          <>
            {programError && (
              <p role="alert" className="text-sm text-destructive">
                {t(programError)}
              </p>
            )}
            <ProjectionMediaGallery
              media={media}
              program={program}
              currentId={settings.bgId}
              busy={programBusy}
              onImport={(files) => {
                void importImages(files);
              }}
              onSelect={(image) => editSettings({ bgId: image.id, bgUrl: image.url })}
              onRemove={(id) => {
                void removeMedia(id);
              }}
            />
          </>
        }
        programPanel={
          <>
            {programError && (
              <p role="alert" className="mb-3 text-sm text-destructive">
                {t(programError)}
              </p>
            )}
            <ProjectionProgramPanel
              program={program}
              media={media}
              activeId={activeProgramItem?.id ?? ""}
              busy={programBusy}
              onName={(name) => updateProgram({ ...programRef.current, name })}
              onAddVerse={() => setEditor({ item: null, kind: "verse" })}
              onAddText={() => setEditor({ item: null, kind: "text" })}
              onEdit={editItem}
              onMove={(id, direction) =>
                updateProgram({
                  ...programRef.current,
                  items: moveProgramItem(programRef.current.items, id, direction),
                })
              }
              onRemove={(id) => {
                updateProgram({
                  ...programRef.current,
                  items: programRef.current.items.filter((item) => item.id !== id),
                });
                if (activeProgramItem?.id === id) setActiveProgramItem(null);
              }}
              onClear={() => {
                updateProgram({ name: "", items: [] });
                setActiveProgramItem(null);
              }}
              onPlay={playProgramItem}
            />
          </>
        }
      />
      {editor && (
        <ProjectionItemEditor
          key={editor.item?.id ?? `new-${editor.kind}`}
          item={editor.item}
          kind={editor.kind}
          initialSource={{ tr, book, chapter, verse }}
          initialSettings={settings}
          books={books}
          translations={translations}
          media={media}
          onClose={() => setEditor(null)}
          onSave={saveItem}
        />
      )}
    </div>
  );
}
