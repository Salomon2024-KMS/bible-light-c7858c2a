import { useEffect, useMemo, useRef, useState } from "react";
import { createFileRoute, Link, useNavigate } from "@tanstack/react-router";
import { useQuery } from "@tanstack/react-query";
import {
  ArrowLeft, ChevronLeft, ChevronRight, ImageIcon, MapPin, Minus, Moon, Pause, Plus, Search, Sun, Volume2, X,
} from "lucide-react";
import { useTheme } from "@/components/theme/ThemeProvider";
import { MeditationButton } from "@/components/bible/MeditationPlayer";
import { PageLoader } from "@/components/layout/PageLoader";
import { useBibleAudio } from "@/hooks/useBibleAudio";
import { useI18n } from "@/i18n/I18nProvider";
import { brochureDetailQuery, normalizeSearch } from "@/lib/brochures";
import { PassageSheet } from "@/components/manual/PassageSheet";
import { TAPPED, tapProps } from "@/components/manual/RichLesson";
import { passageSource } from "@/lib/passage";

export const Route = createFileRoute("/manuel_/brochure/$code")({
  staticData: { sitemap: false },
  head: ({ params }) => ({
    meta: [
      { title: `Brochure ${params.code} — Le Message | Bible Light` },
      { name: "description", content: `Lire la prédication ${params.code} de William Marrion Branham (source Shekinah) paragraphe par paragraphe.` },
      { property: "og:title", content: `Brochure ${params.code} — Le Message | Bible Light` },
      { property: "og:description", content: `Prédication ${params.code} de William Marrion Branham avec paragraphes numérotés.` },
      { property: "og:type", content: "article" },
      { name: "twitter:card", content: "summary" },
    ],
  }),
  component: BrochureReaderPage,
});

const iconBtn = "grid h-9 w-9 shrink-0 place-items-center rounded-full text-muted-foreground transition-colors hover:bg-accent hover:text-foreground disabled:opacity-40";

