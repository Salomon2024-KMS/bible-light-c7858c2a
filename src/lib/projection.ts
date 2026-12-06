import type { Book } from "@/lib/bible";

import { PROJECTION_FONTS } from "./projection-fonts";
export type { ProjectionFont } from "./projection-fonts";
import type { ProjectionFont } from "./projection-fonts";
export type ProjectionAlign = "center" | "left";
export type ProjectionLayout = "full" | "lower-third";
export type ProjectionBackdrop = "background" | "transparent" | "chroma";
export type SolidBackdropId = "solid-black" | "solid-navy" | "solid-gold" | "solid-sanctuary";

export interface SolidBackdrop {
  id: SolidBackdropId;
  label: string;
  css: string;
}

export const SOLID_BACKDROPS: SolidBackdrop[] = [
  { id: "solid-black", label: "Noir pur", css: "#000000" },
  {
    id: "solid-navy",
    label: "Bleu nuit",
    css: "radial-gradient(circle at 50% 30%, #162447 0%, #070c15 100%)",
  },
  {
    id: "solid-gold",
    label: "Or sacré",
    css: "radial-gradient(circle at 50% 25%, #3b2a14 0%, #110d08 100%)",
  },
  {
    id: "solid-sanctuary",
    label: "Sanctuaire",
    css: "linear-gradient(160deg, #0d1b2a 0%, #1b263b 50%, #090e1a 100%)",
  },
];

export interface ProjectionSettings {
  bgId: string;
  bgUrl: string;
  overlay: number;
  blur: number;
  fontSize: number;
  textColor?: string | undefined;
  font: ProjectionFont;
  align: ProjectionAlign;
  showRef: boolean;
  secondTr: string;
  layout: ProjectionLayout;
}

/** Keying surfaces must stay clean: no picture, dimming or blur. Blackout remains explicit black. */
export function projectionPresentation(settings: ProjectionSettings, blackout: boolean) {
  const backdrop: ProjectionBackdrop =
    settings.bgId === "transparent"
      ? "transparent"
      : settings.bgId === "chroma-green"
        ? "chroma"
        : "background";
  return {
    backdrop,
    overlay: blackout ? 1 : backdrop === "background" ? settings.overlay : 0,
    lowerThird: settings.layout === "lower-third",
  };
}

export interface ProjectionQueueItem {
  book: number;
  chapter: number;
  verse: number;
  tr: string;
  label: string;
}

const SETTINGS_KEY = "bible-light.projection.settings.v1";
const QUEUE_KEY = "bible-light.projection.queue.v1";

export const DEFAULT_PROJECTION_SETTINGS: ProjectionSettings = {
  bgId: "bs-004",
  bgUrl: "/bg-bibleshow/bs-004.webp",
  overlay: 0.48,
  blur: 0,
  fontSize: 48,
  font: "serif",
  align: "center",
  showRef: true,
  secondTr: "",
  layout: "full",
};

export function loadProjectionSettings(): ProjectionSettings {
  if (typeof window === "undefined") return DEFAULT_PROJECTION_SETTINGS;
  try {
    const raw = window.localStorage.getItem(SETTINGS_KEY);
    if (!raw) return DEFAULT_PROJECTION_SETTINGS;
    const parsed = JSON.parse(raw) as Partial<ProjectionSettings>;
    return {
      ...DEFAULT_PROJECTION_SETTINGS,
      ...parsed,
      font: PROJECTION_FONTS.some((font) => font === parsed.font)
        ? (parsed.font ?? "serif")
        : "serif",
      textColor: /^#[0-9a-f]{6}$/i.test(parsed.textColor ?? "") ? parsed.textColor : undefined,
      layout: parsed.layout === "lower-third" ? "lower-third" : "full",
      overlay:
        typeof parsed.overlay === "number"
          ? Math.min(0.9, Math.max(0, parsed.overlay))
          : DEFAULT_PROJECTION_SETTINGS.overlay,
      blur:
        typeof parsed.blur === "number"
          ? Math.min(16, Math.max(0, parsed.blur))
          : DEFAULT_PROJECTION_SETTINGS.blur,
      fontSize:
        typeof parsed.fontSize === "number"
          ? Math.min(96, Math.max(22, parsed.fontSize))
          : DEFAULT_PROJECTION_SETTINGS.fontSize,
    };
  } catch {
    return DEFAULT_PROJECTION_SETTINGS;
  }
}

