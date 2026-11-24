import { useCallback, useEffect, useState } from "react";
import type { LocaleCode } from "@/i18n/locales";
import { useI18n } from "@/i18n/I18nProvider";

/** Default Bible translation for each app language (only free/licensed texts in DB). */
export const DEFAULT_TR_BY_LOCALE: Record<LocaleCode, string> = {
  fr: "ls1910",
  en: "bsb",
  es: "rv1865",
  pt: "blivre",
  ln: "lin_bib",
  sw: "swh_bib",
  kg: "lin_kg",
  lu: "lin_lu",
};

const KEY = "bible-light.translations";
const EVENT = "bible-light:translations";

function read(): Partial<Record<LocaleCode, string>> {
  try {
    return JSON.parse(localStorage.getItem(KEY) ?? "{}");
  } catch {
    return {};
  }
}

/** Per-language preferred translation map, shared across pages. */
export function useTranslationPrefs() {
  const [map, setMap] = useState<Partial<Record<LocaleCode, string>>>({});
  useEffect(() => {
    setMap(read());
    const on = () => setMap(read());
    window.addEventListener(EVENT, on);
    return () => window.removeEventListener(EVENT, on);
  }, []);
  const set = useCallback((locale: LocaleCode, tr: string) => {
    const next = { ...read(), [locale]: tr };
    localStorage.setItem(KEY, JSON.stringify(next));
    window.dispatchEvent(new Event(EVENT));
  }, []);
  const get = useCallback((locale: LocaleCode) => map[locale] ?? DEFAULT_TR_BY_LOCALE[locale], [map]);
  return { get, set };
}

/** Translation id to use by default for the current app language. */
export function usePreferredTranslation() {
  const { locale } = useI18n();
  return useTranslationPrefs().get(locale);
}
