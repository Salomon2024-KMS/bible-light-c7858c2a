import { createContext, useCallback, useContext, useEffect, useMemo, useState } from "react";
import type { ReactNode } from "react";
import {
  baseDictionary,
  defaultLocale,
  dictionaries,
  locales,
  type LocaleCode,
  type TranslationKey,
} from "./locales";

const STORAGE_KEY = "bible-light.locale";

type I18nValue = {
  locale: LocaleCode;
  setLocale: (locale: LocaleCode) => void;
  t: (key: TranslationKey) => string;
};

// Shared across hot reloads so a re-evaluated module never orphans consumers.
const g = globalThis as { __blI18nCtx?: React.Context<I18nValue | null> };
const I18nContext = (g.__blI18nCtx ??= createContext<I18nValue | null>(null));

function isLocale(value: string | null): value is LocaleCode {
  return !!value && locales.some((l) => l.code === value);
}

export function I18nProvider({ children }: { children: ReactNode }) {
  const [locale, setLocaleState] = useState<LocaleCode>(defaultLocale);

  // Read the stored preference after hydration to avoid SSR mismatches.
  useEffect(() => {
    const stored = window.localStorage.getItem(STORAGE_KEY);
    if (isLocale(stored)) return setLocaleState(stored);
    // No explicit choice: follow the phone/browser language.
    const langs = navigator.languages?.length ? navigator.languages : [navigator.language];
    for (const l of langs) {
      const code = (l || "").toLowerCase().split("-")[0] ?? null;
      if (isLocale(code)) return setLocaleState(code);
    }
  }, []);

  const setLocale = useCallback((next: LocaleCode) => {
    setLocaleState(next);
    window.localStorage.setItem(STORAGE_KEY, next);
    document.documentElement.lang = next;
  }, []);

  useEffect(() => {
    document.documentElement.lang = locale;
  }, [locale]);

  const t = useCallback(
    (key: TranslationKey) => dictionaries[locale]?.[key] ?? baseDictionary[key] ?? key,
    [locale],
  );

  const value = useMemo(() => ({ locale, setLocale, t }), [locale, setLocale, t]);

  return <I18nContext.Provider value={value}>{children}</I18nContext.Provider>;
}

export function useI18n() {
  const ctx = useContext(I18nContext);
  if (!ctx) throw new Error("useI18n must be used inside I18nProvider");
  return ctx;
}
