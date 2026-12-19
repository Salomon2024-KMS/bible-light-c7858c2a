import athomsVideos from "./athoms-videos.json";
import philaVideos from "./athoms-phila.json";

/** Attribution must appear in the title, not merely in a channel or playlist name. */
export const isAthomsTitle = (title: string) => /\bathom['’]?s?\s+mbuma\b/i.test(title);
export const isPhilaEligible = (video: { title: string; duration?: number | null }) =>
  isAthomsTitle(video.title) && typeof video.duration === "number" && video.duration >= 3600 && video.duration < 10800;

/** Keep session/part markers, not the channel or speaker attribution. Never deduplicate by theme. */
export function teachingKey(title: string) {
  return title.split("|").filter((part) => !isAthomsTitle(part) && !/phila|city of|cité d/i.test(part))
    .join(" ").normalize("NFD").replace(/[\u0300-\u036f]/g, "").toLowerCase()
    .replace(/[^a-z0-9]+/g, " ").trim() || title.toLowerCase();
}

type PreachingVideo = { id: string; title: string; source: string; duration?: number };
export function uniqueTeachings(videos: PreachingVideo[]) {
  const byTitle = new Map<string, PreachingVideo>();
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

export const ATHOMS_PHILA_VIDEOS = uniqueTeachings(philaVideos.filter(isPhilaEligible));
// Existing supplied links remain eligible under their original rule; the new duration rule applies to this channel import.
export const ATHOMS_VIDEOS = uniqueTeachings([
  ...athomsVideos.filter((video) => isAthomsTitle(video.title)).map((video) => {
    const phila = philaVideos.find((item) => item.id === video.id);
    return phila ? { ...video, duration: phila.duration } : video;
  }),
  ...ATHOMS_PHILA_VIDEOS,
]);

const themes = [
  { id: "faith", ids: "MrCEGI-lElk Bx058SWvkaM vIucsvJubB8" },
  { id: "salela", ids: "a34eIy9ulgU CVlKOFfpfDU jP1ntBbKx1I GzSaTUUE9Hk 27zmc5CuLks" },
  { id: "exousia", ids: "3owEP67ncbQ 1L8v5xy-B60 F_lOS2jlgpg KO66pYkfLlk hrKTs2jrMg0 1ZQx66GtvGE UXnUyY9JFK8 hKGSa1Wusv4 PNE5zP8o-Uk" },
  { id: "prophetic", ids: "DqEuqAphPPQ x8VV3wvwJe4 wjzcqgGGeRM HRfZc9aHJDw SVfEPOgQWtc zkNFKnwrld4 6Yspu_xb9xo" },
  { id: "gifts", ids: "B_hBfwJOj2A 3kSDbCkgh9k iVctaly9f1k" },
  { id: "message", ids: "DTTSgcuZDn8 92uTxg8q8B4" },
  { id: "growth", ids: "gyZIccEH5e8 KCGDhqS8uSE BuW-ZaEwbuI" },
  { id: "rebuild", ids: "" },
  { id: "generosity", ids: "" },
  { id: "worship", ids: "" },
  { id: "dreams", ids: "" },
  { id: "bible", ids: "" },
] as const;

/** Explicitly curated videos only: no unfiltered external videoseries embeds. */
export const ATHOMS_PLAYLISTS = themes.map((theme) => ({
  id: theme.id,
  titleKey: `films.preaching.theme.${theme.id}` as const,
  videos: ATHOMS_VIDEOS.filter((video) => {
    const original = themes.find((item) => item.ids.split(" ").includes(video.id));
    if (original) return original.id === theme.id;
    const title = video.title.normalize("NFD").replace(/[\u0300-\u036f]/g, "").toLowerCase();
    const id = /salela/.test(title) ? "salela"
      : /exousia/.test(title) ? "exousia"
      : /reb[aâ]tir|enracines|gestes barrieres/.test(title) ? "rebuild"
      : /gener|offrandes|dimes/.test(title) ? "generosity"
      : /adoration|gratitude|thanksgiving|beni |celebrer|culte|service|prosternes|prostrate|bontes de dieu/.test(title) ? "worship"
      : /songes|songe|visions|avertis|langages de dieu/.test(title) ? "dreams"
      : /prophe|retour de jes|jesus revient|jesus is coming/.test(title) ? "prophetic"
      : /notre message|our message/.test(title) ? "message"
      : /actes des apotres|definition|termes cles/.test(title) ? "bible"
      : /saint esprit|dons spirituels/.test(title) ? "gifts"
      : /like moses|like abraham|croix|emmanuel|qui meurt|qui va payer|do not be afraid|higher law|mobeko/.test(title) ? "faith"
      : "growth";
    return id === theme.id;
  }).sort((a, b) => {
    const order = theme.ids.split(" ");
    const rankA = order.indexOf(a.id);
    const rankB = order.indexOf(b.id);
    return (rankA < 0 ? order.length : rankA) - (rankB < 0 ? order.length : rankB);
  }),
}));