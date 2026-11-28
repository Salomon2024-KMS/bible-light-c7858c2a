import { useEffect, useMemo, useRef, useState } from "react";
import { createFileRoute, Link, useNavigate } from "@tanstack/react-router";
import { useQuery } from "@tanstack/react-query";
import { z } from "zod";
import {
  ChevronLeft,
  ChevronsLeft,
  ChevronsRight,
  Columns3,
  Download,
  Globe,
  GraduationCap,
  Loader2,
  Moon,
  Pause,
  Play,
  Search,
  Settings2,
  Sun,
  Volume2,
  X,
} from "lucide-react";
import { MeditationButton } from "@/components/bible/MeditationPlayer";
import { CommentaryPicker } from "@/components/bible/CommentaryPicker";
import { PageLoader } from "@/components/layout/PageLoader";
import { Sheet, SheetContent, SheetHeader, SheetTitle } from "@/components/ui/sheet";
import { Slider } from "@/components/ui/slider";
import { Switch } from "@/components/ui/switch";
import { useTheme } from "@/components/theme/ThemeProvider";
import { useBibleAudio } from "@/hooks/useBibleAudio";
import { fontClass, useReaderSettings } from "@/hooks/useReaderSettings";
import { useI18n } from "@/i18n/I18nProvider";
import { booksQuery, DEFAULT_TR, parseReference } from "@/lib/bible";
import { bookLabel } from "@/lib/book-names-ln";
import { useCommentary, type CommentarySourceId } from "@/lib/commentary-local";
import { logStudyActivity } from "@/lib/study-activity";
import {
  getCommentaryMeta,
  isValidCommentaryId,
  readCommentaryLangMode,
  saveCommentaryLangMode,
  type CommentaryLangMode,
} from "@/lib/online-commentaries";

export const Route = createFileRoute("/commentaires")({
  staticData: { sitemap: true },
  validateSearch: z.object({
    b: z.coerce.number().int().min(1).max(66).catch(43),
    c: z.coerce.number().int().min(1).catch(1),
    src: z.string().optional(),
  }),
  head: () => ({
    meta: [
      { title: "Commentaires bibliques — Bible Light" },
      { name: "description", content: "Commentaires bibliques verset par verset : Matthew Henry, Jamieson-Fausset-Brown et Adam Clarke, traduits dans votre langue." },
      { property: "og:title", content: "Commentaires bibliques — Bible Light" },
      { property: "og:description", content: "Commentaires classiques du domaine public, chapitre par chapitre." },
      { property: "og:type", content: "website" },
      { property: "og:url", content: "https://bible-light.lovable.app/commentaires" },
      { name: "twitter:card", content: "summary" },
    ],
    links: [{ rel: "canonical", href: "https://bible-light.lovable.app/commentaires" }],
  }),
  component: CommentaryPage,
});

