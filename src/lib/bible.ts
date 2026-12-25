import { queryOptions } from "@tanstack/react-query";
import { supabase } from "@/integrations/supabase/client";
import { cacheJson, getOfflineChapter, offlineFind } from "@/lib/offline";
import {
  ONLINE_TRANSLATIONS,
  downloadOnlineBibleInBackground,
  fetchHelloAoChapter,
  isOnlineTranslation,
} from "@/lib/online-bibles";
import { bookLabel } from "@/lib/book-names-ln";
import { saveOfflineChapter } from "@/lib/offline";
import {
  YOUVERSION_TRANSLATIONS,
  isYouVersionTranslation,
} from "@/lib/youversion";
import { fetchYouVersionChapter } from "@/lib/youversion.functions";
import { STRONG_API_TRANSLATIONS, isStrongApiTranslation } from "@/lib/strong-bibles";
import { fetchStrongApiChapter } from "@/lib/strong-bibles.functions";
import {
  getInstalledCatalogBible,
  listInstalledCatalogBibles,
} from "@/lib/bible-catalog";
import {
  EMBEDDED_TRANSLATIONS,
  isEmbeddedTranslation,
  loadEmbeddedChapter,
  loadEmbeddedHeadings,
  loadEmbeddedIntro,
  loadEmbeddedNotes,
} from "@/lib/embedded-bibles";

/**
 * Bible data access. All texts live in Lovable Cloud tables and come ONLY from
 * public-domain or openly licensed sources listed in `translations` (with licence + source).
 * To add a version: insert a `translations` row (with its licence) and its `verses` rows.
 */
export type Translation = {
  id: string;
  name: string;
  language: string;
  license: string;
  source_url: string | null;
  has_strongs: boolean;
  online?: boolean;
};
export type Book = { num: number; osis: string; name_fr: string; name_en: string; testament: string; chapters: number };
export type Verse = { book: number; chapter: number; verse: number; text: string };
export type Strong = { id: string; lang: string; lemma: string | null; translit: string | null; pronunciation: string | null; derivation: string | null; definition: string | null; kjv_def: string | null; occurrences: number };

export const DEFAULT_TR = "ls1910";

// Néo-Crampon keeps its Cloud text and search, but the owner lists it with the online Bibles.
const LISTED_ONLINE_IDS = new Set(["crampon"]);
/** Whether the version picker shows this translation under "Bibles en ligne". */
export const isListedOnline = (t: Pick<Translation, "id" | "online">): boolean => !!t.online || LISTED_ONLINE_IDS.has(t.id);

function mergeTranslations(base: Translation[]): Translation[] {
  const installed = listInstalledCatalogBibles();
  const combined = [...base, ...EMBEDDED_TRANSLATIONS, ...YOUVERSION_TRANSLATIONS, ...installed, ...STRONG_API_TRANSLATIONS, ...ONLINE_TRANSLATIONS];
  const seen = new Set<string>();
  return combined.filter((t) => {
    if (seen.has(t.id)) return false;
    seen.add(t.id);
    return true;
  });
}

export const translationsQuery = queryOptions({
  // v3: renommage kikongo/tshiluba (« indisponible » au lieu de « traduction IA »)
  queryKey: ["translations-v5"],
  staleTime: 1000 * 60 * 60,
  networkMode: "always",
  queryFn: async () => {
    const { data, error } = await supabase.from("translations").select("*").eq("published", true).order("sort");
    if (error) {
      const c = cacheJson<Translation[]>("translations-v3");
      if (c) return mergeTranslations(c);
      throw error;
    }
    const offline = cacheJson("translations-v3", data as Translation[])!;
    return mergeTranslations(offline);
  },
});

async function loadYouVersionChapter(tr: string, book: number, chapter: number, youversionId?: number): Promise<Verse[]> {
  const cached = typeof indexedDB !== "undefined" ? await getOfflineChapter(tr, book, chapter) : null;
  if (cached && cached.length > 0) return cached;
  if (typeof navigator !== "undefined" && !navigator.onLine) {
    throw new Error("ONLINE_REQUIRED");
  }
  const verses = await fetchYouVersionChapter({
    data: { translationId: tr, ...(youversionId ? { youversionId } : {}), book, chapter },
  });
  if (verses.length > 0) {
    void saveOfflineChapter(tr, book, chapter, verses).catch(() => undefined);
  }
  return verses;
}

