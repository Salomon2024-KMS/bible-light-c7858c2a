import collection from "@/lib/bg-collection.json";
import onlineCollection from "@/lib/bg-online.json";
import bibleshowCollection from "@/lib/bibleshow-bg.json";
import light from "@/assets/bg/light.jpg";
import mystery from "@/assets/bg/mystery.jpg";
import mountains from "@/assets/bg/mountains.jpg";
import water from "@/assets/bg/water.jpg";
import nature from "@/assets/bg/nature.jpg";
import fire from "@/assets/bg/fire.jpg";
import sky from "@/assets/bg/sky.jpg";
import cross from "@/assets/bg/cross.jpg";
import bible from "@/assets/bg/bible.jpg";
import desert from "@/assets/bg/desert.jpg";
import night from "@/assets/bg/night.jpg";
import glory from "@/assets/bg/glory.jpg";
import love from "@/assets/bg/love.jpg";
import prayer from "@/assets/bg/prayer.jpg";

export type BgCategory =
  | "light" | "mystery" | "mountains" | "water" | "nature" | "fire" | "sky"
  | "cross" | "bible" | "desert" | "night" | "glory" | "love" | "prayer";

/** Category id, emoji and English search keywords for stock providers. */
export const BG_CATEGORIES: { id: BgCategory; emoji: string; q: string }[] = [
  { id: "light", emoji: "🌅", q: "sunrise light rays hope" },
  { id: "mystery", emoji: "🌌", q: "nebula dark mysterious" },
  { id: "mountains", emoji: "⛰️", q: "majestic mountains peaks" },
  { id: "water", emoji: "🌊", q: "calm lake reflection" },
  { id: "nature", emoji: "🌲", q: "foggy forest solitude" },
  { id: "fire", emoji: "🔥", q: "flames fire dark" },
  { id: "sky", emoji: "☁️", q: "heavenly clouds sunbeams" },
  { id: "cross", emoji: "✝️", q: "cross silhouette sunset" },
  { id: "bible", emoji: "📖", q: "open bible candle" },
  { id: "desert", emoji: "🏜️", q: "desert dunes" },
  { id: "night", emoji: "🌙", q: "starry night sky milky way" },
  { id: "glory", emoji: "👑", q: "golden light clouds glory" },
  { id: "love", emoji: "🌹", q: "red roses soft light" },
  { id: "prayer", emoji: "🙏", q: "praying hands light" },
];

export type BackgroundSource = "embedded" | "online";

export type Background = {
  id: string;
  thumb: string;
  full: string;
  source: "bible-light" | "bibleshow" | "pexels" | "unsplash";
  author?: string;
  authorUrl?: string;
  downloadLocation?: string;
};

const EXCLUSIVE: Record<BgCategory, string> = {
  light, mystery, mountains, water, nature, fire, sky, cross, bible, desert, night, glory, love, prayer,
};

export const exclusiveBackgrounds = (cat?: BgCategory): Background[] =>
  (cat ? [cat] : (Object.keys(EXCLUSIVE) as BgCategory[])).map((c) => ({
    id: `bl-${c}`, thumb: EXCLUSIVE[c], full: EXCLUSIVE[c], source: "bible-light",
  }));


/** Online worship backgrounds (text-free, no event flyers, CDN-hosted HD + thumbnails). */
/** `on-*` images are versioned in `public/bg-online/` so the catalog travels with the repository. */
const COLLECTION = [...collection, ...onlineCollection] as { id: string; cat: BgCategory; full: string; thumb: string }[];
const ONLINE_IDS = new Set(COLLECTION.map((image) => image.id));

/** Source is catalog provenance, independent of installed-shell cache availability. */
export const backgroundSource = (id: string): BackgroundSource =>
  ONLINE_IDS.has(id) || id.startsWith("px-") || id.startsWith("us-") ? "online" : "embedded";

const BIBLESHOW = bibleshowCollection as { id: string; cat: BgCategory; full: string; thumb: string }[];

/** Official BibleShow theme background collection (174 text-free HD backgrounds). */
export const bibleshowBackgrounds = (cat?: BgCategory): Background[] =>
  BIBLESHOW.filter((b) => !cat || b.cat === cat).map((b) => ({
    id: b.id,
    thumb: b.thumb,
    full: b.full,
    source: "bibleshow",
  }));

export const collectionBackgrounds = (cat?: BgCategory): Background[] =>
  [
    ...COLLECTION.filter((b) => !cat || b.cat === cat).map((b) => ({
      id: b.id,
      thumb: b.thumb,
      full: b.full,
      source: "bible-light" as const,
    })),
    ...bibleshowBackgrounds(cat),
  ];

/** Deliberate black-panel compositions, reviewed visually; not a darkness filter. */
export const SHARE_BLACK_PANEL_IDS = [
  "bs-003", "bs-024", "bs-027", "bs-081", "bs-096", "bs-100",
  "bs-146", "bs-157", "bs-161", "bs-163", "bs-173",
] as const;
const BLACK_PANELS = new Set<string>(SHARE_BLACK_PANEL_IDS);

/** One complete catalog for both the live drawer and program item editor. */
export const projectionBackgrounds = (cat?: BgCategory, source?: BackgroundSource): Background[] => {
  const seen = new Set<string>();
  return [...collectionBackgrounds(cat), ...exclusiveBackgrounds(cat)].filter(
    (image) => (!source || backgroundSource(image.id) === source) && !seen.has(image.id) && Boolean(seen.add(image.id)),
  );
};

/** Sharing excludes black-panel compositions without removing projection resources. */
export const shareBackgrounds = (cat?: BgCategory, source?: BackgroundSource): Background[] =>
  projectionBackgrounds(cat, source).filter((image) => !BLACK_PANELS.has(image.id));
