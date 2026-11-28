import { useQuery } from "@tanstack/react-query";
import { Link } from "@tanstack/react-router";
import { ArrowUpRight } from "lucide-react";
import { useI18n } from "@/i18n/I18nProvider";
import { booksQuery, refLabel, strongOccurrencesQuery, strongQuery } from "@/lib/bible";
import { translateStrong } from "@/lib/translate.functions";
import { StrongText } from "./StrongText";
import { frenchPhonetic } from "@/lib/phonetics";
import { useAuth } from "@/hooks/useAuth";
import { stepLexiconQuery } from "@/lib/helloao-datasets";

/** Word study card for one Strong number: shown when a word is tapped. */
export function WordPanel({ id, onOpen, onNavigate }: { id: string; onOpen: (id: string) => void; onNavigate?: () => void }) {
  const { t, locale } = useI18n();
  const { data: s, isLoading, error } = useQuery(strongQuery(id));
  const { data: occ } = useQuery(strongOccurrencesQuery(id, 12));
  const { data: books } = useQuery(booksQuery);
  const { data: stepLex } = useQuery(stepLexiconQuery(id));
  useAuth();
  const { data: tr, isFetching: trLoading } = useQuery({
    queryKey: ["strong-tr2", id, locale],
    enabled: !!s && locale !== "en",
    staleTime: Infinity,
    queryFn: () => translateStrong({ data: { id, locale } }),
  });

  if (isLoading) return <p className="text-sm text-muted-foreground">{t("common.loading")}</p>;
  if (error || !s) return <p className="text-sm text-destructive">{t("common.error")}</p>;
  const isGreek = s.id.startsWith("G");
  const requiresTranslation = locale !== "en";
  const translationReady = !requiresTranslation || tr?.translated;
  // While loading, show the pending label; if translation failed, fall back to the original text.
  const showOriginal = translationReady || !trLoading;
  const definition = showOriginal ? (tr?.definition ?? s.definition) : null;
  const kjvDef = showOriginal ? (tr?.kjvDef ?? s.kjv_def) : null;
  const derivation = showOriginal ? (tr?.derivation ?? s.derivation) : null;
  const pendingLabel = trLoading ? t("word.translating") : t("word.translation_unavailable");

  const Row = ({ label, children }: { label: string; children: React.ReactNode }) => (
    <div className="grid grid-cols-[8.5rem_minmax(0,1fr)] gap-3 border-b border-border py-2.5 text-sm last:border-0">
      <dt className="text-muted-foreground">{label}</dt>
      <dd className="min-w-0 break-words">{children}</dd>
    </div>
  );

  return (
    <div className="space-y-4">
      <div className="flex items-end justify-between gap-3">
        <div className="min-w-0">
          <p className="text-xs font-semibold uppercase tracking-[0.18em] text-gold">{s.id}</p>
          <p className="mt-1 text-4xl leading-tight" dir={isGreek ? "ltr" : "rtl"} lang={isGreek ? "grc" : "hbo"}>
            {s.lemma}
          </p>
          <p className="mt-1 font-display text-xl italic text-muted-foreground">{s.translit}</p>
        </div>
        <Link
          to="/strong/$id"
          params={{ id: s.id }}
          onClick={onNavigate}
          className="inline-flex shrink-0 items-center gap-1 rounded-full bg-primary px-3 py-1.5 text-xs font-semibold text-primary-foreground"
        >
          {t("word.explore")} <ArrowUpRight className="h-3.5 w-3.5" />
        </Link>
      </div>
      <dl className="card-premium px-4 py-1">
        <Row label={t("word.strong")}>{s.id}</Row>
        <Row label={t("word.language")}>{isGreek ? t("word.greek") : t("word.hebrew")}</Row>
        <Row label={t("word.translit")}>{s.translit ?? "—"}</Row>
        <Row label={t("word.pron")}>{s.pronunciation ?? "—"}</Row>
        <Row label={t("word.pron_fr")}>{frenchPhonetic(s.translit) ?? "—"}</Row>
        <Row label={t("word.root")}>{derivation ? <StrongText text={derivation} onOpen={onOpen} /> : requiresTranslation && !translationReady ? pendingLabel : "—"}</Row>
        <Row label={t("word.grammar")}><span className="text-muted-foreground">{t("word.grammar.na")}</span></Row>
        <Row label={t("word.definition")}>{definition ? <StrongText text={definition} onOpen={onOpen} /> : requiresTranslation && !translationReady ? pendingLabel : "—"}</Row>
        <Row label={t("word.kjv")}>{kjvDef ?? (requiresTranslation && !translationReady ? pendingLabel : "—")}</Row>
        <Row label={t("word.occurrences")}>{s.occurrences}</Row>
      </dl>
      {stepLex?.senses.length ? (
        <section className="card-premium space-y-3 p-4">
          <div>
            <p className="text-xs font-semibold uppercase tracking-[0.18em] text-gold">{t("step.title")}</p>
            <p className="text-[11px] text-muted-foreground">{t("step.subtitle")}</p>
          </div>
          <div className="space-y-3">
            {stepLex.senses.map((sense, idx) => (
              <div key={`${sense.id}-${idx}`} className="border-t border-border pt-3 first:border-0 first:pt-0">
                <div className="flex flex-wrap items-baseline justify-between gap-2">
                  <div className="flex flex-wrap items-baseline gap-2">
                    {stepLex.senses.length > 1 ? (
                      <span className="rounded-full bg-gold/15 px-2 py-0.5 text-[11px] font-semibold text-gold">
                        {t("step.sense")} {idx + 1}
                      </span>
                    ) : null}
                    {sense.gloss ? <span className="font-display text-base font-semibold">{sense.gloss}</span> : null}
                    {sense.lemma ? (
                      <span className="text-sm text-muted-foreground" dir={isGreek ? "ltr" : "rtl"}>
                        {sense.lemma}
                      </span>
                    ) : null}
                  </div>
                  {sense.partOfSpeech ? (
                    <span className="rounded border border-border px-1.5 py-0.5 text-[11px] text-muted-foreground">
                      {sense.partOfSpeech}
                    </span>
                  ) : null}
                </div>
                {sense.definition ? (
                  <p className="mt-1.5 whitespace-pre-line text-xs leading-relaxed text-muted-foreground">
                    {sense.definition}
                  </p>
                ) : null}
              </div>
            ))}
          </div>
          <p className="text-[11px] text-muted-foreground">{t("step.source")}</p>
        </section>
      ) : null}
      {occ?.length ? (
        <div>
          <p className="mb-2 text-xs font-semibold uppercase tracking-[0.18em] text-muted-foreground">{t("word.passages")}</p>
          <div className="flex flex-wrap gap-2">
            {occ.map((r) => (
              <Link
                key={`${r.book}.${r.chapter}.${r.verse}`}
                to="/bible"
                search={{ b: r.book, c: r.chapter, v: r.verse }}
                onClick={onNavigate}
                className="rounded-full border border-border px-3 py-1 text-xs hover:border-gold"
              >
                {refLabel(books, r.book, r.chapter, r.verse, locale)}
              </Link>
            ))}
          </div>
        </div>
      ) : null}
      <p className="text-xs text-muted-foreground">
        {translationReady && requiresTranslation
          ? t("word.source.tr")
          : trLoading
            ? t("word.translating")
            : t("word.source")}
      </p>
    </div>
  );
}
