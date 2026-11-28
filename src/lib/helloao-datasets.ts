import { queryOptions } from "@tanstack/react-query";
import { BOOK_NUM_TO_HELLOAO, HELLOAO_TO_BOOK_NUM } from "@/lib/online-bibles";
import { kvGet, kvSet } from "@/lib/offline";

const DATASET_BASE = "https://bible.helloao.org/api/d";

/** Normalize a Strong ID like "H0430" or "G0026" to Bible Light's unpadded format ("H430", "G26"). */
export function normalizeStrongId(raw: string | null | undefined): string | null {
  if (!raw) return null;
  const m = raw.trim().toUpperCase().match(/^([HG])0*(\d+)$/);
  if (!m) return null;
  return `${m[1]}${m[2]}`;
}

/** Pad a Strong ID like "H430" or "G26" to STEPBible's 4-digit format ("H0430", "G0026"). */
export function padStrongId(raw: string | null | undefined): string | null {
  if (!raw) return null;
  const m = raw.trim().toUpperCase().match(/^([HG])0*(\d+)$/);
  if (!m) return null;
  return `${m[1]}${m[2]!.padStart(4, "0")}`;
}

/* ---------- 1. BSB Interlinear (Hebrew / Greek word-by-word) ---------- */

export type InterlinearWord = {
  pos: number;
  language: "hebrew" | "greek";
  text: string;
  transliteration: string | null;
  parsing: string | null;
  parsingFull: string | null;
  strongs: string | null;
  gloss: string | null;
};

export type InterlinearVerse = {
  verse: number;
  words: InterlinearWord[];
};

export function parseInterlinearChapter(raw: unknown): InterlinearVerse[] {
  const content = (raw as { chapter?: { content?: unknown[] } } | null)?.chapter?.content;
  if (!Array.isArray(content)) return [];
  const out: InterlinearVerse[] = [];
  for (const entry of content) {
    if (!entry || typeof entry !== "object") continue;
    const item = entry as { verse?: unknown; words?: unknown[] };
    if (typeof item.verse !== "number" || !Array.isArray(item.words)) continue;
    const words: InterlinearWord[] = [];
    for (const w of item.words) {
      if (!w || typeof w !== "object") continue;
      const wd = w as Record<string, unknown>;
      const text = typeof wd["text"] === "string" ? wd["text"] : "";
      if (!text) continue;
      const lang = wd["language"] === "greek" ? "greek" : "hebrew";
      words.push({
        pos: typeof wd["pos"] === "number" ? wd["pos"] : words.length + 1,
        language: lang,
        text,
        transliteration: typeof wd["transliteration"] === "string" ? wd["transliteration"] : null,
        parsing: typeof wd["parsing"] === "string" ? wd["parsing"] : null,
        parsingFull: typeof wd["parsingFull"] === "string" ? wd["parsingFull"] : null,
        strongs: typeof wd["strongs"] === "string" ? normalizeStrongId(wd["strongs"]) : null,
        gloss: typeof wd["gloss"] === "string" ? wd["gloss"] : null,
      });
    }
    if (words.length) out.push({ verse: item.verse, words });
  }
  return out;
}

export async function fetchInterlinearChapter(book: number, chapter: number): Promise<InterlinearVerse[]> {
  const cacheKey = `interlinear.${book}.${chapter}`;
  const cached = await kvGet<InterlinearVerse[]>(cacheKey);
  if (cached?.length) return cached;

  const code = BOOK_NUM_TO_HELLOAO[book];
  if (!code) return [];
  const res = await fetch(`${DATASET_BASE}/bsb-interlinear/${code}/${chapter}.json`);
  if (!res.ok) throw new Error(`Interlinear HTTP ${res.status}`);
  const data = await res.json();
  const parsed = parseInterlinearChapter(data);
  if (parsed.length) await kvSet(cacheKey, parsed).catch(() => {});
  return parsed;
}

export const interlinearChapterQuery = (book: number, chapter: number) =>
  queryOptions({
    queryKey: ["interlinear", book, chapter],
    staleTime: 1000 * 60 * 60,
    queryFn: () => fetchInterlinearChapter(book, chapter),
  });

/* ---------- 2. STEPBible Brief Lexicons (Tyndale House, Cambridge) ---------- */

export type StepLexiconSense = {
  id: string;
  language: string;
  lemma: string | null;
  transliteration: string | null;
  partOfSpeech: string | null;
  gloss: string | null;
  definition: string | null;
};

export type StepLexiconEntry = {
  id: string;
  language: string;
  senses: StepLexiconSense[];
};

