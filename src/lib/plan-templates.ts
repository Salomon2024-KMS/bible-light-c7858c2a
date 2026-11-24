import type { Book } from "@/lib/bible";
import type { PlanDay } from "@/lib/reading-plans";
import type { TranslationKey } from "@/i18n/locales";

type Ch = { book: number; chapter: number };

export const chaptersOfBooks = (books: Book[], nums: number[]): Ch[] =>
  nums.flatMap((n) => {
    const b = books.find((x) => x.num === n);
    return b ? Array.from({ length: b.chapters }, (_, i) => ({ book: n, chapter: i + 1 })) : [];
  });

/** Approximate chronological order of books (historical setting). */
const CHRONO = [1, 18, 2, 3, 4, 5, 6, 7, 8, 9, 10, 13, 19, 11, 20, 21, 22, 12, 14, 32, 30, 28, 29, 23, 33, 34, 35, 36, 24, 25, 26, 27, 31, 15, 37, 38, 16, 17, 39, 40, 41, 42, 43, 44, 59, 48, 52, 53, 46, 47, 45, 49, 50, 51, 57, 54, 55, 56, 58, 60, 61, 62, 63, 64, 65, 66];

const THEMES: Record<string, Ch[]> = {
  faith: [[58, 11], [45, 4], [40, 8], [41, 11], [59, 2], [43, 20], [47, 5]].map(([book, chapter]) => ({ book: book!, chapter: chapter! })),
  forgiveness: [[40, 18], [42, 15], [19, 51], [19, 32], [49, 4], [51, 3], [62, 1]].map(([book, chapter]) => ({ book: book!, chapter: chapter! })),
  prayer: [[40, 6], [42, 11], [43, 17], [19, 23], [50, 4], [59, 5], [27, 9]].map(([book, chapter]) => ({ book: book!, chapter: chapter! })),
  hope: [[45, 8], [23, 40], [25, 3], [60, 1], [66, 21], [46, 15], [19, 42]].map(([book, chapter]) => ({ book: book!, chapter: chapter! })),
};

export function split(list: Ch[], days: number, books: Book[], fr: boolean): PlanDay[] {
  const name = (n: number) => {
    const b = books.find((x) => x.num === n);
    return b ? (fr ? b.name_fr : b.name_en) : String(n);
  };
  const out: PlanDay[] = [];
  const per = list.length / days;
  for (let d = 0; d < days; d++) {
    const slice = list.slice(Math.round(d * per), Math.round((d + 1) * per));
    if (!slice.length) continue;
    const groups: Ch[][] = [];
    for (const c of slice) {
      const g = groups[groups.length - 1];
      if (g && g[0]!.book === c.book && g[g.length - 1]!.chapter === c.chapter - 1) g.push(c);
      else groups.push([c]);
    }
    const passages = groups
      .map((g) => `${name(g[0]!.book)} ${g[0]!.chapter}${g.length > 1 ? `-${g[g.length - 1]!.chapter}` : ""}`)
      .join(" ; ");
    out.push({ day: out.length + 1, passages, theme: "" });
  }
  return out;
}

export type TemplateId = "year" | "half" | "nt90" | "gospels" | "psprov" | "nt" | "psalms" | "proverbs" | "chrono" | "faith" | "forgiveness" | "prayer" | "hope";
export const TEMPLATES: { id: TemplateId; title: TranslationKey; hint: TranslationKey; group: "classic" | "theme" }[] = [
  { id: "year", title: "tpl.year", hint: "tpl.year.hint", group: "classic" },
  { id: "half", title: "tpl.half", hint: "tpl.half.hint", group: "classic" },
  { id: "nt90", title: "tpl.nt90", hint: "tpl.nt90.hint", group: "classic" },
  { id: "gospels", title: "tpl.gospels", hint: "tpl.gospels.hint", group: "classic" },
  { id: "psprov", title: "tpl.psprov", hint: "tpl.psprov.hint", group: "classic" },
  { id: "nt", title: "tpl.nt", hint: "tpl.nt.hint", group: "classic" },
  { id: "psalms", title: "tpl.psalms", hint: "tpl.psalms.hint", group: "classic" },
  { id: "proverbs", title: "tpl.proverbs", hint: "tpl.proverbs.hint", group: "classic" },
  { id: "chrono", title: "tpl.chrono", hint: "tpl.chrono.hint", group: "classic" },
  { id: "faith", title: "tpl.faith", hint: "tpl.theme.hint", group: "theme" },
  { id: "forgiveness", title: "tpl.forgiveness", hint: "tpl.theme.hint", group: "theme" },
  { id: "prayer", title: "tpl.prayer", hint: "tpl.theme.hint", group: "theme" },
  { id: "hope", title: "tpl.hope", hint: "tpl.theme.hint", group: "theme" },
];

export function buildTemplate(id: TemplateId, books: Book[], fr: boolean): PlanDay[] {
  const all = books.map((b) => b.num);
  switch (id) {
    case "year": return split(chaptersOfBooks(books, all), 365, books, fr);
    case "half": return split(chaptersOfBooks(books, all), 180, books, fr);
    case "nt90": return split(chaptersOfBooks(books, all.filter((n) => n >= 40)), 90, books, fr);
    case "gospels": return split(chaptersOfBooks(books, [40, 41, 42, 43]), 30, books, fr);
    case "psprov": return split(chaptersOfBooks(books, [19, 20]), 60, books, fr);
    case "nt": return split(chaptersOfBooks(books, all.filter((n) => n >= 40)), 260, books, fr);
    case "psalms": return split(chaptersOfBooks(books, [19]), 150, books, fr);
    case "proverbs": return split(chaptersOfBooks(books, [20]), 31, books, fr);
    case "chrono": return split(chaptersOfBooks(books, CHRONO), 365, books, fr);
    default: return split(THEMES[id] ?? [], 7, books, fr);
  }
}

/** Custom rhythm: chosen books (optionally one chapter range) spread over N days. */
export function buildCustom(books: Book[], nums: number[], days: number, fr: boolean, from?: number, to?: number): PlanDay[] {
  let list = chaptersOfBooks(books, nums);
  if (nums.length === 1 && from && to) list = list.filter((c) => c.chapter >= from && c.chapter <= to);
  return split(list, Math.max(1, Math.min(days, list.length)), books, fr);
}
