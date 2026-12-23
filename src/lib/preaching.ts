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

const PART = /\(\s*(\d{1,2})\s*(?:\/\s*\d{1,2})?\s*\)|\b(?:partie|part|pt|jour|day|session|episode|ep|volume|vol|soiree|nuit|chapitre|lecon)\.?\s*(\d{1,2})\b|\b(\d{1,2})\s*(?:ere|er|eme|e|st|nd|rd|th)\s+(?:partie|part|jour|soiree|session)\b|#\s*(\d{1,2})\b/;
const plain = (title: string) => title.normalize("NFD").replace(/[\u0300-\u036f]/g, "").toLowerCase();

/** Part number and series name of a numbered teaching ("Partie 2", "(1/3)", "Jour 4", "Part 2"…). */
export function seriesPart(title: string): { series: string; part: number } | undefined {
  const text = plain(title);
  const match = PART.exec(text);
  if (!match) return undefined;
  const series = text.replace(match[0], " ").replace(/[^a-z0-9]+/g, " ").trim();
  return series.length >= 6 ? { series, part: Number(match[1] ?? match[2] ?? match[3] ?? match[4]) } : undefined;
}

/** Parts of one series follow each other in order, at the place of the first one; other videos keep their place. */
export function orderSeries<T extends { title: string }>(videos: T[]): T[] {
  const groups = new Map<string, { video: T; part: number }[]>();
  const slots = videos.map((video) => {
    const info = seriesPart(video.title);
    if (!info) return video;
    const group = groups.get(info.series);
    if (group) { group.push({ video, part: info.part }); return undefined; }
    groups.set(info.series, [{ video, part: info.part }]);
    return info.series;
  });
  return slots.flatMap((slot) => slot === undefined ? [] : typeof slot === "string"
    ? [...(groups.get(slot) ?? [])].sort((a, b) => a.part - b.part).map((item) => item.video) : [slot]);
}

// Finite snapshot built by scripts/preaching/build-catalog.py; rebroadcast channels are excluded there.
export const ATHOMS_VIDEOS = uniqueTeachings((athomsVideos as PreachingVideo[]).filter(isAthomsEligible));

const themes = ["faith", "salela", "exousia", "prophetic", "gifts", "message", "growth", "rebuild", "generosity", "worship", "dreams", "bible"] as const;

/** Explicitly curated videos only: no unfiltered external videoseries embeds. */
export const ATHOMS_PLAYLISTS = themes.map((theme) => ({
  id: theme as string,
  titleKey: `films.preaching.theme.${theme}` as const,
  videos: orderSeries(ATHOMS_VIDEOS.filter((video) => video.theme === theme)),
}));