/** Online-only versions: read the device copy of an opened chapter first, else ask the relay. */
async function loadStrongApiChapter(tr: string, book: number, chapter: number): Promise<Verse[]> {
  const cached = typeof indexedDB !== "undefined" ? await getOfflineChapter(tr, book, chapter) : null;
  if (cached && cached.length > 0) return cached;
  if (typeof navigator !== "undefined" && !navigator.onLine) {
    throw new Error("ONLINE_REQUIRED");
  }
  const verses = await fetchStrongApiChapter({ data: { translationId: tr, book, chapter } });
  if (verses.length > 0) {
    void saveOfflineChapter(tr, book, chapter, verses).catch(() => undefined);
  }
  return verses;
}

export const booksQuery = queryOptions({
  queryKey: ["books"],
  staleTime: Infinity,
  networkMode: "always",
  queryFn: async () => {
    const { data, error } = await supabase.from("books").select("*").order("num");
    if (error) {
      const c = cacheJson<Book[]>("books");
      if (c) return c;
      throw error;
    }
    return cacheJson("books", data as Book[])!;
  },
});

export const chapterQuery = (tr: string, book: number, chapter: number) =>
  queryOptions({
    queryKey: ["chapter", tr, book, chapter],
    staleTime: Infinity,
    networkMode: "always",
    queryFn: async () => {
      if (isEmbeddedTranslation(tr)) {
        return loadEmbeddedChapter(tr, book, chapter);
      }
      const installed = getInstalledCatalogBible(tr);
      if (installed?.source === "youversion" && installed.youversionId) {
        return loadYouVersionChapter(tr, book, chapter, installed.youversionId);
      }
      if (isYouVersionTranslation(tr)) {
        return loadYouVersionChapter(tr, book, chapter);
      }
      if (isStrongApiTranslation(tr)) {
        return loadStrongApiChapter(tr, book, chapter);
      }
      if (isOnlineTranslation(tr) || installed?.source === "helloao") {
        const cached = typeof indexedDB !== "undefined" ? await getOfflineChapter(tr, book, chapter) : null;
        if (cached) {
          if (isOnlineTranslation(tr)) void downloadOnlineBibleInBackground(tr);
          return cached;
        }
        if (typeof navigator !== "undefined" && !navigator.onLine) {
          throw new Error("ONLINE_REQUIRED");
        }
        const verses = await fetchHelloAoChapter(tr, book, chapter);
        if (isOnlineTranslation(tr)) void downloadOnlineBibleInBackground(tr);
        return verses;
      }
      if (typeof navigator !== "undefined" && !navigator.onLine) {
        const off = await getOfflineChapter(tr, book, chapter);
        if (off) return off;
      }
      const { data, error } = await supabase
        .from("verses")
        .select("book,chapter,verse,text")
        .eq("translation_id", tr)
        .eq("book", book)
        .eq("chapter", chapter)
        .order("verse");
      if (error) {
        const off = typeof indexedDB !== "undefined" ? await getOfflineChapter(tr, book, chapter) : null;
        if (off) return off;
        throw error;
      }
      return data as Verse[];
    },
  });

