import { useI18n } from "@/i18n/I18nProvider";

/** Etymological meaning of a biblical name (Hitchcock, public domain). */
export function NameMeaning({ en, fr }: { en: string | null; fr: string | null }) {
  const { t, locale } = useI18n();
  const text = locale === "en" ? en : (fr ?? en);
  if (!text) return null;
  return (
    <section className="card-premium p-4">
      <p className="text-xs font-semibold uppercase tracking-[0.18em] text-gold">{t("name.meaning")}</p>
      <p className="mt-1 font-display text-xl italic">« {text} »</p>
      <p className="mt-2 text-xs text-muted-foreground">{t("common.source")} : {t("name.meaning_src")}</p>
    </section>
  );
}
