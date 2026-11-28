import { useMemo, useState } from "react";
import { createFileRoute, Link, useNavigate } from "@tanstack/react-router";
import { useQuery } from "@tanstack/react-query";
import { z } from "zod";
import { BookOpen, ChevronDown, ChevronsLeft, ChevronsRight } from "lucide-react";
import { AppScreen } from "@/components/layout/AppScreen";
import { PageLoader } from "@/components/layout/PageLoader";
import { WordPanel } from "@/components/bible/WordPanel";
import { Button } from "@/components/ui/button";
import { Sheet, SheetContent, SheetHeader, SheetTitle } from "@/components/ui/sheet";
import { Switch } from "@/components/ui/switch";
import { useI18n } from "@/i18n/I18nProvider";
import { bookLabel } from "@/lib/book-names-ln";
import { booksQuery, chapterQuery, stripTags } from "@/lib/bible";
import { usePreferredTranslation } from "@/lib/preferred-translation";
import { interlinearChapterQuery } from "@/lib/helloao-datasets";

const searchSchema = z.object({
  b: z.coerce.number().int().min(1).max(66).optional(),
  c: z.coerce.number().int().min(1).max(150).optional(),
  v: z.coerce.number().int().min(1).optional(),
});

export const Route = createFileRoute("/interlineaire")({
  validateSearch: searchSchema,
  staticData: { sitemap: true },
  head: () => ({
    meta: [
      { title: "Bible Interlinéaire Hébreu & Grec — Bible Light" },
      { name: "description", content: "Étudiez la Bible mot à mot en hébreu et en grec avec translittération, analyse grammaticale et codes Strong." },
      { property: "og:title", content: "Bible Interlinéaire Hébreu & Grec — Bible Light" },
      { property: "og:description", content: "Lecteur interlinéaire complet de l'Ancien et du Nouveau Testament sur Bible Light." },
      { property: "og:type", content: "website" },
      { name: "twitter:card", content: "summary" },
    ],
  }),
  component: InterlinearPage,
});

