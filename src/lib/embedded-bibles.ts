import type { Translation, Verse } from "@/lib/bible";
import { isStrongApiNtOnly } from "@/lib/strong-bibles";

/**
 * Offline Bible translations bundled directly inside `public/data/bibles/<id>.json`
 * (and mirrored into the Android shell). Instant read with zero network dependency.
 */
export const EMBEDDED_TRANSLATIONS: Translation[] = [
  {
    id: "bjc",
    name: "Bible de Yéhoshoua ha Mashiah (BJC)",
    language: "fr",
    license: "Bible de Yéhoshoua ha Mashiah / Bible de Jésus-Christ — ANJC, CC BY-NC-SA 4.0",
    source_url: "https://gitlab.com/anjc/web/bjc-website",
    has_strongs: false,
  },
  {
    id: "chu",
    name: "Bible Chouraqui (1987)",
    language: "fr",
    license: "La Bible, traduite et présentée par André Chouraqui — © Éditions Desclée de Brouwer (1987)",
    source_url: "https://bible-strong.app",
    has_strongs: false,
  },
  {
    id: "s21",
    name: "Segond 21 (2007)",
    language: "fr",
    license: "Bible Segond 21 — © Société Biblique de Genève (2007)",
    source_url: "https://bibleshow.net/download.php",
    has_strongs: false,
  },
  {
    id: "bds",
    name: "La Bible du Semeur (2015)",
    language: "fr",
    license: "La Bible du Semeur — © Biblica (2015)",
    source_url: "https://bibleshow.net/download.php",
    has_strongs: false,
  },
  {
    id: "bfc",
    name: "Bible en français courant (1997)",
    language: "fr",
    license: "La Bible en français courant — © Alliance Biblique Française (1997)",
    source_url: "https://bibleshow.net/download.php",
    has_strongs: false,
  },
  {
    id: "pdv",
    name: "Parole de Vie (2000)",
    language: "fr",
    license: "Bible Parole de Vie — © Société Biblique Française (2000)",
    source_url: "https://bibleshow.net/download.php",
    has_strongs: false,
  },
  {
    id: "bj",
    name: "Bible de Jérusalem (1956)",
    language: "fr",
    license: "La Bible de Jérusalem — © Les Éditions du Cerf (1956)",
    source_url: "https://bibleshow.net/download.php",
    has_strongs: false,
  },
  {
    id: "pvi",
    name: "Parole Vivante (NT)",
    language: "fr",
    license: "Parole Vivante — Nouveau Testament (transcription Alfred Kuen, © BLF Éditions)",
    source_url: "https://topbible.topchretien.com/matthieu.1/PVI/",
    has_strongs: false,
  },
];

const EMBEDDED_IDS = new Set(EMBEDDED_TRANSLATIONS.map((t) => t.id));
const NT_ONLY_IDS = new Set(["pvi", "sblgnt", "grc_byz"]);

export const FIRST_NT_BOOK = 40;

export function isEmbeddedTranslation(id: string): boolean {
  return EMBEDDED_IDS.has(id);
}

export function isNtOnlyTranslation(id: string): boolean {
  return NT_ONLY_IDS.has(id) || isStrongApiNtOnly(id);
}

export function filterBooksForTranslation<T extends { num: number; testament: string }>(
  books: T[],
  trId: string,
): T[] {
  if (!isNtOnlyTranslation(trId)) return books;
  return books.filter((b) => b.testament === "NT" || b.num >= FIRST_NT_BOOK);
}

export function normalizeBookForTranslation(
  trId: string,
  book: number,
  chapter: number,
): { book: number; chapter: number } {
  if (isNtOnlyTranslation(trId) && book < FIRST_NT_BOOK) {
    return { book: FIRST_NT_BOOK, chapter: 1 };
  }
  return { book, chapter };
}

type EmbeddedBiblePayload = {
  bible: Record<string, Record<string, string[]>>;
  headings?: Record<string, Record<string, Record<string, string>>>;
  /** Study notes per book and chapter, as [verse, text] pairs in reading order. */
  notes?: Record<string, Record<string, [number, string][]>>;
  /** Book introductions, keyed by book number. */
  intros?: Record<string, string>;
};

const memoryCache = new Map<string, Promise<EmbeddedBiblePayload>>();

export function loadEmbeddedBible(tr: string): Promise<EmbeddedBiblePayload> {
  const existing = memoryCache.get(tr);
  if (existing) return existing;
  const req = fetch(`/data/bibles/${tr}.json`).then((res) => {
    if (!res.ok) throw new Error(`Embedded Bible ${tr} HTTP ${res.status}`);
    return res.json() as Promise<EmbeddedBiblePayload>;
  });
  req.catch(() => {
    memoryCache.delete(tr);
  });
  memoryCache.set(tr, req);
  return req;
}

export async function loadEmbeddedChapter(tr: string, book: number, chapter: number): Promise<Verse[]> {
  const data = await loadEmbeddedBible(tr);
  const arr = data.bible[String(book)]?.[String(chapter)];
  if (!arr) return [];
  const out: Verse[] = [];
  for (let i = 0; i < arr.length; i++) {
    const text = arr[i];
    if (text) out.push({ book, chapter, verse: i + 1, text });
  }
  return out;
}

export async function loadEmbeddedHeadings(
  tr: string,
  book: number,
  chapter: number,
): Promise<Record<number, string>> {
  const data = await loadEmbeddedBible(tr);
  const raw = data.headings?.[String(book)]?.[String(chapter)];
  if (!raw) return {};
  const out: Record<number, string> = {};
  for (const [k, v] of Object.entries(raw)) {
    const num = Number(k);
    if (Number.isInteger(num) && v) out[num] = v;
  }
  return out;
}

export async function loadEmbeddedNotes(
  tr: string,
  book: number,
  chapter: number,
): Promise<Record<number, string[]>> {
  const data = await loadEmbeddedBible(tr);
  const out: Record<number, string[]> = {};
  for (const [verse, text] of data.notes?.[String(book)]?.[String(chapter)] ?? []) {
    if (!text) continue;
    (out[verse] ??= []).push(text);
  }
  return out;
}

export async function loadEmbeddedIntro(tr: string, book: number): Promise<string | null> {
  const data = await loadEmbeddedBible(tr);
  return data.intros?.[String(book)] ?? null;
}

const fold = (s: string) =>
  s
    .normalize("NFD")
    .replace(/[\u0300-\u036f]/g, "")
    .toLowerCase();

export async function searchEmbeddedBible(tr: string, query: string, limit = 100): Promise<Verse[]> {
  const term = fold(query.trim());
  if (term.length < 2) return [];
  const data = await loadEmbeddedBible(tr);
  const out: Verse[] = [];
  const bookKeys = Object.keys(data.bible).sort((a, b) => Number(a) - Number(b));
  for (const bk of bookKeys) {
    const chapters = data.bible[bk];
    if (!chapters) continue;
    const chKeys = Object.keys(chapters).sort((a, b) => Number(a) - Number(b));
    for (const ck of chKeys) {
      const arr = chapters[ck];
      if (!arr) continue;
      for (let i = 0; i < arr.length; i++) {
        const text = arr[i];
        if (text && fold(text).includes(term)) {
          out.push({ book: Number(bk), chapter: Number(ck), verse: i + 1, text });
          if (out.length >= limit) return out;
        }
      }
    }
  }
  return out;
}