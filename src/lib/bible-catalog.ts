import type { Translation, Verse } from "@/lib/bible";
import {
  isOnlineBibleCached,
  markOnlineBibleCached,
  saveOfflineBookChapters,
  saveOfflineChapter,
} from "@/lib/offline";
import { HELLOAO_TO_BOOK_NUM, parseHelloAoChapter } from "@/lib/online-bibles";
import { fetchYouVersionCatalog, fetchYouVersionChapter } from "@/lib/youversion.functions";

const HELLOAO_BASE = "https://bible.helloao.org/api";
const INSTALLED_KEY = "bible-light.catalog-installed-v1";

export type CatalogSource = "helloao" | "youversion";
export type CatalogCategory = "all" | "fr" | "africa" | "en" | "classic" | "installed";

export type CatalogBible = {
  id: string;
  name: string;
  abbreviation: string;
  language: string;
  languageName: string;
  license: string;
  source: CatalogSource;
  sourceUrl: string;
  booksCount: number;
  youversionId?: number;
};

export type InstalledCatalogBible = Translation & {
  source: CatalogSource;
  youversionId?: number;
  abbreviation?: string;
};

export const AFRICAN_LANGS = new Set([
  "ln", "lin", "sw", "swh", "swa", "yo", "yor", "ig", "ibo", "ha", "hau",
  "ak", "aka", "tw", "twi", "ee", "ewe", "dyu", "am", "amh", "sn", "sna",
  "lg", "lug", "ki", "kik", "mg", "mlg", "rw", "kin", "rn", "run", "kg",
  "kon", "lua", "wo", "wol", "bm", "bam", "om", "orm", "zu", "zul", "xh",
  "xho", "ny", "nya", "bem", "ts", "tso", "st", "sot", "tn", "tsn", "so", "som",
]);

export const CLASSIC_LANGS = new Set([
  "la", "lat", "grc", "el", "ell", "hbo", "he", "heb", "cop", "arc", "syr", "chu", "gez",
]);

const LANG_NAMES: Record<string, string> = {
  fr: "Français", fra: "Français", fre: "Français",
  en: "Anglais", eng: "Anglais",
  ln: "Lingala", lin: "Lingala",
  sw: "Swahili", swh: "Swahili", swa: "Swahili",
  yo: "Yoruba", yor: "Yoruba",
  ig: "Igbo", ibo: "Igbo",
  ha: "Haoussa", hau: "Haoussa",
  ak: "Akan / Twi", aka: "Akan / Twi", twi: "Twi",
  sn: "Shona", sna: "Shona",
  rw: "Kinyarwanda", kin: "Kinyarwanda",
  rn: "Kirundi", run: "Kirundi",
  am: "Amharique", amh: "Amharique",
  lg: "Luganda", lug: "Luganda",
  mg: "Malgache", mlg: "Malgache",
  es: "Espagnol", spa: "Espagnol",
  pt: "Portugais", por: "Portugais",
  de: "Allemand", deu: "Allemand",
  it: "Italien", ita: "Italien",
  ar: "Arabe", arb: "Arabe", ara: "Arabe",
  la: "Latin", lat: "Latin",
  grc: "Grec ancien", hbo: "Hébreu ancien", cop: "Copte", arc: "Araméen",
};

export function formatLangName(code: string, fallback?: string): string {
  const low = code.toLowerCase();
  return LANG_NAMES[low] ?? fallback ?? code.toUpperCase();
}

export function matchesCategory(b: CatalogBible, cat: CatalogCategory, installedIds: Set<string>): boolean {
  if (cat === "all") return true;
  if (cat === "installed") return installedIds.has(b.id) || isOnlineBibleCached(b.id);
  const l = b.language.toLowerCase();
  if (cat === "fr") return l === "fr" || l === "fra" || l === "fre";
  if (cat === "en") return l === "en" || l === "eng";
  if (cat === "africa") return AFRICAN_LANGS.has(l);
  if (cat === "classic") return CLASSIC_LANGS.has(l);
  return true;
}

