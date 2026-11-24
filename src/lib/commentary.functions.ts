import { createServerFn } from "@tanstack/react-start";
import { z } from "zod";

const LOCALES = ["fr", "en", "es", "pt", "ln", "sw", "kg", "lu"] as const;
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

async function translateChunk(apiKey: string, items: CommentaryItem[], locale: (typeof LOCALES)[number]) {
  const response = await fetch("https://ai.gateway.lovable.dev/v1/responses", {
    method: "POST",
    headers: {
      "Content-Type": "application/json",
      "Lovable-API-Key": apiKey,
      Authorization: `Bearer ${apiKey}`,
      "X-Lovable-AIG-SDK": "fetch",
    },
    body: JSON.stringify({
      model: "openai/gpt-6-astra",
      stream: false,
      store: false,
      reasoning: { effort: "low" },
      instructions: `Traduis fidèlement ces commentaires bibliques anciens de l'anglais vers le ${LANGUAGE_NAMES[locale]}. Ce sont des commentaires, jamais le texte biblique. N'ajoute, ne retire et n'interprète aucune information. Conserve chaque numéro de verset. Réponds uniquement avec un tableau JSON strict d'objets {"verse":nombre,"text":"traduction"}, dans le même ordre.`,
      input: [{ role: "user", content: JSON.stringify(items) }],
    }),
  });
  if (!response.ok) return null;
  const payload = await response.json() as { output_text?: string; output?: { content?: { text?: string }[] }[] };
  const raw = payload.output_text ?? payload.output?.flatMap((part) => part.content ?? []).map((part) => part.text ?? "").join("") ?? "";
  const match = raw.match(/\[[\s\S]*\]/);
  if (!match) return null;
  const translated = JSON.parse(match[0]) as CommentaryItem[];
  return translated.length === items.length ? translated : null;
}

export const getCommentary = createServerFn({ method: "GET" })
  .inputValidator((d) =>
    z.object({
      id: z.enum(["matthew-henry", "jamieson-fausset-brown", "adam-clarke"]),
      book: z.number(),
      chapter: z.number(),
      locale: z.enum(LOCALES).default("fr"),
    }).parse(d),
  )
  .handler(async ({ data }) => {
    const { fetchCommentary } = await import("./ai/bible-tools.server");
    const commentary = await fetchCommentary(data.id, data.book, data.chapter);
    if (!commentary || data.locale === "en") return commentary ? { ...commentary, translated: false } : null;
    // AI translation (paid) is reserved to signed-in users; others get the original text.
    const { getOptionalUserId } = await import("./optional-auth.server");
    if (!(await getOptionalUserId())) return { ...commentary, translated: false };
    const apiKey = process.env["LOVABLE_API_KEY"];
    if (!apiKey) return { ...commentary, translated: false };

    try {
      const chunks: CommentaryItem[][] = [];
      let current: CommentaryItem[] = [];
      let size = 0;
      for (const item of commentary.items) {
        if (current.length && size + item.text.length > 7000) {
          chunks.push(current);
          current = [];
          size = 0;
        }
        current.push(item);
        size += item.text.length;
      }
      if (current.length) chunks.push(current);
      const translatedChunks = await Promise.all(
        chunks.map(async (chunk) => (await translateChunk(apiKey, chunk, data.locale)) ?? chunk),
      );
      const translatedItems = translatedChunks.flat();
      return { ...commentary, items: translatedItems, translated: true };
    } catch (error) {
      console.error("commentary translation failed", error);
      return { ...commentary, translated: false };
    }
  });
