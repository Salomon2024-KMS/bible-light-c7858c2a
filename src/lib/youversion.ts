import type { Translation, Verse } from "@/lib/bible";

export type YouVersionTranslation = Translation & {
  youversionId: number;
  abbreviation: string;
  online: false;
};

/**
 * Official Biblica translations delivered via the YouVersion Platform API.
 * Listed in the offline section so users find them alongside primary French,
 * Lingala and Swahili Bibles; each opened chapter is cached in IndexedDB for
 * offline reading while displaying the required Biblica copyright attribution.
 */
export const YOUVERSION_TRANSLATIONS: YouVersionTranslation[] = [
  {
    id: "yv_bds",
    youversionId: 21,
    abbreviation: "BDS",
    name: "La Bible du Semeur 2015 (BDS)",
    language: "fr",
    license:
      "La Bible du Semeur® — Texte copyright © 1992, 1999, 2015 Biblica, Inc.® Utilisé avec la permission de Biblica, Inc.® Tous droits réservés.",
    source_url: "https://www.bible.com/versions/21",
    has_strongs: false,
    online: false,
  },
  {
    id: "yv_lcv",
    youversionId: 1964,
    abbreviation: "LCV",
    name: "Lingala Contemporary Version 2020 — Mokanda na Bomoi (LCV)",
    language: "ln",
    license:
      "Mokanda na Bomoi™ — Lingala Contemporary Bible™ Copyright © 2002, 2020 by Biblica, Inc. Used with permission. All rights reserved worldwide.",
    source_url: "https://www.bible.com/versions/1964",
    has_strongs: false,
    online: false,
  },
  {
    id: "yv_nen",
    youversionId: 1627,
    abbreviation: "NEN",
    name: "Kiswahili Contemporary Version — Neno (NEN)",
    language: "sw",
    license:
      "Holy Bible, Kiswahili Contemporary Version™ (Neno: Biblia Takatifu™) Copyright © 1984, 1989, 2009, 2015, 2025 by Biblica, Inc. Used with permission. All rights reserved worldwide.",
    source_url: "https://www.bible.com/versions/1627",
    has_strongs: false,
    online: false,
  },
];

const YV_BY_ID = new Map(YOUVERSION_TRANSLATIONS.map((t) => [t.id, t]));

export const isYouVersionTranslation = (id: string): boolean => YV_BY_ID.has(id);
export const getYouVersionTranslation = (id: string): YouVersionTranslation | undefined => YV_BY_ID.get(id);

function decodeHtmlEntities(input: string): string {
  return input
    .replace(/&nbsp;/gi, " ")
    .replace(/&amp;/gi, "&")
    .replace(/&lt;/gi, "<")
    .replace(/&gt;/gi, ">")
    .replace(/&quot;/gi, '"')
    .replace(/&#0*39;|&apos;/gi, "'")
    .replace(/&#x([0-9a-f]+);/gi, (_, hex: string) => {
      const cp = Number.parseInt(hex, 16);
      return Number.isFinite(cp) ? String.fromCodePoint(cp) : "";
    })
    .replace(/&#(\d+);/g, (_, dec: string) => {
      const cp = Number.parseInt(dec, 10);
      return Number.isFinite(cp) ? String.fromCodePoint(cp) : "";
    });
}

function cleanSegmentHtml(fragment: string): string {
  const withoutLabelsOrNotes = fragment
    .replace(/<span[^>]*class="[^"]*yv-vlbl[^"]*"[^>]*>[\s\S]*?<\/span>/gi, "")
    .replace(/<span[^>]*class="[^"]*yv-n[^"]*"[^>]*>[\s\S]*?<\/span>/gi, "");
  const withBreaks = withoutLabelsOrNotes.replace(/<\/(?:div|p|li|h[1-6])>|<br\s*\/?>/gi, " ");
  const plain = decodeHtmlEntities(withBreaks.replace(/<[^>]+>/g, ""));
  return plain
    .replace(/\u2575/g, " ")
    .replace(/\u00a0/g, " ")
    .replace(/\s+/g, " ")
    .trim();
}

/**
 * Parses YouVersion Platform API HTML (`format=html`) into structured Bible verses.
 */
export function parseYouVersionHtml(html: string, book: number, chapter: number): Verse[] {
  if (!html || typeof html !== "string") return [];
  const markerRe = /<span\b[^>]*class="[^"]*\byv-v\b[^"]*"[^>]*\bv="(\d+)"[^>]*>(?:<\/span>)?/gi;
  const matches: Array<{ verse: number; index: number; end: number }> = [];
  let m: RegExpExecArray | null;
  while ((m = markerRe.exec(html))) {
    const num = Number(m[1]);
    if (Number.isInteger(num) && num > 0) {
      matches.push({ verse: num, index: m.index, end: m.index + m[0].length });
    }
  }
  if (!matches.length) return [];

  const byVerse = new Map<number, string>();
  for (let i = 0; i < matches.length; i++) {
    const cur = matches[i]!;
    const nextStart = i + 1 < matches.length ? matches[i + 1]!.index : html.length;
    const rawSegment = html.slice(cur.end, nextStart);
    const text = cleanSegmentHtml(rawSegment);
    if (!text) continue;
    const existing = byVerse.get(cur.verse);
    byVerse.set(cur.verse, existing ? `${existing} ${text}` : text);
  }

  return [...byVerse.entries()]
    .sort((a, b) => a[0] - b[0])
    .map(([verse, text]) => ({ book, chapter, verse, text }));
}