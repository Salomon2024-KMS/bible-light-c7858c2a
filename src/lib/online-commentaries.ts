import { BOOK_NUM_TO_HELLOAO } from "@/lib/online-bibles";
import { kvGet, kvSet } from "@/lib/offline";

const HELLOAO_COMMENTARY_BASE = "https://bible.helloao.org/api/c";
const CACHED_COMMENTARIES_KEY = "bible-light.online-commentaries-cached-v1";

export const OFFLINE_COMMENTARIES = [
  {
    id: "matthew-henry",
    name: "Matthew Henry",
    source: "Matthew Henry, Commentary on the Whole Bible (1706–1721) — domaine public",
    language: "en",
    booksCount: 65,
    online: false,
  },
  {
    id: "jamieson-fausset-brown",
    name: "Jamieson-Fausset-Brown",
    source: "Jamieson, Fausset & Brown, Commentary (1871) — domaine public",
    language: "en",
    booksCount: 66,
    online: false,
  },
  {
    id: "adam-clarke",
    name: "Adam Clarke",
    source: "Adam Clarke, Commentary (1810–1826) — domaine public",
    language: "en",
    booksCount: 66,
    online: false,
  },
] as const;

export const ONLINE_COMMENTARIES = [
  { id: "tsk", name: "Treasury of Scripture Knowledge (TSK)", source: "Treasury of Scripture Knowledge — domaine public", language: "en", booksCount: 66, online: true },
  { id: "john-gill", name: "John Gill Bible Commentary", source: "John Gill, Exposition of the Entire Bible — domaine public", language: "en", booksCount: 66, online: true },
  { id: "scofield", name: "Scofield Reference Notes (1917)", source: "C.I. Scofield, Reference Notes (1917) — domaine public", language: "en", booksCount: 66, online: true },
  { id: "tyndale", name: "Tyndale Open Study Notes", source: "Tyndale Open Study Notes — CC BY-SA", language: "en", booksCount: 65, online: true },
  { id: "dtn", name: "Darby Translation Notes", source: "John Nelson Darby, Translation Notes — domaine public", language: "en", booksCount: 66, online: true },
  { id: "keil-delitzsch", name: "Keil & Delitzsch (AT)", source: "Keil & Delitzsch, Old Testament Commentary — domaine public", language: "en", booksCount: 39, online: true },
  { id: "calvincommentaries", name: "Jean Calvin — Œuvres complètes", source: "John Calvin, Collected Commentaries — domaine public", language: "en", booksCount: 48, online: true },
  { id: "john-calvin", name: "John Calvin's Commentaries", source: "John Calvin, Commentaries — domaine public", language: "en", booksCount: 48, online: true },
  { id: "geneva", name: "Geneva Bible Notes (1599)", source: "Geneva Bible Translation Notes (1599) — domaine public", language: "en", booksCount: 63, online: true },
  { id: "luther", name: "Martin Luther — Passages choisis", source: "Martin Luther, Selected Passages — domaine public", language: "en", booksCount: 48, online: true },
  { id: "catena", name: "Catena Aurea (Thomas d'Aquin)", source: "Thomas Aquinas, Catena Aurea (Évangiles) — domaine public", language: "en", booksCount: 4, online: true },
  { id: "barnes", name: "Albert Barnes (NT)", source: "Albert Barnes, Notes on the New Testament — domaine public", language: "en", booksCount: 27, online: true },
  { id: "burkitt", name: "Burkitt's Expository Notes (NT)", source: "William Burkitt, Expository Notes — domaine public", language: "en", booksCount: 27, online: true },
  { id: "pnt", name: "The People's New Testament", source: "B.W. Johnson, The People's New Testament — domaine public", language: "en", booksCount: 26, online: true },
  { id: "tfg", name: "The Fourfold Gospel & Acts", source: "J.W. McGarvey, Fourfold Gospel & Acts — domaine public", language: "en", booksCount: 6, online: true },
  { id: "lightfoot", name: "John Lightfoot (Évangiles)", source: "John Lightfoot, Commentary on the Gospels — domaine public", language: "en", booksCount: 4, online: true },
  { id: "abbott", name: "Illustrated New Testament", source: "Abbott, Illustrated New Testament — domaine public", language: "en", booksCount: 27, online: true },
  { id: "family", name: "Family Bible Notes (NT)", source: "Justin Edwards, Family Bible Notes — domaine public", language: "en", booksCount: 26, online: true },
  { id: "quotingpassages", name: "Scripture Quoting Scripture", source: "Scripture Passages Quoting Scripture — domaine public", language: "en", booksCount: 60, online: true },
  { id: "spurious", name: "Tischendorf Critical Notes (NT)", source: "Tischendorf, Spurious Passages of the GNT — domaine public", language: "en", booksCount: 19, online: true },
  { id: "dutkant", name: "Kanttekeningen Statenvertaling (NL)", source: "Kanttekeningen Statenvertaling — domaine public", language: "nl", booksCount: 66, online: true },
  { id: "mak", name: "Matthias Ansorgs Kommentar (DE)", source: "Matthias Ansorgs Kommentar — licence libre", language: "de", booksCount: 44, online: true },
  { id: "rieger", name: "Carl Heinrich Riegers Kommentar (DE)", source: "Carl Heinrich Riegers Kommentar — domaine public", language: "de", booksCount: 28, online: true },
] as const;