export function filterCatalogBibles(
  list: CatalogBible[],
  query: string,
  category: CatalogCategory,
  language: string,
  installedIds: Set<string>,
): CatalogBible[] {
  const q = query.trim().toLowerCase();
  return list.filter((b) => {
    if (!matchesCategory(b, category, installedIds)) return false;
    if (language !== "all" && b.language.toLowerCase() !== language) return false;
    if (!q) return true;
    return (
      b.name.toLowerCase().includes(q) ||
      b.abbreviation.toLowerCase().includes(q) ||
      b.language.toLowerCase().includes(q) ||
      b.languageName.toLowerCase().includes(q)
    );
  });
}

const listeners = new Set<(list: InstalledCatalogBible[]) => void>();

export function listInstalledCatalogBibles(): InstalledCatalogBible[] {
  if (typeof localStorage === "undefined") return [];
  try {
    const raw = JSON.parse(localStorage.getItem(INSTALLED_KEY) ?? "[]");
    return Array.isArray(raw) ? (raw as InstalledCatalogBible[]) : [];
  } catch {
    return [];
  }
}

export function getInstalledCatalogBible(id: string): InstalledCatalogBible | undefined {
  return listInstalledCatalogBibles().find((x) => x.id === id);
}

export function saveInstalledCatalogBible(bible: CatalogBible): InstalledCatalogBible {
  const cur = listInstalledCatalogBibles();
  const entry: InstalledCatalogBible = {
    id: bible.id,
    name: bible.name,
    language: bible.language,
    license: bible.license,
    source_url: bible.sourceUrl,
    has_strongs: false,
    online: false,
    source: bible.source,
    ...(bible.youversionId ? { youversionId: bible.youversionId } : {}),
    abbreviation: bible.abbreviation,
  };
  const next = [...cur.filter((x) => x.id !== entry.id), entry];
  if (typeof localStorage !== "undefined") {
    localStorage.setItem(INSTALLED_KEY, JSON.stringify(next));
  }
  listeners.forEach((fn) => fn(next));
  return entry;
}

export function onInstalledCatalogChange(fn: (list: InstalledCatalogBible[]) => void): () => void {
  listeners.add(fn);
  fn(listInstalledCatalogBibles());
  return () => { listeners.delete(fn); };
}

export type DownloadStatus = { state: "idle" | "downloading" | "done" | "error"; progress?: number };
const dlState = new Map<string, DownloadStatus>();
const dlListeners = new Set<() => void>();

export const getCatalogDownloadStatus = (id: string): DownloadStatus => {
  if (isOnlineBibleCached(id)) return { state: "done", progress: 100 };
  return dlState.get(id) ?? { state: "idle" };
};

export function onCatalogDownloadChange(fn: () => void): () => void {
  dlListeners.add(fn);
  return () => { dlListeners.delete(fn); };
}

function setDl(id: string, status: DownloadStatus) {
  dlState.set(id, status);
  dlListeners.forEach((fn) => fn());
}

type CompletePayload = {
  books?: Array<{
    id?: string;
    chapters?: Array<{ chapter?: { number?: number; content?: unknown } }>;
  }>;
};

/**
 * Installs a Bible from the catalog and downloads it silently in the background into IndexedDB.
 */
