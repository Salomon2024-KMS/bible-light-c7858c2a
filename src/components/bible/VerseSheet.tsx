import { useEffect, useState } from "react";
import { useQuery } from "@tanstack/react-query";
import { Link } from "@tanstack/react-router";
import { Bookmark, BookmarkCheck, Brain, Columns3, ImageIcon, Share2 } from "lucide-react";
import { addMemoryVerse } from "@/lib/personal";
import { toast } from "sonner";
import { Drawer, DrawerContent, DrawerHeader, DrawerTitle } from "@/components/ui/drawer";
import { useI18n } from "@/i18n/I18nProvider";
import {
  HIGHLIGHT_COLORS,
  booksQuery,
  crossRefsQuery,
  refLabel,
  stripTags,
  verseQuery,
  type HighlightColor,
  type Verse,
} from "@/lib/bible";
import { KjvTokens } from "./KjvTokens";
import { WordPanel } from "./WordPanel";

type Props = {
  verse: Verse | null;
  translation: string;
  translationName: string;
  signedIn: boolean;
  highlight?: HighlightColor | undefined;
  bookmarked: boolean;
  note?: string | undefined;
  onHighlight: (c: HighlightColor | null) => void;
  onBookmark: (on: boolean) => void;
  onSaveNote: (content: string) => void;
  onClose: () => void;
  initialWord?: string | null | undefined;
};

