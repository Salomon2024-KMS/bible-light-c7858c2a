import { createServerFn } from "@tanstack/react-start";
import { z } from "zod";
import type { Verse } from "@/lib/bible";
import { getStrongApiTranslation, parseStrongApiChapter } from "@/lib/strong-bibles";

const API_BASE = "https://api.bible-strong.app/v1";

const inputSchema = z.object({
  translationId: z.string().min(1).max(20),
  book: z.number().int().min(1).max(66),
  chapter: z.number().int().min(1).max(150),
});

/** Relays one chapter of an allow-listed online version (the service sends no browser CORS headers). */
export const fetchStrongApiChapter = createServerFn({ method: "GET" })
  .inputValidator((input) => inputSchema.parse(input))
  .handler(async ({ data }): Promise<Verse[]> => {
    const meta = getStrongApiTranslation(data.translationId);
    if (!meta) return [];
    const res = await fetch(`${API_BASE}/bibles/${meta.remoteId}/books/${data.book}/chapters/${data.chapter}`, {
      headers: { Accept: "application/json" },
    });
    if (res.status === 404) return [];
    if (!res.ok) throw new Error(`STRONG_API_HTTP_${res.status}`);
    return parseStrongApiChapter(await res.json(), data.book, data.chapter);
  });
