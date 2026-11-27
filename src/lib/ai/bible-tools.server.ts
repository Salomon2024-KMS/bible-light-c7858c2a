import { tool } from "ai";
import { z } from "zod";
import type { SupabaseClient } from "@supabase/supabase-js";
import { DEFAULT_AI_SOURCES, type AiSources } from "@/lib/ai-sources";

const strip = (t: string) => t.replace(/\[[GH]\d+\]/g, "").replace(/<\/?em>/g, "");

const HELLOAO: Record<number, string> = {};
"GEN EXO LEV NUM DEU JOS JDG RUT 1SA 2SA 1KI 2KI 1CH 2CH EZR NEH EST JOB PSA PRO ECC SNG ISA JER LAM EZK DAN HOS JOL AMO OBA JON MIC NAM HAB ZEP HAG ZEC MAL MAT MRK LUK JHN ACT ROM 1CO 2CO GAL EPH PHP COL 1TH 2TH 1TI 2TI TIT PHM HEB JAS 1PE 2PE 1JN 2JN 3JN JUD REV"
  .split(" ")
  .forEach((c, i) => (HELLOAO[i + 1] = c));

export const COMMENTARIES = {
  "matthew-henry": "Matthew Henry, Commentary on the Whole Bible (1706–1721) — domaine public",
  "jamieson-fausset-brown": "Jamieson, Fausset & Brown, Commentary (1871) — domaine public",
  "adam-clarke": "Adam Clarke, Commentary (1810–1826) — domaine public",
} as const;
export type CommentaryId = keyof typeof COMMENTARIES;

type HelloContent = string | { text?: string; lineBreak?: boolean } | HelloContent[];
function flatten(c: HelloContent): string {
  if (typeof c === "string") return c;
  if (Array.isArray(c)) return c.map(flatten).join(" ");
  return c.text ?? "";
}

/** Fetches a public-domain commentary chapter from the free HelloAO Bible API. */
export async function fetchCommentary(id: CommentaryId, book: number, chapter: number) {
  const code = HELLOAO[book];
  if (!code) return null;
  try {
    const res = await fetch(`https://bible.helloao.org/api/c/${id}/${code}/${chapter}.json`, {
      signal: AbortSignal.timeout(8000),
    });
    if (!res.ok) return null;
    const j = (await res.json()) as {
      chapter?: { introduction?: string; content?: { type: string; number?: number; content?: HelloContent[] }[] };
    };
    const items = (j.chapter?.content ?? [])
      .filter((x) => x.type === "verse")
      .map((x) => ({ verse: x.number ?? 0, text: flatten(x.content ?? []).replace(/\s+/g, " ").trim() }))
      .filter((x) => x.text);
    return { source: COMMENTARIES[id], introduction: j.chapter?.introduction ?? null, items };
  } catch {
    return null;
  }
}

