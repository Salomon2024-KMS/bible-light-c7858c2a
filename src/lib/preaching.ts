import athomsVideos from "./athoms-videos.json";

export type PreachingVideo = { id: string; title: string; source: string; duration?: number; theme: string; supplied?: boolean; lang?: string };

/** Attribution must appear in the title, not merely in a channel or playlist name. */
export const isAthomsTitle = (title: string) => /\bathom['’‘]?s?\s+mbuma\b/i.test(title);
/** Channel imports need his name and 20 min to 2h59; owner-supplied links and playlists are kept as given. */
export const isAthomsEligible = (video: { title: string; duration?: number | null; supplied?: boolean }) =>
  video.supplied === true
  || (isAthomsTitle(video.title) && typeof video.duration === "number" && video.duration >= 1200 && video.duration < 10800);

/** Keep session/part markers, not the channel or speaker attribution. Never deduplicate by theme. */
export function teachingKey(title: string) {
  return title.split("|").filter((part) => !isAthomsTitle(part) && !/phila|city of|cité d/i.test(part))
    .join(" ").normalize("NFD").replace(/[\u0300-\u036f]/g, "").toLowerCase()
    .replace(/[^a-z0-9]+/g, " ").trim() || title.toLowerCase();
}

export function uniqueTeachings<T extends { id: string; title: string; duration?: number }>(videos: T[]): T[] {
  const byTitle = new Map<string, T>();
  const ids = new Set<string>();
  for (const video of videos) {
    if (ids.has(video.id)) continue;
    ids.add(video.id);
    const key = teachingKey(video.title);
    const previous = byTitle.get(key);
    if (!previous || (previous.duration !== undefined && (video.duration ?? 0) > previous.duration)) byTitle.set(key, video);
  }
  return [...byTitle.values()];
}

// Finite snapshot built by scripts/preaching/build-catalog.py; rebroadcast channels are excluded there.
export const ATHOMS_VIDEOS = uniqueTeachings((athomsVideos as PreachingVideo[]).filter(isAthomsEligible));

const themes = ["faith", "salela", "exousia", "prophetic", "gifts", "message", "growth", "rebuild", "generosity", "worship", "dreams", "bible"] as const;

/** Explicitly curated videos only: no unfiltered external videoseries embeds. */
export const ATHOMS_PLAYLISTS = themes.map((theme) => ({
  id: theme as string,
  titleKey: `films.preaching.theme.${theme}` as const,
  videos: ATHOMS_VIDEOS.filter((video) => video.theme === theme),
}));