export const verseQuery = (tr: string, book: number, chapter: number, verse: number) =>
  queryOptions({
    queryKey: ["verse", tr, book, chapter, verse],
    staleTime: Infinity,
    networkMode: "always",
    queryFn: async () => {
      if (isEmbeddedTranslation(tr)) {
        const list = await loadEmbeddedChapter(tr, book, chapter);
        return list.find((v) => v.verse === verse) ?? null;
      }
      const installed = getInstalledCatalogBible(tr);
      if (installed?.source === "youversion" && installed.youversionId) {
        const list = await loadYouVersionChapter(tr, book, chapter, installed.youversionId);
        return list.find((v) => v.verse === verse) ?? null;
      }
      if (isYouVersionTranslation(tr)) {
        const list = await loadYouVersionChapter(tr, book, chapter);
        return list.find((v) => v.verse === verse) ?? null;
      }
      if (isStrongApiTranslation(tr)) {
        const list = await loadStrongApiChapter(tr, book, chapter);
        return list.find((v) => v.verse === verse) ?? null;
      }
      if (isOnlineTranslation(tr) || installed?.source === "helloao") {
        const cached = typeof indexedDB !== "undefined" ? await getOfflineChapter(tr, book, chapter) : null;
        const list = cached ?? (await fetchHelloAoChapter(tr, book, chapter));
        if (isOnlineTranslation(tr)) void downloadOnlineBibleInBackground(tr);
        return list.find((v) => v.verse === verse) ?? null;
      }
      const { data, error } = await supabase
        .from("verses")
        .select("book,chapter,verse,text")
        .match({ translation_id: tr, book, chapter, verse })
        .maybeSingle();
      if (error) throw error;
      return data as Verse | null;
    },
  });

export const chapterHeadingsQuery = (tr: string, book: number, chapter: number) =>
  queryOptions({
    queryKey: ["chapter-headings", tr, book, chapter],
    staleTime: Infinity,
    networkMode: "always",
    queryFn: async () => {
      if (!isEmbeddedTranslation(tr)) return {} as Record<number, string>;
      return loadEmbeddedHeadings(tr, book, chapter);
    },
  });

/** Study notes and book introduction shipped inside an embedded Bible file (offline). */
export const chapterNotesQuery = (tr: string, book: number, chapter: number) =>
  queryOptions({
    queryKey: ["chapter-notes", tr, book, chapter],
    staleTime: Infinity,
    networkMode: "always",
    queryFn: async () => {
      if (!isEmbeddedTranslation(tr)) return { notes: {} as Record<number, string[]>, intro: null as string | null };
      const [notes, intro] = await Promise.all([
        loadEmbeddedNotes(tr, book, chapter),
        chapter === 1 ? loadEmbeddedIntro(tr, book) : Promise.resolve(null),
      ]);
      return { notes, intro };
    },
  });

export const crossRefsQuery = (book: number, chapter: number, verse: number) =>
  queryOptions({
    queryKey: ["xref", book, chapter, verse],
    staleTime: Infinity,
    queryFn: async () => {
      const { data, error } = await supabase
        .from("cross_refs")
        .select("to_book,to_chapter,to_verse,to_verse_end,votes")
        .match({ book, chapter, verse })
        .order("votes", { ascending: false })
        .limit(15);
      if (error) throw error;
      return data;
    },
  });

export const strongQuery = (id: string) =>
  queryOptions({
    queryKey: ["strong", id],
    staleTime: Infinity,
    queryFn: async () => {
      const off = () => offlineFind<Strong>("strongs", "id", id);
      if (typeof navigator !== "undefined" && !navigator.onLine) { const o = await off(); if (o) return o; }
      const { data, error } = await supabase.from("strongs").select("*").eq("id", id).maybeSingle();
      if (error || !data) { const o = await off(); if (o) return o; if (error) throw error; }
      return data as Strong | null;
    },
  });

export const strongOccurrencesQuery = (id: string, limit: number) =>
  queryOptions({
    queryKey: ["strong-occ", id, limit],
    staleTime: Infinity,
    queryFn: async () => {
      const { data, error } = await supabase
        .from("verse_strongs")
        .select("book,chapter,verse")
        .eq("strong_id", id)
        .order("book")
        .order("chapter")
        .order("verse")
        .limit(limit);
      if (error) throw error;
      const seen = new Set<string>();
      return data.filter((r) => {
        const k = `${r.book}.${r.chapter}.${r.verse}`;
        if (seen.has(k)) return false;
        seen.add(k);
        return true;
      });
    },
  });