function InterlinearPage() {
  const search = Route.useSearch();
  const navigate = useNavigate();
  const { t, locale } = useI18n();
  const tr = usePreferredTranslation();
  const b = search.b ?? 1;
  const c = search.c ?? 1;

  const [showTranslation, setShowTranslation] = useState(true);
  const [showGrammar, setShowGrammar] = useState(true);
  const [pickerOpen, setPickerOpen] = useState(false);
  const [pickBook, setPickBook] = useState<number | null>(null);
  const [activeStrong, setActiveStrong] = useState<string | null>(null);

  const { data: books } = useQuery(booksQuery);
  const bookObj = useMemo(() => books?.find((x) => x.num === b), [books, b]);
  const bookName = bookObj ? bookLabel(bookObj, locale) : `#${b}`;
  const isHebrew = b <= 39;

  const interQ = useQuery(interlinearChapterQuery(b, c));
  const parallelQ = useQuery({ ...chapterQuery(tr, b, c), enabled: showTranslation });

  const parallelByVerse = useMemo(() => {
    const m = new Map<number, string>();
    for (const v of parallelQ.data ?? []) m.set(v.verse, stripTags(v.text));
    return m;
  }, [parallelQ.data]);

  const go = (nb: number, nc: number) =>
    navigate({ to: "/interlineaire", search: { b: nb, c: nc } });

  const prev = () => {
    if (c > 1) {
      void go(b, c - 1);
      return;
    }
    const prevBook = books?.find((x) => x.num === b - 1);
    if (prevBook) void go(prevBook.num, prevBook.chapters);
  };
  const next = () => {
    if (bookObj && c < bookObj.chapters) {
      void go(b, c + 1);
      return;
    }
    const nextBook = books?.find((x) => x.num === b + 1);
    if (nextBook) void go(nextBook.num, 1);
  };

  return (
    <AppScreen
      title={t("interlinear.title")}
      subtitle={isHebrew ? t("interlinear.hebrew_rtl") : t("interlinear.greek_ltr")}
      action={
        <Link to="/bible" search={{ t: tr, b, c }} className="inline-flex items-center gap-1.5 text-sm font-medium text-gold">
          <BookOpen className="h-4 w-4" /> {t("interlinear.back_reader")}
        </Link>
      }
    >
      {/* Chapter navigation bar */}
      <div className="card-premium flex items-center justify-between gap-2 px-2 py-2">
        <button
          type="button"
          onClick={prev}
          disabled={b === 1 && c === 1}
          aria-label={t("reader.prev")}
          className="grid h-10 w-10 place-items-center rounded-full hover:bg-accent disabled:opacity-30"
        >
          <ChevronsLeft className="h-5 w-5" />
        </button>
        <button
          type="button"
          onClick={() => { setPickBook(null); setPickerOpen(true); }}
          className="inline-flex items-center gap-1.5 rounded-full px-4 py-1.5 font-display text-lg font-semibold hover:bg-accent"
        >
          {bookName} {c} <ChevronDown className="h-4 w-4 text-gold" />
        </button>
        <button
          type="button"
          onClick={next}
          disabled={b === 66 && c === (bookObj?.chapters ?? 22)}
          aria-label={t("reader.next")}
          className="grid h-10 w-10 place-items-center rounded-full hover:bg-accent disabled:opacity-30"
        >
          <ChevronsRight className="h-5 w-5" />
        </button>
      </div>

      {/* Display options */}
      <div className="card-premium flex flex-wrap items-center justify-between gap-4 px-4 py-3 text-xs">
        <label className="flex items-center gap-2">
          <Switch checked={showTranslation} onCheckedChange={setShowTranslation} />
          <span>{t("interlinear.show_translation")} ({tr.toUpperCase()})</span>
        </label>
        <label className="flex items-center gap-2">
          <Switch checked={showGrammar} onCheckedChange={setShowGrammar} />
          <span>{t("interlinear.show_grammar")}</span>
        </label>
      </div>

      <p className="text-xs text-muted-foreground">{t("interlinear.tap_word")}</p>

      {interQ.isLoading ? (
        <PageLoader />
      ) : interQ.isError ? (
        <div className="card-premium space-y-3 p-6 text-center">
          <p className="text-sm text-muted-foreground">{t("interlinear.offline_error")}</p>
          <Button type="button" variant="outline" onClick={() => interQ.refetch()} className="rounded-full">
            {t("common.retry")}
          </Button>
        </div>
      ) : (
        <div className="space-y-4">
          {(interQ.data ?? []).map((v) => {
            const parallel = parallelByVerse.get(v.verse);
            const highlighted = search.v === v.verse;
            return (
              <article
                key={v.verse}
                className={`card-premium space-y-3 p-4 ${highlighted ? "border-gold ring-1 ring-gold/40" : ""}`}
              >
                <div className="flex items-baseline gap-2.5">
                  <span className="inline-grid h-6 min-w-6 shrink-0 place-items-center rounded-full bg-gold/15 px-2 text-xs font-bold text-gold">
                    {v.verse}
                  </span>
                  {showTranslation && parallel ? (
                    <p className="scripture text-sm leading-relaxed text-muted-foreground">{parallel}</p>
                  ) : null}
                </div>

                <div
                  dir={isHebrew ? "rtl" : "ltr"}
                  className="flex flex-wrap gap-2"
                >
                  {v.words.map((w) => {
                    const clickable = Boolean(w.strongs);
                    return (
                      <button
                        key={w.pos}
                        type="button"
                        disabled={!clickable}
                        onClick={() => w.strongs && setActiveStrong(w.strongs)}
                        title={w.parsingFull ?? undefined}
                        className={`flex min-w-[4.5rem] flex-col items-center rounded-xl border border-border bg-background/60 px-2.5 py-2 text-center transition ${clickable ? "hover:border-gold hover:bg-accent/50" : "cursor-default opacity-80"}`}
                      >
                        {w.strongs ? (
                          <span dir="ltr" className="text-[10px] font-semibold text-gold">{w.strongs}</span>
                        ) : null}
                        <span
                          lang={w.language === "greek" ? "grc" : "hbo"}
                          className="mt-0.5 text-xl font-semibold leading-snug"
                        >
                          {w.text}
                        </span>
                        {w.transliteration ? (
                          <span dir="ltr" className="mt-0.5 text-[11px] italic text-muted-foreground">
                            {w.transliteration}
                          </span>
                        ) : null}
                        {w.gloss ? (
                          <span dir="ltr" className="mt-1 text-xs font-medium leading-tight">
                            {w.gloss}
                          </span>
                        ) : null}
                        {showGrammar && w.parsing ? (
                          <span dir="ltr" className="mt-1 rounded bg-secondary px-1.5 py-0.5 text-[10px] text-muted-foreground">
                            {w.parsing}
                          </span>
                        ) : null}
                      </button>
                    );
                  })}
                </div>
              </article>
            );
          })}
        </div>
      )}

      <p className="text-xs text-muted-foreground">{t("interlinear.source")}</p>

      {/* Book & chapter picker */}
      <Sheet open={pickerOpen} onOpenChange={setPickerOpen}>
        <SheetContent side="bottom" className="max-h-[80vh] overflow-y-auto">
          <SheetHeader>
            <SheetTitle className="font-display text-2xl">
              {pickBook ? bookLabel(books?.find((x) => x.num === pickBook)!, locale) : t("interlinear.title")}
            </SheetTitle>
          </SheetHeader>
          <div className="p-4">
            {!pickBook ? (
              <div className="grid grid-cols-2 gap-2 sm:grid-cols-3">
                {(books ?? []).map((bk) => (
                  <button
                    key={bk.num}
                    type="button"
                    onClick={() => setPickBook(bk.num)}
                    className={`rounded-xl border px-3 py-2 text-left text-xs font-medium ${bk.num === b ? "border-gold bg-accent" : "border-border"}`}
                  >
                    {bookLabel(bk, locale)}
                  </button>
                ))}
              </div>
            ) : (
              <div className="space-y-3">
                <button type="button" onClick={() => setPickBook(null)} className="text-xs font-medium text-gold">
                  ← {t("common.back")}
                </button>
                <div className="grid grid-cols-6 gap-2 sm:grid-cols-10">
                  {Array.from({ length: books?.find((x) => x.num === pickBook)?.chapters ?? 1 }, (_, i) => i + 1).map((ch) => (
                    <button
                      key={ch}
                      type="button"
                      onClick={() => { setPickerOpen(false); go(pickBook, ch); }}
                      className={`rounded-lg border py-2 text-xs font-semibold ${pickBook === b && ch === c ? "border-gold bg-accent" : "border-border"}`}
                    >
                      {ch}
                    </button>
                  ))}
                </div>
              </div>
            )}
          </div>
        </SheetContent>
      </Sheet>

      {/* Strong + STEPBible WordPanel sheet */}
      <Sheet open={Boolean(activeStrong)} onOpenChange={(o) => !o && setActiveStrong(null)}>
        <SheetContent side="bottom" className="max-h-[85vh] overflow-y-auto">
          <SheetHeader>
            <SheetTitle className="font-display text-2xl">{activeStrong ?? ""}</SheetTitle>
          </SheetHeader>
          <div className="p-4">
            {activeStrong ? (
              <WordPanel id={activeStrong} onOpen={setActiveStrong} onNavigate={() => setActiveStrong(null)} />
            ) : null}
          </div>
        </SheetContent>
      </Sheet>
    </AppScreen>
  );
}