function BrochureReaderPage() {
  const { code } = Route.useParams();
  const { t } = useI18n();
  const { theme, setTheme } = useTheme();
  const navigate = useNavigate();
  const { data, isLoading, error, refetch } = useQuery(brochureDetailQuery(code));

  const [fontSize, setFontSize] = useState(17);
  const [showFind, setShowFind] = useState(false);
  const [findQuery, setFindQuery] = useState("");
  const findRef = useRef<HTMLInputElement>(null);
  const [jumpVal, setJumpVal] = useState("");
  const [activePara, setActivePara] = useState<number | null>(null);
  const [sel, setSel] = useState("");
  const [tapped, setTapped] = useState<{ num: number; text: string } | null>(null);

  useEffect(() => {
    setFindQuery("");
    setJumpVal("");
    setActivePara(null);
    setTapped(null);
  }, [code]);

  useEffect(() => {
    const onSel = () => {
      const txt = window.getSelection()?.toString().trim() ?? "";
      setSel(txt.length >= 3 ? txt.slice(0, 1200) : "");
    };
    document.addEventListener("selectionchange", onSel);
    return () => document.removeEventListener("selectionchange", onSel);
  }, []);

  const speechTexts = useMemo(
    () => (data?.paragraphs ?? []).map(([, text]) => text),
    [data?.paragraphs],
  );

  const audio = useBibleAudio({
    id: `brochure:${code}`,
    texts: speechTexts,
    lang: "fr-FR",
    title: data?.meta.t ?? code,
    onChapterEnd: () => {},
  });

  const normFind = normalizeSearch(findQuery);
  const matchingNums = useMemo(() => {
    if (!normFind || !data) return new Set<number>();
    const set = new Set<number>();
    for (const [num, text] of data.paragraphs) {
      if (normalizeSearch(text).includes(normFind)) set.add(num);
    }
    return set;
  }, [data, normFind]);

  const jumpToParagraph = (raw: string) => {
    const num = Number.parseInt(raw, 10);
    if (!Number.isFinite(num) || num <= 0) return;
    const el = document.getElementById(`p-${num}`);
    if (el) {
      el.scrollIntoView({ behavior: "smooth", block: "start" });
      setActivePara(num);
    }
  };

  const share = () => {
    const src = data ? `${data.meta.t} (${data.meta.c}) — W. M. Branham` : code;
    void navigate({ to: "/partager", search: { txt: sel, src } as never });
  };

  if (isLoading) return <PageLoader />;

  return (
    <article className="mx-auto w-full max-w-2xl px-4 pb-28 pt-0 sm:px-5">
      <div className="sticky top-0 z-30 -mx-4 border-b border-border bg-background/95 px-4 py-2 backdrop-blur sm:-mx-5 sm:px-5">
        <div className="flex items-center gap-1">
          <Link
            to="/manuel/section/$category"
            params={{ category: "brochure" }}
            className="inline-flex min-w-0 flex-1 items-center gap-1 text-sm text-muted-foreground hover:text-foreground"
          >
            <ArrowLeft className="h-4 w-4 shrink-0" />
            <span className="truncate">{data?.meta.c ?? t("manual.brochure")}</span>
          </Link>
          <button type="button" onClick={() => setFontSize((s) => Math.max(14, s - 2))} aria-label="Réduire le texte" className={iconBtn}>
            <Minus className="h-4 w-4" />
          </button>
          <button type="button" onClick={() => setFontSize((s) => Math.min(24, s + 2))} aria-label="Agrandir le texte" className={iconBtn}>
            <Plus className="h-4 w-4" />
          </button>
          <button type="button" onClick={() => setShowFind((v) => !v)} aria-label={t("manual.brochure.find")} className={`${iconBtn} ${showFind ? "text-gold" : ""}`}>
            <Search className="h-[18px] w-[18px]" />
          </button>
          <button type="button" onClick={() => setTheme(theme === "dark" ? "light" : "dark")} aria-label="Luminosité" className={iconBtn}>
            {theme === "dark" ? <Sun className="h-[18px] w-[18px]" /> : <Moon className="h-[18px] w-[18px]" />}
          </button>
          <button type="button" onClick={() => (audio.playing ? audio.stop() : audio.play())} disabled={!speechTexts.length} aria-label="Lecture audio" className={`${iconBtn} ${audio.playing ? "text-gold" : ""}`}>
            {audio.playing ? <Pause className="h-[18px] w-[18px]" /> : <Volume2 className="h-[18px] w-[18px]" />}
          </button>
          <MeditationButton className={iconBtn} />
        </div>

        {showFind ? (
          <div className="mt-2 flex flex-wrap items-center gap-2">
            <div className="relative min-w-0 flex-1">
              <input
                ref={findRef}
                type="text"
                inputMode="search"
                value={findQuery}
                onChange={(e) => setFindQuery(e.target.value)}
                placeholder={t("manual.brochure.find")}
                className="h-9 w-full rounded-lg border border-border bg-card px-3 pr-8 text-sm text-foreground"
              />
              {findQuery ? (
                <button type="button" onClick={() => { setFindQuery(""); findRef.current?.focus(); }} aria-label={t("common.clear")} className="absolute right-2 top-1/2 -translate-y-1/2 text-muted-foreground">
                  <X className="h-4 w-4" />
                </button>
              ) : null}
            </div>
            <form
              onSubmit={(e) => { e.preventDefault(); jumpToParagraph(jumpVal); }}
              className="flex items-center gap-1"
            >
              <input
                type="number"
                min={1}
                inputMode="numeric"
                value={jumpVal}
                onChange={(e) => setJumpVal(e.target.value)}
                placeholder={t("manual.brochure.jump")}
                aria-label={t("manual.brochure.jump")}
                className="h-9 w-24 rounded-lg border border-border bg-card px-2 text-sm text-foreground"
              />
              <button type="submit" className="h-9 rounded-lg border border-border bg-card px-2.5 text-xs font-medium text-foreground hover:bg-accent">
                §
              </button>
            </form>
            {normFind ? (
              <span className="text-xs text-muted-foreground">
                {matchingNums.size} {t("manual.brochure.matches")}
              </span>
            ) : null}
          </div>
        ) : null}
      </div>

      {sel ? (
        <button type="button" onMouseDown={(e) => e.preventDefault()} onClick={share} className="fixed bottom-24 left-1/2 z-40 inline-flex -translate-x-1/2 items-center gap-2 rounded-full bg-primary px-5 py-3 text-sm font-semibold text-primary-foreground">
          <ImageIcon className="h-4 w-4" /> {t("passage.image")}
        </button>
      ) : null}

      {error || !data ? (
        <div className="card-premium mt-6 space-y-3 p-5">
          <p className="text-sm text-muted-foreground">{t("manual.brochure.notFound")}</p>
          <button type="button" onClick={() => void refetch()} className="rounded-lg border border-border bg-card px-3 py-1.5 text-sm font-medium text-foreground hover:bg-accent">
            {t("common.retry")}
          </button>
        </div>
      ) : (
        <>
          <header className="mt-4">
            <p className="font-mono text-xs font-semibold uppercase tracking-[0.2em] text-gold">
              {data.meta.c} · {data.meta.s === "SHP" ? "Shekinah" : "VGR"}
            </p>
            <h1 className="mt-1 break-words font-display text-3xl font-semibold leading-tight">
              {data.meta.t}
            </h1>
            {data.meta.e && data.meta.e.toLowerCase() !== data.meta.t.toLowerCase() ? (
              <p className="mt-1 text-sm italic text-muted-foreground">{data.meta.e}</p>
            ) : null}
            <p className="mt-2 flex flex-wrap items-center gap-x-2 gap-y-1 text-xs text-muted-foreground">
              <span>William Marrion Branham</span>
              <span>· {data.meta.d}</span>
              {data.meta.l ? (
                <span className="inline-flex items-center gap-0.5">
                  <MapPin className="h-3 w-3 shrink-0" /> {data.meta.l}
                </span>
              ) : null}
              <span>· {data.paragraphs.length} §</span>
            </p>
          </header>
          <div className="mt-4 hairline-gold" />
          <div className="mt-6 space-y-4" style={{ fontSize: `${fontSize}px`, lineHeight: 1.75 }}>
            {data.paragraphs
              .filter(([num]) => !normFind || matchingNums.has(num))
              .map(([num, text]) => (
                <p
                  key={num}
                  id={`p-${num}`}
                  {...tapProps(() => setTapped({ num, text }))}
                  aria-pressed={tapped?.num === num}
                  className={`scroll-mt-28 cursor-pointer break-words rounded-lg transition-colors ${
                    tapped?.num === num
                      ? `${TAPPED} px-2.5 py-1.5`
                      : activePara === num || (normFind && matchingNums.has(num))
                        ? "bg-accent/60 px-2.5 py-1.5"
                        : ""
                  }`}
                >
                  <span className="mr-2 select-none font-mono text-xs font-semibold text-gold">§{num}</span>
                  {text}
                </p>
              ))}
          </div>
          <PassageSheet
            text={tapped?.text ?? null}
            title={data.meta.t}
            source={passageSource({ title: `${data.meta.t} (${data.meta.c})`, place: tapped ? `§${tapped.num}` : undefined, author: "W. M. Branham" })}
            onClose={() => setTapped(null)}
          />
          <p className="mt-8 border-t border-border pt-4 text-xs text-muted-foreground">
            {t("manual.brochure.source")} · {t("manual.brochure.offlineReady")}
          </p>
          <nav className="mt-6 grid grid-cols-2 gap-3">
            {data.prev ? (
              <Link to="/manuel/brochure/$code" params={{ code: data.prev.c }} className="flex min-w-0 items-center gap-2 rounded-xl border border-border bg-card p-3 text-sm">
                <ChevronLeft className="h-4 w-4 shrink-0" />
                <span className="truncate">{data.prev.t}</span>
              </Link>
            ) : <span />}
            {data.next ? (
              <Link to="/manuel/brochure/$code" params={{ code: data.next.c }} className="flex min-w-0 items-center justify-end gap-2 rounded-xl border border-border bg-card p-3 text-sm">
                <span className="truncate">{data.next.t}</span>
                <ChevronRight className="h-4 w-4 shrink-0" />
              </Link>
            ) : <span />}
          </nav>
        </>
      )}
    </article>
  );
}