export function saveProjectionSettings(settings: ProjectionSettings): void {
  if (typeof window === "undefined") return;
  try {
    window.localStorage.setItem(SETTINGS_KEY, JSON.stringify(settings));
  } catch {
    /* ignore storage quota errors */
  }
}

export function loadProjectionQueue(): ProjectionQueueItem[] {
  if (typeof window === "undefined") return [];
  try {
    const raw = window.localStorage.getItem(QUEUE_KEY);
    if (!raw) return [];
    const parsed = JSON.parse(raw);
    return Array.isArray(parsed) ? (parsed as ProjectionQueueItem[]) : [];
  } catch {
    return [];
  }
}

export function saveProjectionQueue(items: ProjectionQueueItem[]): void {
  if (typeof window === "undefined") return;
  try {
    window.localStorage.setItem(QUEUE_KEY, JSON.stringify(items.slice(0, 50)));
  } catch {
    /* ignore storage quota errors */
  }
}

function norm(s: string): string {
  return s
    .normalize("NFD")
    .replace(/[\u0300-\u036f]/g, "")
    .toLowerCase()
    .replace(/[^a-z0-9\s]/g, "")
    .replace(/\s+/g, " ")
    .trim();
}

/** Parse quick Bible references such as "Jean 3:16", "Ps 23 1", "1 Cor 13.4". */
export function parseQuickRef(
  input: string,
  books: Book[],
): { book: number; chapter: number; verse: number } | null {
  const cleaned = input.trim();
  if (!cleaned || books.length === 0) return null;
  const m = cleaned.match(/^(.+?)\s+(\d+)(?:[:.,\s]+(\d+))?$/);
  if (!m) return null;
  const bookQuery = norm(m[1] ?? "");
  const chapter = Number(m[2]);
  const verse = m[3] ? Number(m[3]) : 1;
  if (
    !bookQuery ||
    !Number.isFinite(chapter) ||
    chapter < 1 ||
    !Number.isFinite(verse) ||
    verse < 1
  ) {
    return null;
  }

  const match =
    books.find(
      (b) =>
        norm(b.name_fr) === bookQuery ||
        norm(b.name_en) === bookQuery ||
        norm(b.osis) === bookQuery,
    ) ??
    books.find(
      (b) =>
        norm(b.name_fr).startsWith(bookQuery) ||
        norm(b.name_en).startsWith(bookQuery) ||
        norm(b.osis).startsWith(bookQuery),
    ) ??
    books.find((b) => norm(b.name_fr).includes(bookQuery) || norm(b.name_en).includes(bookQuery));

  if (!match) return null;
  const safeChapter = Math.min(Math.max(1, chapter), match.chapters);
  return { book: match.num, chapter: safeChapter, verse: Math.max(1, verse) };
}

/** Step one verse forward (+1) or backward (-1), crossing chapter/book boundaries cleanly. */
export function stepVerse(
  books: Book[],
  book: number,
  chapter: number,
  verse: number,
  chapterVerseCount: number,
  dir: -1 | 1,
): { book: number; chapter: number; verse: number; toLastVerse?: boolean } {
  const safeCount = Math.max(1, chapterVerseCount);
  if (dir === 1) {
    if (verse < safeCount) return { book, chapter, verse: verse + 1 };
    const curBook = books.find((b) => b.num === book);
    if (curBook && chapter < curBook.chapters) {
      return { book, chapter: chapter + 1, verse: 1 };
    }
    const nextBook = books.find((b) => b.num === book + 1);
    if (nextBook) return { book: nextBook.num, chapter: 1, verse: 1 };
    return { book, chapter, verse: safeCount };
  }
  if (verse > 1) return { book, chapter, verse: verse - 1 };
  if (chapter > 1) return { book, chapter: chapter - 1, verse: 1, toLastVerse: true };
  const prevBook = books.find((b) => b.num === book - 1);
  if (prevBook)
    return { book: prevBook.num, chapter: prevBook.chapters, verse: 1, toLastVerse: true };
  return { book, chapter, verse: 1 };
}
