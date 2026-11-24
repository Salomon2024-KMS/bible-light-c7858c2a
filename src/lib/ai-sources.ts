import { useCallback, useEffect, useState } from "react";

/** Selectable knowledge sources for the AI assistant (shared client/server). */
export const AI_TRANSLATIONS = ["ls1910", "kjf", "darby", "crampon", "kjv", "bsb", "rv1865", "blivre", "lin_bib", "nwt_ln", "swh_bib", "lin_kg", "lin_lu"] as const;
export const AI_COMMENTARIES = ["matthew-henry", "jamieson-fausset-brown", "adam-clarke"] as const;

export type AiSources = {
  translations: string[];
  strong: boolean;
  crossRefs: boolean;
  encyclopedia: boolean;
  commentaries: string[];
};

export const DEFAULT_AI_SOURCES: AiSources = {
  translations: [...AI_TRANSLATIONS],
  strong: true,
  crossRefs: true,
  encyclopedia: true,
  commentaries: [...AI_COMMENTARIES],
};

/** Sanitises untrusted input into a valid AiSources object. */
export function normalizeSources(raw: unknown): AiSources {
  const r = (raw ?? {}) as Partial<AiSources>;
  const pick = <T extends string>(list: readonly T[], v: unknown, d: T[]) =>
    Array.isArray(v) ? list.filter((x) => v.includes(x)) : d;
  const translations = pick(AI_TRANSLATIONS, r.translations, [...AI_TRANSLATIONS]);
  return {
    translations: translations.length ? translations : ["ls1910"],
    strong: r.strong !== false,
    crossRefs: r.crossRefs !== false,
    encyclopedia: r.encyclopedia !== false,
    commentaries: pick(AI_COMMENTARIES, r.commentaries, [...AI_COMMENTARIES]),
  };
}

const KEY = "bible-light.ai-sources";

export function useAiSources() {
  const [sources, setState] = useState<AiSources>(DEFAULT_AI_SOURCES);
  useEffect(() => {
    try {
      const s = localStorage.getItem(KEY);
      if (s) setState(normalizeSources(JSON.parse(s)));
    } catch {
      /* ignore */
    }
  }, []);
  const setSources = useCallback((next: AiSources) => {
    const n = normalizeSources(next);
    setState(n);
    localStorage.setItem(KEY, JSON.stringify(n));
  }, []);
  return { sources, setSources };
}