export async function installAndDownloadCatalogBible(bible: CatalogBible): Promise<void> {
  saveInstalledCatalogBible(bible);
  if (typeof window === "undefined" || typeof indexedDB === "undefined" || !navigator.onLine) return;
  if (isOnlineBibleCached(bible.id) || dlState.get(bible.id)?.state === "downloading") return;

  setDl(bible.id, { state: "downloading", progress: 5 });
  try {
    if (bible.source === "youversion" && bible.youversionId) {
      const starter = await fetchYouVersionChapter({
        data: { translationId: bible.id, youversionId: bible.youversionId, book: 43, chapter: 1 },
      });
      if (starter.length > 0) {
        await saveOfflineChapter(bible.id, 43, 1, starter);
      }
      markOnlineBibleCached(bible.id);
      setDl(bible.id, { state: "done", progress: 100 });
      return;
    }

    const res = await fetch(`${HELLOAO_BASE}/${bible.id}/complete.simple.json`);
    if (!res.ok) throw new Error(`HTTP ${res.status}`);
    const payload = (await res.json()) as CompletePayload;
    const books = payload.books ?? [];
    let stored = 0;
    for (let i = 0; i < books.length; i++) {
      const bk = books[i]!;
      const bookNum = bk.id ? HELLOAO_TO_BOOK_NUM[bk.id] : undefined;
      if (!bookNum || !Array.isArray(bk.chapters)) continue;
      const map = new Map<number, Verse[]>();
      for (const chWrap of bk.chapters) {
        const chNum = chWrap.chapter?.number;
        if (typeof chNum !== "number") continue;
        const verses = parseHelloAoChapter(chWrap.chapter?.content, bookNum, chNum);
        if (verses.length) map.set(chNum, verses);
      }
      if (map.size > 0) {
        await saveOfflineBookChapters(bible.id, bookNum, map);
        stored++;
        setDl(bible.id, { state: "downloading", progress: Math.min(98, Math.round(((i + 1) / Math.max(1, books.length)) * 100)) });
        await new Promise((r) => setTimeout(r, 0));
      }
    }
    if (stored > 0) {
      markOnlineBibleCached(bible.id);
      setDl(bible.id, { state: "done", progress: 100 });
    } else {
      setDl(bible.id, { state: "error" });
    }
  } catch {
    setDl(bible.id, { state: "error" });
  }
}

type HelloAoAvailable = {
  translations?: Array<{
    id?: string;
    name?: string;
    englishName?: string;
    shortName?: string;
    language?: string;
    languageName?: string;
    languageEnglishName?: string;
    licenseUrl?: string;
    numberOfBooks?: number;
  }>;
};

/** Loads the combined searchable catalog from YouVersion API and HelloAO (1,000+ Bibles). */
export async function fetchBibleCatalog(): Promise<CatalogBible[]> {
  const [yvResult, helloResult] = await Promise.allSettled([
    fetchYouVersionCatalog({ data: {} }),
    fetch(`${HELLOAO_BASE}/available_translations.json`).then((r) => (r.ok ? r.json() : null) as Promise<HelloAoAvailable | null>),
  ]);

  const items: CatalogBible[] = [];
  const seen = new Set<string>();

  if (yvResult.status === "fulfilled") {
    for (const row of yvResult.value) {
      const id = `yv_${row.youversionId}`;
      if (seen.has(id)) continue;
      seen.add(id);
      items.push({
        id,
        name: row.name,
        abbreviation: row.abbreviation,
        language: row.language,
        languageName: formatLangName(row.language),
        license: row.license,
        source: "youversion",
        sourceUrl: `https://www.bible.com/versions/${row.youversionId}`,
        booksCount: 66,
        youversionId: row.youversionId,
      });
    }
  }

  if (helloResult.status === "fulfilled" && helloResult.value?.translations) {
    for (const tr of helloResult.value.translations) {
      if (!tr.id || seen.has(tr.id)) continue;
      seen.add(tr.id);
      const lang = (tr.language || "en").toLowerCase();
      items.push({
        id: tr.id,
        name: tr.name || tr.englishName || tr.id,
        abbreviation: tr.shortName || tr.id.toUpperCase(),
        language: lang,
        languageName: formatLangName(lang, tr.languageEnglishName || tr.languageName),
        license: tr.licenseUrl ? `Licence ouverte — ${tr.licenseUrl}` : "Domaine public / Licence ouverte (HelloAO)",
        source: "helloao",
        sourceUrl: "https://bible.helloao.org",
        booksCount: tr.numberOfBooks ?? 66,
      });
    }
  }

  return items;
}