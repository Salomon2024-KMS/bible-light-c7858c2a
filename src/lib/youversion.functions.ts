import { createServerFn } from "@tanstack/react-start";
import { z } from "zod";
import type { Verse } from "@/lib/bible";
import { BOOK_NUM_TO_HELLOAO } from "@/lib/online-bibles";
import { getYouVersionTranslation, parseYouVersionHtml } from "@/lib/youversion";

const YOUVERSION_API_BASE = "https://api.youversion.com/v1";

const chapterInputSchema = z.object({
  translationId: z.string().min(1),
  youversionId: z.number().int().positive().optional(),
  book: z.number().int().min(1).max(66),
  chapter: z.number().int().min(1).max(150),
});

export const fetchYouVersionChapter = createServerFn({ method: "GET" })
  .inputValidator((input) => chapterInputSchema.parse(input))
  .handler(async ({ data }): Promise<Verse[]> => {
    const meta = getYouVersionTranslation(data.translationId);
    const yvId = meta?.youversionId ?? data.youversionId;
    if (!yvId) return [];

    const bookCode = BOOK_NUM_TO_HELLOAO[data.book];
    if (!bookCode) return [];

    const token = process.env["YOUVERSION_DEVELOPER_TOKEN"];
    if (!token) {
      throw new Error("YOUVERSION_NOT_CONFIGURED");
    }

    const url = `${YOUVERSION_API_BASE}/bibles/${yvId}/passages/${bookCode}.${data.chapter}?format=html&include_headings=false&include_notes=false`;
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

export type YouVersionCatalogRow = {
  youversionId: number;
  abbreviation: string;
  name: string;
  language: string;
  license: string;
};

const catalogLangSchema = z.object({
  languages: z.array(z.string().min(2).max(10)).min(1).max(20).optional(),
});

const DEFAULT_YV_LANGS = ["fr", "ln", "sw", "yo", "ig", "ha", "ak", "sn", "am", "lg", "mg", "en", "es", "pt"];

/** Fetches available YouVersion Bibles across key languages using the server API key. */
export const fetchYouVersionCatalog = createServerFn({ method: "GET" })
  .inputValidator((input: unknown) => catalogLangSchema.parse(input ?? {}))
  .handler(async ({ data }): Promise<YouVersionCatalogRow[]> => {
    const token = process.env["YOUVERSION_DEVELOPER_TOKEN"];
    if (!token) return [];
    const langs = data.languages ?? DEFAULT_YV_LANGS;
    const params = langs.map((l) => `language_ranges[]=${encodeURIComponent(l)}`).join("&");
    const url = `${YOUVERSION_API_BASE}/bibles?${params}`;
    try {
      const res = await fetch(url, {
        method: "GET",
        redirect: "manual",
        headers: { "X-YVP-App-Key": token, Accept: "application/json" },
      });
      if (!res.ok) return [];
      const json = (await res.json()) as {
        data?: Array<{
          id?: number;
          abbreviation?: string;
          localized_abbreviation?: string;
          title?: string;
          localized_title?: string;
          language_tag?: string;
          copyright?: string;
        }>;
      };
      const rows: YouVersionCatalogRow[] = [];
      const seen = new Set<number>();
      for (const item of json.data ?? []) {
        if (typeof item.id !== "number" || seen.has(item.id)) continue;
        seen.add(item.id);
        const abbr = (item.localized_abbreviation || item.abbreviation || `YV${item.id}`).trim();
        const title = (item.localized_title || item.title || abbr).trim();
        const lang = (item.language_tag || "en").split("-")[0]!.toLowerCase();
        rows.push({
          youversionId: item.id,
          abbreviation: abbr,
          name: title.includes(abbr) ? title : `${title} (${abbr})`,
          language: lang,
          license: (item.copyright || "Copyright © YouVersion / Éditeur officiel. Tous droits réservés.").trim(),
        });
      }
      return rows;
    } catch {
      return [];
    }
  });