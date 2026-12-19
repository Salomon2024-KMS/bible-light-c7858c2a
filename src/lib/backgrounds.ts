import collection from "@/lib/bg-collection.json";
import onlineCollection from "@/lib/bg-online.json";
import bibleshowCollection from "@/lib/bibleshow-bg.json";
import { visualUrl } from "@/lib/visual-url";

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

/** The 14 Bible Light originals live in `public/bg-exclusive/` so their address never changes between builds. */
export const exclusiveBackgrounds = (cat?: BgCategory): Background[] =>
  (cat ? [cat] : BG_CATEGORIES.map((c) => c.id)).map((c) => {
    const url = visualUrl(`/bg-exclusive/${c}.jpg`);
    return { id: `bl-${c}`, thumb: url, full: url, source: "bible-light" };
  });


/** Online worship backgrounds (text-free, no event flyers, CDN-hosted HD + thumbnails). */
/** `on-*` images are versioned in `public/bg-online/` so the catalog travels with the repository. */
const COLLECTION = [...collection, ...onlineCollection] as { id: string; cat: BgCategory; full: string; thumb: string }[];

/**
 * Every catalog picture needs Internet; only solid colors and the user's own imports
 * (ids outside the catalog) stay on the device.
 */
export const backgroundSource = (id: string): BackgroundSource =>
  /^(?:bs|bl|wp|on|px|us)-/.test(id) ? "online" : "embedded";

const BIBLESHOW = bibleshowCollection as { id: string; cat: BgCategory; full: string; thumb: string }[];

/** Official BibleShow theme background collection (174 text-free HD backgrounds). */
export const bibleshowBackgrounds = (cat?: BgCategory): Background[] =>
  BIBLESHOW.filter((b) => !cat || b.cat === cat).map((b) => ({
    id: b.id,
    thumb: visualUrl(b.thumb),
    full: visualUrl(b.full),
    source: "bibleshow",
  }));

export const collectionBackgrounds = (cat?: BgCategory): Background[] =>
  [
    ...COLLECTION.filter((b) => !cat || b.cat === cat).map((b) => ({
      id: b.id,
      thumb: visualUrl(b.thumb),
      full: visualUrl(b.full),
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