export function parseStepLexiconEntry(raw: unknown): StepLexiconEntry | null {
  const entry = (raw as { entry?: Record<string, unknown> } | null)?.entry;
  if (!entry || typeof entry !== "object") return null;
  const id = typeof entry["id"] === "string" ? entry["id"] : "";
  const rawSenses = Array.isArray(entry["senses"]) ? entry["senses"] : [];
  const senses: StepLexiconSense[] = rawSenses
    .filter((s): s is Record<string, unknown> => !!s && typeof s === "object")
    .map((s) => ({
      id: typeof s["id"] === "string" ? s["id"] : id,
      language: typeof s["language"] === "string" ? s["language"] : String(entry["language"] ?? ""),
      lemma: typeof s["lemma"] === "string" ? s["lemma"] : null,
      transliteration: typeof s["transliteration"] === "string" ? s["transliteration"] : null,
      partOfSpeech: typeof s["partOfSpeech"] === "string" ? s["partOfSpeech"] : null,
      gloss: typeof s["gloss"] === "string" ? s["gloss"] : null,
      definition: typeof s["definition"] === "string" ? s["definition"] : null,
    }));
  if (!id || !senses.length) return null;
  return { id, language: String(entry["language"] ?? ""), senses };
}

export async function fetchStepLexicon(strongId: string): Promise<StepLexiconEntry | null> {
  const padded = padStrongId(strongId);
  if (!padded) return null;
  const cacheKey = `step-lexicon.${padded}`;
  const cached = await kvGet<StepLexiconEntry>(cacheKey);
  if (cached?.senses?.length) return cached;

  const res = await fetch(`${DATASET_BASE}/stepbible-lexicon/lexicon/${padded}.json`);
  if (!res.ok) return null;
  const data = await res.json();
  const parsed = parseStepLexiconEntry(data);
  if (parsed) await kvSet(cacheKey, parsed).catch(() => {});
  return parsed;
}

export const stepLexiconQuery = (strongId: string) =>
  queryOptions({
    queryKey: ["step-lexicon", strongId],
    staleTime: Infinity,
    retry: false,
    queryFn: () => fetchStepLexicon(strongId),
  });

/* ---------- 3. Verse of the Day — Thematic Categories (750 verses) ---------- */

export type ThematicCategory = {
  id: string;
  name: string;
  description: string;
  numberOfVerses: number;
  isHoliday: boolean;
};

export type ThematicVerseRef = {
  book: number;
  chapter: number;
  verse: number;
  endVerse?: number;
};

const FR_CATEGORIES: Record<string, { name: string; desc: string }> = {
  comfort: { name: "Réconfort", desc: "Consolation et soutien dans les moments difficiles." },
  courage: { name: "Courage", desc: "Assurance et fermeté face aux défis et aux peurs." },
  faith: { name: "Foi", desc: "Confiance en Dieu et persévérance spirituelle." },
  forgiveness: { name: "Pardon", desc: "Grâce de Dieu et réconciliation fraternelle." },
  gratitude: { name: "Gratitude", desc: "Reconnaissance et actions de grâces." },
  guidance: { name: "Direction", desc: "Sagesse pour les décisions et chemin tracé par Dieu." },
  hope: { name: "Espérance", desc: "Promesses d'avenir et lumière dans l'attente." },
  inspiration: { name: "Inspiration", desc: "Encouragement quotidien pour marcher avec Dieu." },
  joy: { name: "Joie", desc: "Allégresse profonde enracinée dans le Seigneur." },
  love: { name: "Amour", desc: "L'amour de Dieu et l'amour envers le prochain." },
  peace: { name: "Paix", desc: "Repos, sérénité et libération de l'inquiétude." },
  praise: { name: "Louange", desc: "Adoration et célébration de la grandeur de Dieu." },
  prayer: { name: "Prière", desc: "Communion avec Dieu et exaucement." },
  provision: { name: "Provision", desc: "Fidélité de Dieu pour pourvoir aux besoins." },
  salvation: { name: "Salut", desc: "Rédemption, grâce et vie nouvelle en Christ." },
  strength: { name: "Force", desc: "Renouvellement de la vigueur dans la faiblesse." },
  wisdom: { name: "Sagesse", desc: "Discernement, intelligence et crainte de l'Éternel." },
  "advent-sunday": { name: "Avent", desc: "Préparation du cœur à la venue du Christ." },
  christmas: { name: "Noël", desc: "La naissance de Jésus, Emmanuel." },
  "christmas-eve": { name: "Veille de Noël", desc: "L'annonce de la venue du Sauveur." },
  epiphany: { name: "Épiphanie", desc: "Manifestation de Christ aux nations." },
  "ash-wednesday": { name: "Repentance & Jeûne", desc: "Humilité, retour à Dieu et consécration." },
  "palm-sunday": { name: "Dimanche des Rameaux", desc: "L'entrée triomphale de Jésus à Jérusalem." },
  "maundy-thursday": { name: "La Cène", desc: "Le dernier repas et le commandement nouveau." },
  "good-friday": { name: "La Croix", desc: "Le sacrifice rédempteur de Jésus-Christ." },
  "resurrection-sunday": { name: "Résurrection (Pâques)", desc: "La victoire de Christ sur la mort." },
  "post-resurrection-sunday": { name: "Apparitions du Ressuscité", desc: "Les rencontres avec Jésus après la résurrection." },
  "ascension-day": { name: "Ascension", desc: "L'élévation de Christ et sa promesse de retour." },
  pentecost: { name: "Pentecôte", desc: "L'effusion du Saint-Esprit sur l'Église." },
  "all-saints-day": { name: "Témoins de la foi", desc: "La nuée des témoins fidèles à travers les âges." },
  "all-hallows-eve": { name: "Lumière dans les ténèbres", desc: "La victoire de la lumière sur les ténèbres." },
};

