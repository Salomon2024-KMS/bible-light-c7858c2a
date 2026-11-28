import { createServerFn } from "@tanstack/react-start";
import { z } from "zod";
import { ALL_COMMENTARY_IDS, getCommentaryMeta } from "./online-commentaries";

const LOCALES = ["fr", "en", "es", "pt", "ln", "sw", "kg", "lu"] as const;
export type CommentaryLocale = (typeof LOCALES)[number];
export const COMMENTARY_TRANSLATION_MODEL = "google/gemini-3.8-flash";
const MAX_CHUNK_CHARS = 3200;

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
      signal: AbortSignal.timeout(15000),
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
    // AI translation (paid) is reserved to signed-in users; others get the original text.
    const { getOptionalUserId } = await import("./optional-auth.server");
    if (!(await getOptionalUserId())) return base;
    const apiKey = process.env["LOVABLE_API_KEY"];
    if (!apiKey) return base;

    try {
      const chunks: CommentaryItem[][] = [];
      let current: CommentaryItem[] = [];
      let size = 0;
      for (const item of targetItems) {
        if (current.length && size + item.text.length > MAX_CHUNK_CHARS) {
          chunks.push(current);
          current = [];
          size = 0;
        }
        current.push(item);
        size += item.text.length;
      }
      if (current.length) chunks.push(current);
      let translatedAny = false;
      const translatedChunks = await Promise.all(
        chunks.map(async (chunk) => {
          const tr = await translateChunk(apiKey, chunk, data.locale);
          if (tr) {
            translatedAny = true;
            return tr;
          }
          return chunk;
        }),
      );
      const translatedItems = translatedChunks.flat();
      return { ...commentary, items: translatedItems, translated: translatedAny };
    } catch (error) {
      console.error("commentary translation failed", error);
      return base;
    }
  });
