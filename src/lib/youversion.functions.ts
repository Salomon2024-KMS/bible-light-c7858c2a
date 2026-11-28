import { createServerFn } from "@tanstack/react-start";
import { z } from "zod";
import type { Verse } from "@/lib/bible";
import { BOOK_NUM_TO_HELLOAO } from "@/lib/online-bibles";
import { getYouVersionTranslation, parseYouVersionHtml } from "@/lib/youversion";

const YOUVERSION_API_BASE = "https://api.youversion.com/v1";

const chapterInputSchema = z.object({
  translationId: z.string().min(1),
  book: z.number().int().min(1).max(66),
  chapter: z.number().int().min(1).max(150),
});

export const fetchYouVersionChapter = createServerFn({ method: "GET" })
  .inputValidator((input) => chapterInputSchema.parse(input))
  .handler(async ({ data }): Promise<Verse[]> => {
    const meta = getYouVersionTranslation(data.translationId);
    if (!meta) return [];

    const bookCode = BOOK_NUM_TO_HELLOAO[data.book];
    if (!bookCode) return [];

    const token = process.env["YOUVERSION_DEVELOPER_TOKEN"];
    if (!token) {
      throw new Error("YOUVERSION_NOT_CONFIGURED");
    }

    const url = `${YOUVERSION_API_BASE}/bibles/${meta.youversionId}/passages/${bookCode}.${data.chapter}?format=html&include_headings=false&include_notes=false`;
    const res = await fetch(url, {
      method: "GET",
      redirect: "manual",
      headers: {
        "X-YVP-App-Key": token,
        Accept: "application/json",
      },
    });

    if (res.status === 404) return [];
    if (res.status >= 300 && res.status < 400) {
      throw new Error("YOUVERSION_UPSTREAM_REDIRECT");
    }
    if (!res.ok) {
      throw new Error(`YOUVERSION_HTTP_${res.status}`);
    }

    const payload = (await res.json()) as { content?: unknown };
    const html = typeof payload.content === "string" ? payload.content : "";
    return parseYouVersionHtml(html, data.book, data.chapter);
  });