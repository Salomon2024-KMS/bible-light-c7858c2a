import { useCallback, useEffect, useState } from "react";

export type ReaderSettings = {
  size: number; // px
  font: "serif" | "sans" | "display";
  spacing: number; // line-height
  numbers: boolean;
};
const KEY = "bible-light.reader";
const DEFAULTS: ReaderSettings = { size: 19, font: "serif", spacing: 1.8, numbers: true };

export function useReaderSettings() {
  const [s, setS] = useState<ReaderSettings>(DEFAULTS);
  useEffect(() => {
    try {
      const raw = localStorage.getItem(KEY);
      if (raw) setS({ ...DEFAULTS, ...JSON.parse(raw) });
    } catch {
      /* ignore */
    }
  }, []);
  const update = useCallback((patch: Partial<ReaderSettings>) => {
    setS((prev) => {
      const next = { ...prev, ...patch };
      localStorage.setItem(KEY, JSON.stringify(next));
      return next;
    });
  }, []);
  return [s, update] as const;
}

export const fontClass = (f: ReaderSettings["font"]) =>
  f === "sans" ? "font-sans" : f === "display" ? "font-display" : "font-scripture";
