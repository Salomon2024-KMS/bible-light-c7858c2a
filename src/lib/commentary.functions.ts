import { createServerFn } from "@tanstack/react-start";
import { z } from "zod";
import { ALL_COMMENTARY_IDS, getCommentaryMeta } from "./online-commentaries";

const LOCALES = ["fr", "en", "es", "pt", "ln", "sw", "kg", "lu"] as const;
export type CommentaryLocale = (typeof LOCALES)[number];
export const COMMENTARY_TRANSLATION_MODEL = "google/gemini-3.8-flash";
const MAX_CHUNK_CHARS = 4500;
const MAX_CONCURRENT_CHUNKS = 12;

/** Splits oversized commentary entries at sentence/newline boundaries so every AI chunk stays small and fast. */
export function splitLongText(text: string, maxChars = MAX_CHUNK_CHARS): string[] {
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

const LANGUAGE_NAMES: Record<(typeof LOCALES)[number], string> = {
  fr: "français",
  en: "anglais",
  es: "espagnol",
  pt: "portugais",
  ln: "lingala",
  sw: "kiswahili",
  kg: "kikongo",
  lu: "tshiluba",
};

type CommentaryItem = { verse: number; text: string };

export function parseTranslatedChunk(raw: string, expectedLength: number): CommentaryItem[] | null {
  const match = raw.match(/\[[\s\S]*\]/);
  if (!match) return null;
  try {
    const translated = JSON.parse(match[0]) as unknown;
    if (!Array.isArray(translated) || translated.length !== expectedLength) return null;
    const valid = translated.every(
      (item): item is CommentaryItem =>
        typeof item === "object" &&
        item !== null &&
        typeof (item as CommentaryItem).verse === "number" &&
        typeof (item as CommentaryItem).text === "string",
    );
    return valid ? translated : null;
  } catch {
    return null;
  }
}

async function translateChunk(apiKey: string, items: CommentaryItem[], locale: CommentaryLocale) {
  try {
    const response = await fetch("https://ai.gateway.lovable.dev/v1/chat/completions", {
      method: "POST",
      signal: AbortSignal.timeout(25000),
      headers: {
        "Content-Type": "application/json",
        "Lovable-API-Key": apiKey,
        Authorization: `Bearer ${apiKey}`,
        "X-Lovable-AIG-SDK": "fetch",
      },
      body: JSON.stringify({
        model: COMMENTARY_TRANSLATION_MODEL,
        stream: false,
        temperature: 0.1,
        messages: [
          {
            role: "system",
            content: `Traduis fidèlement ces commentaires bibliques anciens vers le ${LANGUAGE_NAMES[locale]}. Ce sont des commentaires, jamais le texte biblique. N'ajoute, ne retire et n'interprète aucune information. Conserve chaque numéro de verset. Réponds uniquement avec un tableau JSON strict d'objets {"verse":nombre,"text":"traduction"}, dans le même ordre, sans texte ni balise autour.`,
          },
          { role: "user", content: JSON.stringify(items) },
        ],
      }),
    });
    if (!response.ok) return null;
    const payload = (await response.json()) as {
      choices?: { message?: { content?: string | null } }[];
    };
    const raw = payload.choices?.[0]?.message?.content ?? "";
    return parseTranslatedChunk(raw, items.length);
  } catch {
    return null;
  }
}

export const getCommentary = createServerFn({ method: "GET" })
  .inputValidator((d) =>
    z.object({
      id: z.enum(ALL_COMMENTARY_IDS),
      book: z.number(),
      chapter: z.number(),
      locale: z.enum(LOCALES).default("fr"),
      verse: z.number().int().min(1).optional(),
      translate: z.boolean().default(true),
    }).parse(d),
  )
  .handler(async ({ data }) => {
    const { fetchCommentary } = await import("./ai/bible-tools.server");
    const commentary = await fetchCommentary(data.id, data.book, data.chapter);
    if (!commentary) return null;
    const targetItems =
      data.verse !== undefined
        ? commentary.items.filter((i) => i.verse <= data.verse!).slice(-1)
        : commentary.items;
    const base = { ...commentary, items: targetItems, translated: false };
    const sourceLang = getCommentaryMeta(data.id)?.language ?? "en";
    if (!data.translate || data.locale === sourceLang || !targetItems.length) return base;
    const apiKey = process.env["LOVABLE_API_KEY"];
    if (!apiKey) return base;

    try {
      const toTranslate: CommentaryItem[] =
        data.verse === undefined && commentary.introduction
          ? [{ verse: 0, text: commentary.introduction }, ...targetItems]
          : targetItems;
      // Expand oversized entries into indexed segments so no single request exceeds MAX_CHUNK_CHARS.
      const segments: { ownerIdx: number; text: string }[] = [];
      toTranslate.forEach((item, ownerIdx) => {
        for (const piece of splitLongText(item.text, MAX_CHUNK_CHARS)) {
          segments.push({ ownerIdx, text: piece });
        }
      });
      const chunks: CommentaryItem[][] = [];
      let current: CommentaryItem[] = [];
      let size = 0;
      segments.forEach((seg, segIdx) => {
        if (current.length && size + seg.text.length > MAX_CHUNK_CHARS) {
          chunks.push(current);
          current = [];
          size = 0;
        }
        current.push({ verse: segIdx, text: seg.text });
        size += seg.text.length;
      });
      if (current.length) chunks.push(current);
      let translatedAny = false;
      const translatedSegments = segments.map((s) => s.text);
      for (let i = 0; i < chunks.length; i += MAX_CONCURRENT_CHUNKS) {
        const batch = chunks.slice(i, i + MAX_CONCURRENT_CHUNKS);
        const results = await Promise.all(
          batch.map(async (chunk) => {
            const tr = await translateChunk(apiKey, chunk, data.locale);
            if (tr) {
              translatedAny = true;
              return tr;
            }
            return chunk;
          }),
        );
        for (const res of results) {
          for (const seg of res) {
            if (seg.verse >= 0 && seg.verse < translatedSegments.length) {
              translatedSegments[seg.verse] = seg.text;
            }
          }
        }
      }
      const groupedParts = toTranslate.map(() => [] as string[]);
      segments.forEach((seg, segIdx) => {
        groupedParts[seg.ownerIdx]?.push(translatedSegments[segIdx] ?? seg.text);
      });
      const reassembled: CommentaryItem[] = toTranslate.map((item, idx) => ({
        verse: item.verse,
        text: (groupedParts[idx] ?? [item.text]).join(" "),
      }));
      const introItem = data.verse === undefined && commentary.introduction ? reassembled.find((x) => x.verse === 0) : null;
      const translatedItems = introItem ? reassembled.filter((x) => x.verse !== 0) : reassembled;
      return {
        ...commentary,
        introduction: introItem ? introItem.text : commentary.introduction,
        items: translatedItems,
        translated: translatedAny,
      };
    } catch (error) {
      console.error("commentary translation failed", error);
      return base;
    }
  });