export const ALL_COMMENTARIES = [...OFFLINE_COMMENTARIES, ...ONLINE_COMMENTARIES] as const;

export type CommentaryMeta = (typeof ALL_COMMENTARIES)[number];
export type CommentarySourceId = CommentaryMeta["id"];

export const ALL_COMMENTARY_IDS = ALL_COMMENTARIES.map((c) => c.id) as [
  CommentarySourceId,
  ...CommentarySourceId[],
];

export const COMMENTARY_SOURCES: Record<CommentarySourceId, string> = Object.fromEntries(
  ALL_COMMENTARIES.map((c) => [c.id, c.source]),
) as Record<CommentarySourceId, string>;

const BY_ID = new Map<string, CommentaryMeta>(ALL_COMMENTARIES.map((c) => [c.id, c]));

export const isValidCommentaryId = (id: string): id is CommentarySourceId => BY_ID.has(id);
export const getCommentaryMeta = (id: string): CommentaryMeta | undefined => BY_ID.get(id);
export const isOnlineCommentary = (id: string): boolean => BY_ID.get(id)?.online === true;

export type ParsedCommentary = {
  source: string;
  introduction: string | null;
  items: { verse: number; text: string }[];
  translated: boolean;
};

type HelloContent = string | { text?: string; lineBreak?: boolean } | HelloContent[];

function flattenHelloContent(c: HelloContent): string {
  if (typeof c === "string") return c;
  if (Array.isArray(c)) return c.map(flattenHelloContent).join(" ");
  return c.text ?? "";
}

export function parseHelloAoCommentary(
  id: CommentarySourceId,
  payload: { chapter?: { introduction?: string; content?: { type?: string; number?: number; content?: HelloContent[] }[] } },
): ParsedCommentary {
  const items = (payload.chapter?.content ?? [])
    .filter((x) => x.type === "verse")
    .map((x) => ({
      verse: x.number ?? 0,
      text: flattenHelloContent(x.content ?? []).replace(/\s+/g, " ").trim(),
    }))
    .filter((x) => x.text);
  return {
    source: COMMENTARY_SOURCES[id] ?? id,
    introduction: payload.chapter?.introduction ?? null,
    items,
    translated: false,
  };
}

const cacheListeners = new Set<(ids: string[]) => void>();

export function listCachedOnlineCommentaries(): string[] {
  if (typeof localStorage === "undefined") return [];
  try {
    const parsed = JSON.parse(localStorage.getItem(CACHED_COMMENTARIES_KEY) ?? "[]");
    return Array.isArray(parsed) ? parsed.filter((x): x is string => typeof x === "string") : [];
  } catch {
    return [];
  }
}

function markOnlineCommentaryCached(id: string): void {
  if (typeof localStorage === "undefined") return;
  const cur = listCachedOnlineCommentaries();
  if (cur.includes(id)) return;
  const next = [...cur, id];
  localStorage.setItem(CACHED_COMMENTARIES_KEY, JSON.stringify(next));
  cacheListeners.forEach((fn) => fn(next));
}

export function onOnlineCommentaryCacheChange(listener: (ids: string[]) => void): () => void {
  cacheListeners.add(listener);
  listener(listCachedOnlineCommentaries());
  return () => {
    cacheListeners.delete(listener);
  };
}

const cacheKey = (id: string, book: number, chapter: number) => `comm.${id}.${book}.${chapter}`;
export const translatedCommentaryCacheKey = (
  id: string,
  book: number,
  chapter: number,
  locale: string,
) => `comm.${id}.${book}.${chapter}.${locale}`;

export async function getCachedOnlineCommentary(
  id: CommentarySourceId,
  book: number,
  chapter: number,
): Promise<ParsedCommentary | null> {
  return kvGet<ParsedCommentary>(cacheKey(id, book, chapter));
}