function CommentaryPage() {
  const search = Route.useSearch();
  const { b, c } = search;
  const id: CommentarySourceId = search.src && isValidCommentaryId(search.src) ? search.src : "matthew-henry";
  const { t, locale } = useI18n();
  const navigate = useNavigate({ from: "/commentaires" });
  const { theme, setTheme } = useTheme();
  const [settings, setSettings] = useReaderSettings();
  const books = useQuery(booksQuery).data;
  const book = books?.find((x) => x.num === b);
  const bookName = book ? bookLabel(book, locale) : "";
  const meta = getCommentaryMeta(id);

  const go = (nb: number, nc: number, nsrc: CommentarySourceId = id) =>
    navigate({ to: "/commentaires", search: { b: nb, c: nc, src: nsrc } });

  const [langMode, setLangMode] = useState<CommentaryLangMode>("original");
  useEffect(() => {
    setLangMode(readCommentaryLangMode(window.localStorage));
  }, []);

  const changeLangMode = (nextMode: CommentaryLangMode) => {
    setLangMode(nextMode);
    saveCommentaryLangMode(nextMode, window.localStorage);
  };

  const { data, isLoading, isTranslating, translationProgress, translationError, retryTranslation, error } = useCommentary({
    id,
    book: b,
    chapter: c,
    locale: "fr",
    translate: langMode === "fr",
  });

  useEffect(() => {
    if (data && !isLoading) {
      void logStudyActivity("commentary", `${id}:${b}:${c}`);
    }
  }, [data, isLoading, id, b, c]);

  const [picker, setPicker] = useState(false);
  const [pickBook, setPickBook] = useState<number | null>(null);
  const [bookQuery, setBookQuery] = useState("");
  const [panel, setPanel] = useState(false);
  const [audioOpen, setAudioOpen] = useState(false);
  const [goto, setGoto] = useState("");
  const gotoInputRef = useRef<HTMLInputElement>(null);

  const prev = () => {
    if (c > 1) go(b, c - 1);
    else if (b > 1) {
      const pb = books?.find((x) => x.num === b - 1);
      if (pb) go(pb.num, pb.chapters);
    }
  };

  const next = () => {
    if (book && c < book.chapters) go(b, c + 1);
    else if (b < 66) go(b + 1, 1);
  };

  const submitGoto = (e: React.FormEvent) => {
    e.preventDefault();
    if (!books) return;
    const ref = parseReference(goto, books);
    if (!ref) return;
    go(ref.book, ref.chapter);
    setGoto("");
  };

  const items = data?.items ?? [];
  const audioTexts = useMemo(() => items.map((it) => it.text), [items]);
  const audio = useBibleAudio({
    id: `comm:${id}.${b}.${c}`,
    texts: audioTexts,
    lang: data?.translated ? "fr" : (meta?.language ?? "en"),
    title: `${bookName} ${c} — ${meta?.name ?? id}`,
    onChapterEnd: () => next(),
  });

  const grouped = useMemo(
    () => ({
      OT: books?.filter((x) => x.testament === "OT") ?? [],
      NT: books?.filter((x) => x.testament === "NT") ?? [],
    }),
    [books],
  );

  const atStart = b === 1 && c === 1;
  const atEnd = b === 66 && !!book && c >= book.chapters;
  const iconBtn = "grid h-9 w-9 shrink-0 place-items-center rounded-full text-muted-foreground transition-colors hover:bg-accent hover:text-foreground";

  return (
    <div className="mx-auto w-full max-w-2xl px-4 pb-32 pt-0">
      {/* Top bar + chapter navigation — mirrors Bible reader */}
      <div className="sticky top-0 z-20 -mx-4 mb-2 bg-background/95 backdrop-blur">
        <div className="flex items-center gap-1 border-b border-border px-4 py-2">
          <h1 className="min-w-0 flex-1 truncate font-display text-lg font-semibold">
            <span className="sr-only">{t("comm.title")} — {bookName} {c} · </span>
            {book ? (book.testament === "OT" ? t("reader.ot") : t("reader.nt")) : t("comm.title")}
          </h1>
          <CommentaryPicker value={id} onChange={(nextId) => go(b, c, nextId)} />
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
            <button type="button" onClick={() => { setPickBook(null); setBookQuery(""); setPicker(true); }} className="max-w-full truncate rounded px-2 font-display text-base font-semibold hover:text-gold">
              {bookName}
            </button>
            <button type="button" onClick={() => { setPickBook(b); setPicker(true); }} className="rounded px-1.5 text-sm text-muted-foreground hover:text-foreground">
              {t("reader.chapter")} {c}/{book?.chapters ?? "…"}
            </button>
          </div>
          <button type="button" onClick={next} disabled={atEnd} aria-label={t("reader.next")} className="grid h-11 w-11 place-items-center rounded-full text-primary transition-colors hover:bg-accent disabled:opacity-30 dark:text-gold">
            <ChevronsRight className="h-6 w-6" />
          </button>
        </div>

        <div className="px-4 py-2">
          <form onSubmit={submitGoto} className="flex items-center gap-2 rounded-full border border-border bg-card px-3 py-1">
            <Search className="h-4 w-4 shrink-0 text-muted-foreground" />
            <input
              ref={gotoInputRef}
              value={goto}
              onChange={(e) => setGoto(e.target.value)}
              placeholder={t("reader.goto")}
              className="min-w-0 flex-1 bg-transparent text-sm outline-none"
            />
            {goto ? (
              <button
                type="button"
                onClick={() => {
                  setGoto("");
                  gotoInputRef.current?.focus();
                }}
                aria-label={t("common.clear")}
                className="grid h-6 w-6 shrink-0 place-items-center rounded-full text-muted-foreground transition-colors hover:bg-accent hover:text-foreground"
              >
                <X className="h-3.5 w-3.5" />
              </button>
            ) : null}
          </form>
        </div>
      </div>

      <p className="mb-4 text-xs text-muted-foreground">{t("study.commentary.notice")}</p>

      {/* Commentary text flow */}
      <div className={`${fontClass(settings.font)} text-foreground`} style={{ fontSize: settings.size, lineHeight: settings.spacing }}>
        {isLoading ? <PageLoader /> : null}
        {error ? (
          (error as Error).message === "ONLINE_REQUIRED" ? (
            <div className="card-premium my-8 space-y-3 p-5 text-center font-sans">
              <Globe className="mx-auto h-6 w-6 text-gold" />
              <p className="text-sm text-foreground">{t("comm.online_required")}</p>
              <button type="button" onClick={() => go(b, c, "matthew-henry")} className="rounded-full bg-primary px-4 py-2 text-xs font-semibold text-primary-foreground">
                {t("comm.switch_offline")}
              </button>
            </div>
          ) : (
            <p className="text-sm text-destructive">{t("common.error")}</p>
          )
        ) : null}

        {isTranslating ? (
          <p className="mb-3 flex items-center gap-2 font-sans text-xs text-gold">
            <Loader2 className="h-3.5 w-3.5 animate-spin" />
            <span>
              {t("comm.lang.translating")}
              {translationProgress ? ` (${translationProgress.done}/${translationProgress.total})` : ""}
            </span>
          </p>
        ) : null}
        {translationError && !isTranslating ? (
          <div className="mb-3 flex flex-wrap items-center gap-2 font-sans text-xs text-destructive">
            <span>{t("comm.lang.failed")}</span>
            <button type="button" onClick={retryTranslation} className="rounded-full border border-border px-2.5 py-0.5 text-foreground hover:border-gold">
              {t("comm.lang.retry")}
            </button>
          </div>
        ) : null}
        {langMode === "fr" && !isTranslating && !isLoading && data && !data.translated && typeof navigator !== "undefined" && !navigator.onLine ? (
          <p className="mb-3 font-sans text-xs text-muted-foreground">{t("comm.lang.offline_hint")}</p>
        ) : null}

        {data?.introduction ? (
          <p className="mb-4 border-l-2 border-gold/40 pl-3 text-muted-foreground italic">{data.introduction}</p>
        ) : null}

        {items.length ? (
          <div className="space-y-4">
            {items.map((it, idx) => (
              <p
                key={it.verse}
                className={`rounded-md px-1.5 py-0.5 transition-colors ${audio.playing && audio.index === idx ? "bg-gold/15" : ""}`}
              >
                {settings.numbers ? <span className="mr-1.5 font-sans text-xs font-semibold text-gold">v.{it.verse}</span> : null}
                {it.text}
              </p>
            ))}
          </div>
        ) : !isLoading && !error ? (
          <p className="my-8 text-center font-sans text-sm text-muted-foreground">{t("study.no_data")}</p>
        ) : null}
      </div>

      {data?.source ? (
        <p className="mt-8 text-[11px] text-muted-foreground">
          {t("study.source")} : {data.source} (bible.helloao.org){data.translated ? ` · ${t("study.commentary.translated")}` : ""}
        </p>
      ) : null}

      <div className="mt-6 flex flex-wrap items-center justify-between gap-3 border-t border-border pt-4 text-sm">
        <div className="flex flex-wrap gap-4">
          <Link to="/bible" search={{ t: DEFAULT_TR, b, c }} className="text-gold hover:underline">{t("study.open_reader")}</Link>
          <Link to="/passage" search={{ b, c }} className="text-gold hover:underline">{t("study.passage")}</Link>
        </div>
        <div className="flex items-center gap-2">
          <button type="button" onClick={prev} disabled={atStart} className="rounded-full border border-border px-3 py-1.5 text-xs disabled:opacity-40 hover:border-gold">
            {t("reader.prev")}
          </button>
          <button type="button" onClick={next} disabled={atEnd} className="rounded-full border border-border px-3 py-1.5 text-xs disabled:opacity-40 hover:border-gold">
            {t("reader.next")}
          </button>
        </div>
      </div>

      {/* Book / chapter picker */}
      <Sheet open={picker} onOpenChange={setPicker}>
        <SheetContent side="bottom" className="max-h-[85vh] overflow-y-auto">
          <SheetHeader>
            <SheetTitle className="font-display text-2xl">
              {pickBook
                ? `${(() => { const pb = books?.find((x) => x.num === pickBook); return pb ? bookLabel(pb, locale) : ""; })()} — ${t("reader.chapter")}`
                : t("reader.books")}
            </SheetTitle>
          </SheetHeader>
          {pickBook ? (
            <div className="mx-auto max-w-lg space-y-3 p-4">
              <button type="button" onClick={() => setPickBook(null)} className="inline-flex items-center gap-1 rounded-full border border-border px-3 py-1.5 text-xs font-medium hover:border-gold">
                <ChevronLeft className="h-3.5 w-3.5" /> {t("reader.books")}
              </button>
              <div className="grid grid-cols-6 gap-2">
                {Array.from({ length: books?.find((x) => x.num === pickBook)?.chapters ?? 0 }, (_, i) => i + 1).map((n) => (
                  <button
                    key={n}
                    type="button"
                    onClick={() => { go(pickBook, n); setPicker(false); setPickBook(null); }}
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
              {(["OT", "NT"] as const).map((g) => {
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

      {/* Display settings */}
      <Sheet open={panel} onOpenChange={setPanel}>
        <SheetContent side="bottom">
          <SheetHeader>
            <SheetTitle className="font-display text-2xl">{t("reader.settings")}</SheetTitle>
          </SheetHeader>
          <div className="mx-auto max-w-lg space-y-6 p-4">
            <div>
              <p className="mb-2 text-sm">{t("comm.lang.title")}</p>
              <div className="grid grid-cols-2 gap-2">
                <button
                  type="button"
                  onClick={() => changeLangMode("original")}
                  className={`rounded-lg border px-3 py-2 text-sm font-medium transition-colors ${langMode === "original" ? "border-gold bg-accent text-foreground" : "border-border text-muted-foreground"}`}
                >
                  {t("comm.lang.original")}
                </button>
                <button
                  type="button"
                  onClick={() => changeLangMode("fr")}
                  className={`rounded-lg border px-3 py-2 text-sm font-medium transition-colors ${langMode === "fr" ? "border-gold bg-accent text-foreground" : "border-border text-muted-foreground"}`}
                >
                  {t("comm.lang.fr")}
                </button>
              </div>
              {langMode === "fr" && isTranslating ? (
                <p className="mt-2 flex items-center gap-2 text-xs text-gold">
                  <Loader2 className="h-3.5 w-3.5 animate-spin" />
                  <span>
                    {t("comm.lang.translating")}
                    {translationProgress ? ` (${translationProgress.done}/${translationProgress.total})` : ""}
                  </span>
                </p>
              ) : null}
              {langMode === "fr" && translationError && !isTranslating ? (
                <div className="mt-2 flex items-center justify-between gap-2 text-xs text-destructive">
                  <span>{t("comm.lang.failed")}</span>
                  <button type="button" onClick={retryTranslation} className="rounded-full border border-border px-2.5 py-0.5 text-foreground hover:border-gold">
                    {t("comm.lang.retry")}
                  </button>
                </div>
              ) : null}
            </div>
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
          </div>
        </SheetContent>
      </Sheet>

      {/* Audio player */}
      <Sheet open={audioOpen} onOpenChange={setAudioOpen}>
        <SheetContent side="bottom">
          <SheetHeader>
            <SheetTitle className="font-display text-2xl">{t("audio.title")} — {bookName} {c}</SheetTitle>
          </SheetHeader>
          <div className="mx-auto max-w-lg space-y-5 p-4">
            <div className="flex items-center gap-3">
              <button type="button" onClick={() => (audio.playing ? audio.stop() : audio.play())} aria-label={audio.playing ? t("reader.audio.stop") : t("reader.audio")} className="grid h-14 w-14 place-items-center rounded-full bg-primary text-primary-foreground">
                {audio.playing ? <Pause className="h-6 w-6" /> : <Play className="h-6 w-6" />}
              </button>
              <div className="text-sm">
                <p>{audio.playing ? `${t("audio.verse")} ${audio.index + 1} / ${items.length}` : t("audio.resume_hint")}</p>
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
            <Link to="/hors-ligne" className="inline-flex items-center gap-2 text-xs underline"><Download className="h-3.5 w-3.5" />{t("offline.title")}</Link>
          </div>
        </SheetContent>
      </Sheet>
    </div>
  );
}