export function bibleTools(sb: SupabaseClient, src: AiSources = DEFAULT_AI_SOURCES) {
  const TRS = z.enum(src.translations as [string, ...string[]]).describe("Allowed translation id");
  const all = {
    get_passage: tool({
      description:
        "Return the exact biblical text of a passage from the database. Always use this before quoting any verse. book is 1-66 (protestant order).",
      inputSchema: z.object({
        translation: TRS,
        book: z.number(),
        chapter: z.number(),
        verse_start: z.number().nullable().optional(),
        verse_end: z.number().nullable().optional(),
      }),
      execute: async ({ translation, book, chapter, verse_start, verse_end }) => {
        let q = sb.from("verses").select("verse,text").eq("translation_id", translation).eq("book", book).eq("chapter", chapter);
        if (verse_start) q = q.gte("verse", verse_start);
        if (verse_end ?? verse_start) q = q.lte("verse", (verse_end ?? verse_start)!);
        const { data, error } = await q.order("verse").limit(180);
        if (error) return { error: error.message };
        const verses = (data ?? []).map((v) => ({ v: v.verse, text: strip(v.text) }));
        return {
          translation,
          book,
          chapter,
          verses,
          ...(verses.length === 0 ? { note: "Aucun verset trouvé pour cette référence dans cette traduction." } : {}),
        };
      },
    }),
    search_verses: tool({
      description:
        "Full-text search for verses containing a word or expression. Use several searches with synonyms for thematic questions (e.g. pardon, pardonner, remettre).",
      inputSchema: z.object({ translation: TRS, query: z.string() }),
      execute: async ({ translation, query }) => {
        const { data, error } = await sb.rpc("search_verses", { q: query, tr: translation, lim: 25 } as never);
        if (error) return { error: error.message };
        return { results: ((data as { book: number; chapter: number; verse: number; text: string }[]) ?? []).map((r) => ({ ref: [r.book, r.chapter, r.verse], text: strip(r.text) })) };
      },
    }),
    original_words: tool({
      description: "List the Strong-numbered original (Greek/Hebrew) words of a verse, with lemma, transliteration and short definition.",
      inputSchema: z.object({ book: z.number(), chapter: z.number(), verse: z.number() }),
      execute: async ({ book, chapter, verse }) => {
        const { data: links } = await sb.from("verse_strongs").select("strong_id,word").eq("book", book).eq("chapter", chapter).eq("verse", verse);
        const ids = [...new Set((links ?? []).map((l) => l.strong_id as string))];
        if (!ids.length) return { words: [] };
        const { data } = await sb.from("strongs").select("id,lemma,translit,pronunciation,definition,occurrences").in("id", ids);
        return {
          source: "Strong's Concordance (1890), OpenScriptures — domaine public",
          words: (data ?? []).map((s) => ({ ...s, kjv_word: (links ?? []).find((l) => l.strong_id === s.id)?.word })),
        };
      },
    }),
    lookup_strong: tool({
      description: "Get the Strong lexicon entry (e.g. G26, H2617).",
      inputSchema: z.object({ id: z.string() }),
      execute: async ({ id }) => {
        const { data } = await sb.from("strongs").select("*").eq("id", id.toUpperCase()).maybeSingle();
        return { source: "Strong's Concordance (1890) — domaine public", entry: data };
      },
    }),
    cross_references: tool({
      description: "Parallel passages / cross references for a verse (OpenBible.info, CC BY), ordered by relevance.",
      inputSchema: z.object({ book: z.number(), chapter: z.number(), verse: z.number() }),
      execute: async ({ book, chapter, verse }) => {
        const { data } = await sb.from("cross_refs").select("to_book,to_chapter,to_verse,to_verse_end,votes").eq("book", book).eq("chapter", chapter).eq("verse", verse).order("votes", { ascending: false }).limit(15);
        return { source: "OpenBible.info — CC BY", refs: data ?? [] };
      },
    }),
    passage_context: tool({
      description: "People, places and dated events linked to a chapter (Theographic Bible Metadata, CC BY-SA). Use for historical context.",
      inputSchema: z.object({ book: z.number(), chapter: z.number() }),
      execute: async ({ book, chapter }) => {
        const { data } = await sb.from("entity_verses").select("kind,slug").eq("book", book).eq("chapter", chapter).limit(400);
        const pick = (k: string) => [...new Set((data ?? []).filter((d) => d.kind === k).map((d) => d.slug as string))].slice(0, 25);
        const peopleSlugs = pick("person");
        const placeSlugs = pick("place");
        const eventIds = pick("event").map(Number).filter((n) => !Number.isNaN(n));
        const [p, l, e] = await Promise.all([
          peopleSlugs.length ? sb.from("people").select("slug,name,birth_year,death_year,description").in("slug", peopleSlugs) : Promise.resolve({ data: [] }),
          placeSlugs.length ? sb.from("places").select("slug,name,feature_type,comment").in("slug", placeSlugs) : Promise.resolve({ data: [] }),
          eventIds.length ? sb.from("events").select("id,title,start_year,duration").in("id", eventIds) : Promise.resolve({ data: [] }),
        ]);
        return {
          source: "Theographic Bible Metadata — CC BY-SA 4.0 (dates : chronologie traditionnelle d'Ussher, indicative)",
          people: (p.data ?? []).map((x) => ({ ...x, description: x.description?.slice(0, 400) })),
          places: l.data ?? [],
          events: e.data ?? [],
        };
      },
    }),
    find_person: tool({
      description: "Look up a biblical person in the encyclopedia by (English) name.",
      inputSchema: z.object({ name: z.string() }),
      execute: async ({ name }) => {
        const { data } = await sb.from("people").select("slug,name,gender,birth_year,death_year,father,mother,children,partners,description,verse_count").ilike("name", name).order("verse_count", { ascending: false }).limit(3);
        return { source: "Theographic / Easton's Bible Dictionary (1897) — domaine public", people: (data ?? []).map((x) => ({ ...x, description: x.description?.slice(0, 1200) })) };
      },
    }),
    commentary: tool({
      description: "Public-domain commentary on a chapter (English). Quote briefly and always name the author.",
      inputSchema: z.object({
        id: z.enum((src.commentaries.length ? src.commentaries : ["matthew-henry"]) as [string, ...string[]]),
        book: z.number(),
        chapter: z.number(),
        verse: z.number().nullable().optional(),
      }),
      execute: async ({ id, book, chapter, verse }) => {
        const c = await fetchCommentary(id as CommentaryId, book, chapter);
        if (!c) return { error: "not available" };
        const items = verse ? c.items.filter((i) => i.verse <= verse).slice(-2) : c.items.slice(0, 4);
        return { source: c.source, items: items.map((i) => ({ ...i, text: i.text.slice(0, 1500) })) };
      },
    }),
  };
  const { original_words, lookup_strong, cross_references, passage_context, find_person, commentary, ...base } = all;
  return {
    ...base,
    ...(src.strong ? { original_words, lookup_strong } : {}),
    ...(src.crossRefs ? { cross_references } : {}),
    ...(src.encyclopedia ? { passage_context, find_person } : {}),
    ...(src.commentaries.length ? { commentary } : {}),
  };
}