export function localizedCategory(cat: ThematicCategory, locale: string): { name: string; description: string } {
  if (locale === "en") return { name: cat.name, description: cat.description };
  const fr = FR_CATEGORIES[cat.id];
  return fr ? { name: fr.name, description: fr.desc } : { name: cat.name, description: cat.description };
}

export function parseThematicVerses(raw: unknown): ThematicVerseRef[] {
  const list = (raw as { category?: { verses?: unknown[] } } | null)?.category?.verses;
  if (!Array.isArray(list)) return [];
  const out: ThematicVerseRef[] = [];
  for (const item of list) {
    if (!item || typeof item !== "object") continue;
    const v = item as Record<string, unknown>;
    const bookCode = typeof v["book"] === "string" ? v["book"].toUpperCase() : "";
    const book = HELLOAO_TO_BOOK_NUM[bookCode];
    const chapter = typeof v["chapter"] === "number" ? v["chapter"] : 0;
    const verse = typeof v["verse"] === "number" ? v["verse"] : 0;
    if (!book || !chapter || !verse) continue;
    const ref: ThematicVerseRef = { book, chapter, verse };
    if (typeof v["endVerse"] === "number" && v["endVerse"] > verse) ref.endVerse = v["endVerse"];
    out.push(ref);
  }
  return out;
}

export async function fetchThematicCategories(): Promise<ThematicCategory[]> {
  const cacheKey = "votd.categories.v1";
  const cached = await kvGet<ThematicCategory[]>(cacheKey);
  if (cached?.length) return cached;

  const res = await fetch(`${DATASET_BASE}/verse-of-the-day/categories.json`);
  if (!res.ok) throw new Error(`Categories HTTP ${res.status}`);
  const data = (await res.json()) as { categories?: Array<Record<string, unknown>> };
  const cats: ThematicCategory[] = (data.categories ?? [])
    .filter((c) => typeof c["id"] === "string" && typeof c["name"] === "string")
    .map((c) => ({
      id: String(c["id"]),
      name: String(c["name"]),
      description: typeof c["description"] === "string" ? c["description"] : "",
      numberOfVerses: typeof c["numberOfVerses"] === "number" ? c["numberOfVerses"] : 0,
      isHoliday: Boolean(c["holiday"]),
    }));
  if (cats.length) await kvSet(cacheKey, cats).catch(() => {});
  return cats;
}

export async function fetchThematicCategoryVerses(categoryId: string): Promise<ThematicVerseRef[]> {
  const cacheKey = `votd.cat.v1.${categoryId}`;
  const cached = await kvGet<ThematicVerseRef[]>(cacheKey);
  if (cached?.length) return cached;

  const res = await fetch(`${DATASET_BASE}/verse-of-the-day/categories/${encodeURIComponent(categoryId)}.json`);
  if (!res.ok) throw new Error(`Category HTTP ${res.status}`);
  const data = await res.json();
  const refs = parseThematicVerses(data);
  if (refs.length) await kvSet(cacheKey, refs).catch(() => {});
  return refs;
}

export const thematicCategoriesQuery = queryOptions({
  queryKey: ["votd-categories"],
  staleTime: 1000 * 60 * 60 * 24,
  queryFn: fetchThematicCategories,
});

export const thematicVersesQuery = (categoryId: string) =>
  queryOptions({
    queryKey: ["votd-cat", categoryId],
    staleTime: 1000 * 60 * 60 * 24,
    enabled: Boolean(categoryId),
    queryFn: () => fetchThematicCategoryVerses(categoryId),
  });