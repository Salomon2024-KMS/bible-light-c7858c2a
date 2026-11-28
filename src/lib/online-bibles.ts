import type { Translation, Verse } from "@/lib/bible";
import {
  isOnlineBibleCached,
  markOnlineBibleCached,
  saveOfflineBookChapters,
  saveOfflineChapter,
} from "@/lib/offline";

const HELLOAO_BASE = "https://bible.helloao.org/api";

export type OnlineTranslation = Translation & {
  online: true;
  booksCount: number;
};

export const ONLINE_TRANSLATIONS: OnlineTranslation[] = [
  { id: "eng_web", name: "World English Bible (WEB)", language: "en", license: "Domaine public — World English Bible", source_url: "https://bible.helloao.org", has_strongs: false, online: true, booksCount: 66 },
  { id: "eng_asv", name: "American Standard Version 1901 (ASV)", language: "en", license: "Domaine public — American Standard Version (1901)", source_url: "https://bible.helloao.org", has_strongs: false, online: true, booksCount: 66 },
  { id: "eng_bbe", name: "Bible in Basic English (BBE)", language: "en", license: "Domaine public — Bible in Basic English", source_url: "https://bible.helloao.org", has_strongs: false, online: true, booksCount: 66 },
  { id: "eng_gnv", name: "Geneva Bible 1599", language: "en", license: "Domaine public — Geneva Bible (1599)", source_url: "https://bible.helloao.org", has_strongs: false, online: true, booksCount: 66 },
  { id: "eng_dra", name: "Douay-Rheims 1899", language: "en", license: "Domaine public — Douay-Rheims (1899)", source_url: "https://bible.helloao.org", has_strongs: false, online: true, booksCount: 66 },
  { id: "eng_ylt", name: "Young's Literal Translation (YLT)", language: "en", license: "Domaine public — Young's Literal Translation", source_url: "https://bible.helloao.org", has_strongs: false, online: true, booksCount: 66 },
  { id: "eng_fbv", name: "Free Bible Version (FBV)", language: "en", license: "CC BY 4.0 — Free Bible Version", source_url: "https://bible.helloao.org", has_strongs: false, online: true, booksCount: 66 },
  { id: "eng_leb", name: "Lexham English Bible (LEB)", language: "en", license: "Licence ouverte — Lexham English Bible", source_url: "https://bible.helloao.org", has_strongs: false, online: true, booksCount: 66 },
  { id: "eng_net", name: "NET Bible", language: "en", license: "Licence ouverte — New English Translation", source_url: "https://bible.helloao.org", has_strongs: false, online: true, booksCount: 66 },
  { id: "eng_wyc2017", name: "Wycliffe's Bible (2017)", language: "en", license: "Domaine public — Wycliffe's Bible (orthographe modernisée)", source_url: "https://bible.helloao.org", has_strongs: false, online: true, booksCount: 66 },
  { id: "lat_clv", name: "Biblia Vulgata Clementina 1598", language: "la", license: "Domaine public — Vulgata Clementina (1598)", source_url: "https://bible.helloao.org", has_strongs: false, online: true, booksCount: 66 },
  { id: "grc_gtr", name: "Grec Textus Receptus (NT)", language: "grc", license: "Domaine public — Textus Receptus", source_url: "https://bible.helloao.org", has_strongs: false, online: true, booksCount: 27 },
  { id: "eng_oke", name: "Targum Onkelos (Araméen / EN)", language: "arc", license: "Domaine public — Targum Onkelos (Etheridge)", source_url: "https://bible.helloao.org", has_strongs: false, online: true, booksCount: 5 },
  { id: "cop_bhc", name: "Copte Bohaïrique (NT)", language: "cop", license: "Domaine public — Nouveau Testament copte bohaïrique", source_url: "https://bible.helloao.org", has_strongs: false, online: true, booksCount: 27 },
  { id: "cop_shc", name: "Copte Sahidique (NT)", language: "cop", license: "CC BY 4.0 — Sahidica (Nouveau Testament copte sahidique)", source_url: "https://bible.helloao.org", has_strongs: false, online: true, booksCount: 27 },
];

const ONLINE_BY_ID = new Map(ONLINE_TRANSLATIONS.map((t) => [t.id, t]));

export const isOnlineTranslation = (id: string) => ONLINE_BY_ID.has(id);
export const getOnlineTranslation = (id: string) => ONLINE_BY_ID.get(id);