export async function getCachedTranslatedCommentary(
  id: CommentarySourceId,
  book: number,
  chapter: number,
  locale: string,
): Promise<ParsedCommentary | null> {
  return kvGet<ParsedCommentary>(translatedCommentaryCacheKey(id, book, chapter, locale));
}

export async function saveCachedTranslatedCommentary(
  id: CommentarySourceId,
  book: number,
  chapter: number,
  locale: string,
  data: ParsedCommentary,
): Promise<void> {
  await kvSet(translatedCommentaryCacheKey(id, book, chapter, locale), data);
}

export async function fetchHelloAoCommentary(
  id: CommentarySourceId,
  book: number,
  chapter: number,
): Promise<ParsedCommentary | null> {
  const code = BOOK_NUM_TO_HELLOAO[book];
  if (!code) return null;
  const res = await fetch(`${HELLOAO_COMMENTARY_BASE}/${id}/${code}/${chapter}.json`);
  if (res.status === 404) return { source: COMMENTARY_SOURCES[id] ?? id, introduction: null, items: [], translated: false };
  if (!res.ok) throw new Error(`HTTP ${res.status}`);
  const json = (await res.json()) as {
    chapter?: { introduction?: string; content?: { type?: string; number?: number; content?: HelloContent[] }[] };
  };
  const parsed = parseHelloAoCommentary(id, json);
  if (parsed.items.length || parsed.introduction) {
    void kvSet(cacheKey(id, book, chapter), parsed)
      .then(() => markOnlineCommentaryCached(id))
      .catch(() => undefined);
  }
  return parsed;
}

export type CommentaryLangMode = "original" | "fr";
export const COMMENTARY_LANG_STORAGE_KEY = "bl.commentary.lang";

export function readCommentaryLangMode(storage?: Pick<Storage, "getItem"> | null): CommentaryLangMode {
  try {
    const raw = storage?.getItem(COMMENTARY_LANG_STORAGE_KEY);
    return raw === "fr" ? "fr" : "original";
  } catch {
    return "original";
  }
}

export function saveCommentaryLangMode(mode: CommentaryLangMode, storage?: Pick<Storage, "setItem"> | null) {
  try {
    storage?.setItem(COMMENTARY_LANG_STORAGE_KEY, mode);
  } catch {
    // ignore quota / private mode
  }
}

/** Splits oversized commentary entries at sentence/newline boundaries so every AI chunk stays small and fast. */
export function splitLongText(text: string, maxChars = 3500): string[] {
  if (text.length <= maxChars) return [text];
  const out: string[] = [];
  let rest = text.trim();
  while (rest.length > maxChars) {
    const slice = rest.slice(0, maxChars);
    const cut = Math.max(
      slice.lastIndexOf("\n"),
      slice.lastIndexOf(". "),
      slice.lastIndexOf("; "),
      slice.lastIndexOf("? "),
      slice.lastIndexOf("! "),
    );
    const splitAt = cut > maxChars * 0.4 ? cut + 1 : Math.max(slice.lastIndexOf(" "), maxChars);
    out.push(rest.slice(0, splitAt).trim());
    rest = rest.slice(splitAt).trim();
  }
  if (rest) out.push(rest);
  return out;
}

export type TranslationSegment = { ownerIdx: number; text: string };
export type TranslationBatchItem = { verse: number; text: string };

export function buildTranslationBatches(
  toTranslate: { verse: number; text: string }[],
  maxChars = 3500,
): { segments: TranslationSegment[]; batches: TranslationBatchItem[][] } {
  const segments: TranslationSegment[] = [];
  toTranslate.forEach((item, ownerIdx) => {
    for (const piece of splitLongText(item.text, maxChars)) {
      segments.push({ ownerIdx, text: piece });
    }
  });
  const batches: TranslationBatchItem[][] = [];
  let current: TranslationBatchItem[] = [];
  let size = 0;
  segments.forEach((seg, segIdx) => {
    if (current.length && size + seg.text.length > maxChars) {
      batches.push(current);
      current = [];
      size = 0;
    }
    current.push({ verse: segIdx, text: seg.text });
    size += seg.text.length;
  });
  if (current.length) batches.push(current);
  return { segments, batches };
}

export function reassembleTranslatedSegments(
  toTranslate: { verse: number; text: string }[],
  segments: TranslationSegment[],
  translatedSegments: string[],
): { verse: number; text: string }[] {
  const grouped = toTranslate.map(() => [] as string[]);
  segments.forEach((seg, segIdx) => {
    grouped[seg.ownerIdx]?.push(translatedSegments[segIdx] ?? seg.text);
  });
  return toTranslate.map((item, idx) => ({
    verse: item.verse,
    text: (grouped[idx] ?? [item.text]).join(" "),
  }));
}