export function VerseSheet(p: Props) {
  const { t, locale } = useI18n();
  const { data: books } = useQuery(booksQuery);
  const v = p.verse;
  const [word, setWord] = useState<string | null>(null);
  const [note, setNote] = useState("");
  useEffect(() => {
    setWord(p.initialWord ?? null);
    setNote(p.note ?? "");
  }, [v?.book, v?.chapter, v?.verse, p.initialWord, p.note]);

  const xrefs = useQuery({ ...crossRefsQuery(v?.book ?? 0, v?.chapter ?? 0, v?.verse ?? 0), enabled: !!v });
  const kjv = useQuery({ ...verseQuery("kjv", v?.book ?? 0, v?.chapter ?? 0, v?.verse ?? 0), enabled: !!v });

  const label = v ? refLabel(books, v.book, v.chapter, v.verse, locale) : "";
  const plain = v ? stripTags(v.text) : "";

  const share = async () => {
    const text = `« ${plain} » — ${label} (${p.translationName})`;
    try {
      if (navigator.share) await navigator.share({ text });
      else {
        await navigator.clipboard.writeText(text);
        toast.success(t("verse.copied"));
      }
    } catch {
      /* cancelled */
    }
  };

  return (
    <Drawer open={!!v} onOpenChange={(o) => !o && p.onClose()}>
      <DrawerContent className="max-h-[88vh]">
        <div className="mx-auto w-full max-w-lg overflow-y-auto px-5 pb-10">
          <DrawerHeader className="px-0 text-left">
            <DrawerTitle className="font-display text-2xl">{label}</DrawerTitle>
          </DrawerHeader>
          {word ? (
            <div className="space-y-3">
              <button type="button" onClick={() => setWord(null)} className="text-xs font-semibold text-gold">
                ← {label}
              </button>
              <WordPanel id={word} onOpen={setWord} onNavigate={p.onClose} />
            </div>
          ) : v ? (
            <div className="space-y-6">
              <p className="font-scripture text-lg leading-relaxed">{plain}</p>

              <section>
                <p className="mb-2 text-xs font-semibold uppercase tracking-[0.18em] text-muted-foreground">{t("verse.highlight")}</p>
                <div className="flex items-center gap-3">
                  {HIGHLIGHT_COLORS.map((c) => (
                    <button
                      key={c}
                      type="button"
                      aria-label={c}
                      onClick={() => p.onHighlight(c)}
                      className={`h-9 w-9 rounded-full border-2 ${p.highlight === c ? "border-foreground" : "border-transparent"} disabled:opacity-40`}
                      style={{ background: `var(--hl-${c})` }}
                    />
                  ))}
                  {p.highlight ? (
                    <button type="button" onClick={() => p.onHighlight(null)} className="text-xs text-muted-foreground underline">
                      {t("verse.remove_highlight")}
                    </button>
                  ) : null}
                </div>
              </section>

              <div className="grid grid-cols-3 gap-2">
                <button
                  type="button"
                  onClick={() => p.onBookmark(!p.bookmarked)}
                  className="card-premium flex flex-col items-center gap-1 py-3 text-xs disabled:opacity-40"
                >
                  {p.bookmarked ? <BookmarkCheck className="h-5 w-5 text-gold" /> : <Bookmark className="h-5 w-5" />}
                  {p.bookmarked ? t("verse.bookmarked") : t("verse.bookmark")}
                </button>
                <Link to="/partager" search={{ t: p.translation, b: v.book, c: v.chapter, v: v.verse }} onClick={p.onClose} className="card-premium flex flex-col items-center gap-1 py-3 text-xs">
                  <Share2 className="h-5 w-5" />
                  {t("verse.share")}
                </Link>
                <Link
                  to="/comparer"
                  search={{ b: v.book, c: v.chapter, v: v.verse }}
                  onClick={p.onClose}
                  className="card-premium flex flex-col items-center gap-1 py-3 text-xs"
                >
                  <Columns3 className="h-5 w-5" />
                  {t("reader.compare")}
                </Link>
              </div>
              <div className="grid grid-cols-2 gap-2">
                <button type="button" onClick={share} className="card-premium flex items-center justify-center gap-2 py-3 text-xs">
                  <ImageIcon className="h-5 w-5" /> {t("verse.copy_text")}
                </button>
                <button
                  type="button"
                  onClick={async () => {
                    try {
                      await addMemoryVerse({ book: v.book, chapter: v.chapter, verse: v.verse, translation_id: p.translation, text: plain });
                      toast.success(t("mem.added"));
                    } catch (e) {
                      toast.error((e as Error).message);
                    }
                  }}
                  className="card-premium flex items-center justify-center gap-2 py-3 text-xs disabled:opacity-40"
                >
                  <Brain className="h-5 w-5" /> {t("mem.add_verse")}
                </button>
              </div>

              <section>
                <p className="mb-2 text-xs font-semibold uppercase tracking-[0.18em] text-muted-foreground">{t("verse.note")}</p>
                <textarea
                  value={note}
                  onChange={(e) => setNote(e.target.value)}
                  placeholder={t("verse.note.placeholder")}
                  rows={3}
                  className="w-full rounded-xl border border-input bg-card p-3 text-sm outline-none focus:border-gold"
                />
                <button
                  type="button"
                  onClick={() => p.onSaveNote(note)}
                  className="mt-2 rounded-full bg-primary px-4 py-1.5 text-xs font-semibold text-primary-foreground"
                >
                  {t("common.save")}
                </button>
              </section>

              {kjv.data ? (
                <section>
                  <p className="text-xs font-semibold uppercase tracking-[0.18em] text-muted-foreground">{t("verse.original")}</p>
                  <p className="mb-2 text-xs text-muted-foreground">{t("verse.original.hint")}</p>
                  <p className="card-premium p-4 font-scripture leading-loose">
                    <KjvTokens raw={kjv.data.text} onWord={setWord} />
                  </p>
                </section>
              ) : null}

              <section>
                <p className="mb-2 text-xs font-semibold uppercase tracking-[0.18em] text-muted-foreground">{t("verse.crossrefs")}</p>
                {xrefs.data?.length ? (
                  <div className="flex flex-wrap gap-2">
                    {xrefs.data.map((r, i) => (
                      <Link
                        key={i}
                        to="/bible"
                        search={{ t: p.translation, b: r.to_book, c: r.to_chapter, v: r.to_verse }}
                        onClick={p.onClose}
                        className="rounded-full border border-border px-3 py-1 text-xs hover:border-gold"
                      >
                        {refLabel(books, r.to_book, r.to_chapter, r.to_verse, locale)}
                        {r.to_verse_end ? `-${r.to_verse_end}` : ""}
                      </Link>
                    ))}
                  </div>
                ) : (
                  <p className="text-sm text-muted-foreground">{t("verse.crossrefs.none")}</p>
                )}
                <p className="mt-2 text-[11px] text-muted-foreground">OpenBible.info — CC BY</p>
              </section>
            </div>
          ) : null}
        </div>
      </DrawerContent>
    </Drawer>
  );
}