export const BOOK_NUM_TO_HELLOAO: readonly string[] = [
  "",
  "GEN", "EXO", "LEV", "NUM", "DEU", "JOS", "JDG", "RUT", "1SA", "2SA",
  "1KI", "2KI", "1CH", "2CH", "EZR", "NEH", "EST", "JOB", "PSA", "PRO",
  "ECC", "SNG", "ISA", "JER", "LAM", "EZK", "DAN", "HOS", "JOL", "AMO",
  "OBA", "JON", "MIC", "NAM", "HAB", "ZEP", "HAG", "ZEC", "MAL",
  "MAT", "MRK", "LUK", "JHN", "ACT", "ROM", "1CO", "2CO", "GAL", "EPH",
  "PHP", "COL", "1TH", "2TH", "1TI", "2TI", "TIT", "PHM", "HEB", "JAS",
  "1PE", "2PE", "1JN", "2JN", "3JN", "JUD", "REV",
];

export const HELLOAO_TO_BOOK_NUM: Record<string, number> = Object.fromEntries(
  BOOK_NUM_TO_HELLOAO.slice(1).map((code, idx) => [code, idx + 1]),
);

type HelloAoItem = {
  type?: string;
  number?: number;
  text?: string;
  content?: unknown[];
};

function extractText(item: HelloAoItem): string {
  if (typeof item.text === "string") return item.text.trim();
  if (!Array.isArray(item.content)) return "";
  return item.content
    .map((part) => {
      if (typeof part === "string") return part;
      if (part && typeof part === "object" && "text" in part && typeof (part as { text?: unknown }).text === "string") {
        return (part as { text: string }).text;
      }
      return "";
    })
    .join(" ")
    .replace(/\s+/g, " ")
    .trim();
}

export function parseHelloAoChapter(content: unknown, book: number, chapter: number): Verse[] {
  if (!Array.isArray(content)) return [];
  const verses: Verse[] = [];
  for (const raw of content) {
    if (!raw || typeof raw !== "object") continue;
    const item = raw as HelloAoItem;
    if (item.type !== "verse" || typeof item.number !== "number") continue;
    const text = extractText(item);
    if (text) verses.push({ book, chapter, verse: item.number, text });
  }
  return verses;
}

export async function fetchHelloAoChapter(tr: string, book: number, chapter: number): Promise<Verse[]> {
  const code = BOOK_NUM_TO_HELLOAO[book];
  if (!code) return [];
  const res = await fetch(`${HELLOAO_BASE}/${tr}/${code}/${chapter}.simple.json`);
  if (res.status === 404) return [];
  if (!res.ok) throw new Error(`HTTP ${res.status}`);
  const json = (await res.json()) as { chapter?: { content?: unknown } };
  const verses = parseHelloAoChapter(json.chapter?.content, book, chapter);
  if (verses.length) {
    void saveOfflineChapter(tr, book, chapter, verses).catch(() => undefined);
  }
  return verses;
}

const bgBusy = new Set<string>();

type CompletePayload = {
  books?: Array<{
    id?: string;
    chapters?: Array<{
      chapter?: { number?: number; content?: unknown };
    }>;
  }>;
};

/**
 * Silently downloads the entire HelloAO translation into IndexedDB in the background
 * so every book and chapter becomes readable offline.
 */
export async function downloadOnlineBibleInBackground(tr: string): Promise<void> {
  if (!isOnlineTranslation(tr)) return;
  if (typeof window === "undefined" || typeof indexedDB === "undefined" || !navigator.onLine) return;
  if (isOnlineBibleCached(tr) || bgBusy.has(tr)) return;

  bgBusy.add(tr);
  try {
    const res = await fetch(`${HELLOAO_BASE}/${tr}/complete.simple.json`);
    if (!res.ok) return;
    const payload = (await res.json()) as CompletePayload;
    const books = payload.books ?? [];
    let storedBooks = 0;

    for (const bk of books) {
      const bookNum = bk.id ? HELLOAO_TO_BOOK_NUM[bk.id] : undefined;
      if (!bookNum || !Array.isArray(bk.chapters)) continue;
      const chaptersMap = new Map<number, Verse[]>();
      for (const chWrap of bk.chapters) {
        const chNum = chWrap.chapter?.number;
        if (typeof chNum !== "number") continue;
        const verses = parseHelloAoChapter(chWrap.chapter?.content, bookNum, chNum);
        if (verses.length) chaptersMap.set(chNum, verses);
      }
      if (chaptersMap.size > 0) {
        await saveOfflineBookChapters(tr, bookNum, chaptersMap);
        storedBooks++;
        // Yield to keep scrolling and reading completely smooth on mobile devices.
        await new Promise((r) => setTimeout(r, 0));
      }
    }

    if (storedBooks > 0) {
      markOnlineBibleCached(tr);
    }
  } catch {
    // Silent failure: will retry automatically next time the version is opened online.
  } finally {
    bgBusy.delete(tr);
  }
}