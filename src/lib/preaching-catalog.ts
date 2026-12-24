import myles from "./myles-videos.json";
import michael from "./michael-videos.json";
import jacques from "./jacques-videos.json";
import { ATHOMS_PLAYLISTS, orderSeries, type PreachingVideo } from "./preaching";
import type { TranslationKey } from "@/i18n/locales";

export type { PreachingVideo };
export type PreachingPlaylist = { id: string; titleKey: TranslationKey; videos: PreachingVideo[]; original?: boolean };

/** Presentation only: keep original titles for playback, ordering and source audits. */
export function preachingCardTitle(video: Pick<PreachingVideo, "title" | "source">): string {
  const speaker = /(?:(?:dr\.?|docteur|doctor|pst\.?|pasteur|pastor|ev\.?|évangéliste|evangeliste|apôtre|apostle)\s+)*(?:athom[’']?s\s+mbuma|myles\s+munroe|jacques\s+amessan|michael\s+orokpo)/i;
  const clean = (text: string) => text.replace(/^[\s|/,;:–—-]+|[\s|/,;:–—-]+$/g, "").trim();
  const normalized = (text: string) => text.normalize("NFD").replace(/[\u0300-\u036f]/g, "").toLowerCase().replace(/[^a-z0-9]/g, "");
  const parts = video.title.split(/\s*\|\s*|\s*\/\/\s*|\s+[–—-]\s+|\s+\/\s+/);
  const themes = parts.flatMap((part) => {
    if (video.source && normalized(part) === normalized(video.source)) return [];
    if (/^(?:phila(?:delphie)?\b|église\b|eglise\b|cité d[’']exaucement\b)/i.test(part)) return [];
    const match = speaker.exec(part);
    if (!match) return [clean(part)];
    const before = clean(part.slice(0, match.index).replace(/\b(?:avec|with)\s*$/i, ""));
    return before ? [before] : [];
  }).filter(Boolean);
  return themes.join(" — ") || video.title;
}

/** Jacques Amessan: his name in the title and at least one hour, with no upper limit. */
export const isJacquesEligible = (video: { title: string; duration?: number }) =>
  /\bjacques\s+amessan\b/i.test(video.title) && typeof video.duration === "number" && video.duration >= 3600;

/** Exact normalized teaching titles only: retain numbered parts and evenings. */
export function jacquesTeachingKey(title: string) {
  return title.normalize("NFD").replace(/[\u0300-\u036f]/g, "").toLowerCase()
    .replace(/(?:pst\.?|pasteur|ev\.?|evangeliste)?\s*jacques\s+amessan.*$/, "")
    .replace(/[^a-z0-9]+/g, " ").trim();
}

export function uniqueJacquesTeachings<T extends { id: string; title: string; duration?: number }>(videos: T[]): T[] {
  const byTitle = new Map<string, T>();
  const ids = new Set<string>();
  for (const video of videos) {
    if (ids.has(video.id)) continue;
    ids.add(video.id);
    const key = jacquesTeachingKey(video.title);
    const previous = byTitle.get(key);
    if (!previous || (video.duration ?? 0) > (previous.duration ?? 0)) byTitle.set(key, video);
  }
  return [...byTitle.values()];
}

const mylesThemes = ["leadership", "kingdom", "family", "prayer", "vision", "trials"] as const;
const michaelThemes = ["prayer", "spirit", "warfare", "intimacy", "maturity"] as const;
const jacquesThemes = ["christ", "prayer", "spirit", "warfare", "wisdom", "discipleship"] as const;

// Finite snapshots built by scripts/preaching/build-catalog.py, not an automatic channel feed.
// Myles and Michael keep every accessible video of the supplied playlists (no name or duration rule).
export const MYLES_VIDEOS = myles as PreachingVideo[];
export const MICHAEL_VIDEOS = michael as PreachingVideo[];
export const JACQUES_VIDEOS = (jacques as PreachingVideo[]).filter(isJacquesEligible);
export const MYLES_PLAYLISTS: PreachingPlaylist[] = mylesThemes.map((theme) => ({
  id: theme, titleKey: `films.preaching.myles.${theme}`, videos: orderSeries(MYLES_VIDEOS.filter((v) => v.theme === theme)),
}));
/** French dubbed teachings first, then the same themes in the original English. */
export const MICHAEL_PLAYLISTS: PreachingPlaylist[] = (["fr", "en"] as const).flatMap((lang) => michaelThemes.map((theme) => ({
  id: lang === "fr" ? theme : `en-${theme}`, titleKey: `films.preaching.michael.${theme}` as const,
  videos: orderSeries(MICHAEL_VIDEOS.filter((v) => v.theme === theme && v.lang === lang)), ...(lang === "en" ? { original: true } : {}),
}))).filter((playlist) => playlist.videos.length > 0);
export const JACQUES_PLAYLISTS: PreachingPlaylist[] = jacquesThemes.map((theme) => ({
  id: theme, titleKey: `films.preaching.jacques.${theme}`, videos: orderSeries(JACQUES_VIDEOS.filter((v) => v.theme === theme)),
}));

export function preachingPlaylists(preacherId: string): PreachingPlaylist[] {
  switch (preacherId) {
    case "athoms-mbuma": return ATHOMS_PLAYLISTS;
    case "myles-munroe": return MYLES_PLAYLISTS;
    case "michael-orokpo": return MICHAEL_PLAYLISTS;
    case "jacques-amessan": return JACQUES_PLAYLISTS;
    default: return [];
  }
}
