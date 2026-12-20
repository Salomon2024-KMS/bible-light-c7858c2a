import myles from "./myles-videos.json";
import michael from "./michael-videos.json";
import jacques from "./jacques-videos.json";
import { ATHOMS_PLAYLISTS } from "./preaching";
import type { TranslationKey } from "@/i18n/locales";

export type PreachingVideo = { id: string; title: string; source: string; duration?: number };
export type PreachingPlaylist = { id: string; titleKey: TranslationKey; videos: PreachingVideo[] };

/** Supplied Myles/Michael playlists have no name or duration restriction. */
export const isSuppliedPlaylistEligible = (video: { accessible: boolean }) => video.accessible;
export const isJacquesEligible = (video: { title: string; duration?: number; accessible: boolean }) =>
  video.accessible && /\bjacques\s+amessan\b/i.test(video.title)
  && typeof video.duration === "number" && video.duration >= 3600 && video.duration < 10800;

/** Exact normalized teaching titles only: retain numbered parts and evenings. */
export function jacquesTeachingKey(title: string) {
  return title.normalize("NFD").replace(/[\u0300-\u036f]/g, "").toLowerCase()
    .replace(/(?:pst\.?|pasteur|ev\.?|evangeliste)?\s*jacques\s+amessan.*$/, "")
    .replace(/[^a-z0-9]+/g, " ").trim();
}

export function uniqueJacquesTeachings<T extends PreachingVideo>(videos: T[]): T[] {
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

// These finite, verified source snapshots are not an automatic channel feed.
export const MYLES_VIDEOS = myles.filter(isSuppliedPlaylistEligible);
export const MICHAEL_VIDEOS = michael.filter(isSuppliedPlaylistEligible);
export const JACQUES_VIDEOS = uniqueJacquesTeachings(jacques.filter(isJacquesEligible));
export const MYLES_PLAYLISTS: PreachingPlaylist[] = mylesThemes.map((theme) => ({
  id: theme, titleKey: `films.preaching.myles.${theme}`, videos: MYLES_VIDEOS.filter((v) => v.theme === theme),
}));
export const MICHAEL_PLAYLISTS: PreachingPlaylist[] = michaelThemes.map((theme) => ({
  id: theme, titleKey: `films.preaching.michael.${theme}`, videos: MICHAEL_VIDEOS.filter((v) => v.theme === theme),
}));
export const JACQUES_PLAYLISTS: PreachingPlaylist[] = jacquesThemes.map((theme) => ({
  id: theme, titleKey: `films.preaching.jacques.${theme}`, videos: JACQUES_VIDEOS.filter((v) => v.theme === theme),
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