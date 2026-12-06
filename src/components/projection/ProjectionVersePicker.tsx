import { Button } from "@/components/ui/button";
import { useI18n } from "@/i18n/I18nProvider";
import type { Book, Translation, Verse } from "@/lib/bible";
import { filterBooksForTranslation, normalizeBookForTranslation } from "@/lib/embedded-bibles";
import type { ProgramVerseSource } from "@/lib/projection-program";

export function ProjectionVersePicker({
  books,
  translations,
  verses,
  source,
  secondTr,
  onSource,
  onSecondTr,
}: {
  books: Book[];
  translations: Translation[];
  verses: Verse[];
  source: ProgramVerseSource;
  secondTr: string;
  onSource: (source: ProgramVerseSource) => void;
  onSecondTr: (tr: string) => void;
}) {
  const { t, locale } = useI18n();
  const currentBook = books.find((book) => book.num === source.book);
  return (
    <div className="space-y-2">
      <label className="grid gap-1 text-xs">
        {t("projection.version")}
        <select
          aria-label={t("projection.version")}
          value={source.tr}
          onChange={(event) => {
            const tr = event.target.value;
            const normalized = normalizeBookForTranslation(tr, source.book, source.chapter);
            onSource({
              ...source,
              tr,
              ...normalized,
              verse: normalized.book === source.book ? source.verse : 1,
            });
            if (tr === secondTr) onSecondTr("");
          }}
          className="h-8 w-full rounded-md border border-border bg-background px-2 text-foreground"
        >
          {translations.map((translation) => (
            <option key={translation.id} value={translation.id}>
              {translation.name}
            </option>
          ))}
        </select>
      </label>
      <label className="grid gap-1 text-xs">
        {t("projection.secondVersion")}
        <select
          aria-label={t("projection.secondVersion")}
          value={secondTr}
          onChange={(event) => onSecondTr(event.target.value)}
          className="h-8 w-full rounded-md border border-border bg-background px-2 text-foreground"
        >
          <option value="">{t("projection.none")}</option>
          {translations
            .filter((translation) => translation.id !== source.tr)
            .map((translation) => (
              <option key={translation.id} value={translation.id}>
                {translation.name}
              </option>
            ))}
        </select>
      </label>
      <div className="grid grid-cols-[minmax(0,1fr)_5rem] gap-2">
        <label className="grid min-w-0 gap-1 text-xs">
          {t("projection.book")}
          <select
            aria-label={t("projection.book")}
            value={source.book}
            onChange={(event) =>
              onSource({ ...source, book: Number(event.target.value), chapter: 1, verse: 1 })
            }
            className="h-8 w-full rounded-md border border-border bg-background px-2 text-foreground"
          >
            {filterBooksForTranslation(books, source.tr).map((book) => (
              <option key={book.num} value={book.num}>
                {locale === "en" ? book.name_en : book.name_fr}
              </option>
            ))}
          </select>
        </label>
        <label className="grid gap-1 text-xs">
          {t("projection.chapter")}
          <select
            aria-label={t("projection.chapter")}
            value={source.chapter}
            onChange={(event) =>
              onSource({ ...source, chapter: Number(event.target.value), verse: 1 })
            }
            className="h-8 rounded-md border border-border bg-background px-2 text-foreground"
          >
            {Array.from({ length: currentBook?.chapters ?? 1 }, (_, index) => (
              <option key={index + 1} value={index + 1}>
                {index + 1}
              </option>
            ))}
          </select>
        </label>
      </div>
      <div className="grid grid-cols-6 gap-1" aria-label={t("projection.verses")}>
        {verses.map((verse) => (
          <Button
            key={verse.verse}
            type="button"
            variant={source.verse === verse.verse ? "secondary" : "outline"}
            aria-label={`${t("projection.verse")} ${verse.verse}`}
            aria-pressed={source.verse === verse.verse}
            className="h-8 min-w-0 px-0"
            onClick={() => onSource({ ...source, verse: verse.verse })}
          >
            {verse.verse}
          </Button>
        ))}
      </div>
    </div>
  );
}