/** Fetch a set of verses of one translation (for concordance lists). */
export async function fetchVerses(tr: string, refs: { book: number; chapter: number; verse: number }[]) {
  if (!refs.length) return new Map<string, string>();
  if (isEmbeddedTranslation(tr)) {
    const byChapter = new Map<string, { book: number; chapter: number }>();
    for (const r of refs) byChapter.set(`${r.book}.${r.chapter}`, { book: r.book, chapter: r.chapter });
    const map = new Map<string, string>();
    await Promise.all(
      Array.from(byChapter.values()).map(async ({ book, chapter }) => {
        const list = await loadEmbeddedChapter(tr, book, chapter);
        for (const v of list) map.set(`${v.book}.${v.chapter}.${v.verse}`, v.text);
      }),
    );
    const out = new Map<string, string>();
    for (const r of refs) {
      const k = `${r.book}.${r.chapter}.${r.verse}`;
      const val = map.get(k);
      if (val !== undefined) out.set(k, val);
    }
    return out;
  }
  const or = refs.map((r) => `and(book.eq.${r.book},chapter.eq.${r.chapter},verse.eq.${r.verse})`).join(",");
  const { data, error } = await supabase.from("verses").select("book,chapter,verse,text").eq("translation_id", tr).or(or);
  if (error) throw error;
  return new Map(data.map((v) => [`${v.book}.${v.chapter}.${v.verse}`, v.text]));
}

/* ---------- KJV Strong tokens ---------- */
export type Token = { text: string; strongs: string[] };
/** Split a Strong-tagged KJV verse ("In[G1722] the beginning[G746]") into tokens. */
export function tokenize(raw: string): Token[] {
  const clean = raw.replace(/<\/?em>/g, "");
  const out: Token[] = [];
  const re = /([^\s[\]]+)?((?:\[[GH]\d+\])+)|([^[\]]+)/g;
  let m: RegExpExecArray | null;
  while ((m = re.exec(clean))) {
    if (m[2]) {
      const word = m[1] ?? "";
      const ids = m[2].match(/[GH]\d+/g) ?? [];
      if (word) out.push({ text: word, strongs: ids });
      else if (out.length) out[out.length - 1]!.strongs.push(...ids);
    } else if (m[3]) out.push({ text: m[3], strongs: [] });
  }
  return out;
}
export const stripTags = (raw: string) => raw.replace(/\[[GH]\d+\]/g, "").replace(/<\/?em>/g, "");

/* ---------- References ---------- */
const strip = (s: string) => s.normalize("NFD").replace(/[\u0300-\u036f]/g, "").toLowerCase().replace(/[\s.]/g, "");

export function parseReference(q: string, books: Book[]) {
  const m = q.trim().match(/^([1-3]?\s*[^\d:,.]+?)\s*(\d+)(?:\s*[:.,\s]\s*(\d+))?\s*$/);
  if (!m) return null;
  const key = strip(m[1] ?? "");
  if (!key) return null;
  const book =
    books.find((b) => strip(b.name_fr) === key || strip(b.name_en) === key || strip(b.osis) === key) ??
    books.find((b) => strip(b.name_fr).startsWith(key) || strip(b.name_en).startsWith(key) || strip(b.osis).startsWith(key));
  if (!book) return null;
  const chapter = Number(m[2]);
  if (chapter < 1 || chapter > book.chapters) return null;
  return { book: book.num, chapter, verse: m[3] ? Number(m[3]) : undefined };
}

export const refLabel = (books: Book[] | undefined, b: number, c: number, v?: number, locale = "fr") => {
  const bk = books?.find((x) => x.num === b);
  const name = bk ? bookLabel(bk, locale) : String(b);
  return v ? `${name} ${c}:${v}` : `${name} ${c}`;
};

export const HIGHLIGHT_COLORS = ["gold", "sky", "sage", "rose", "lilac"] as const;
export type HighlightColor = (typeof HIGHLIGHT_COLORS)[number];

export const LAST_READ_KEY = "bible-light.last-read";
export type Position = { t: string; b: number; c: number; v?: number | undefined };
