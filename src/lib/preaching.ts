import athomsVideos from "./athoms-videos.json";

/** Attribution must appear in the title, not merely in a channel or playlist name. */
export const isAthomsTitle = (title: string) => /\bathom['’]?s?\s+mbuma\b/i.test(title);
export const ATHOMS_VIDEOS = athomsVideos.filter((video) => isAthomsTitle(video.title));

const themes = [
  { id: "faith", ids: "MrCEGI-lElk Bx058SWvkaM vIucsvJubB8" },
  { id: "salela", ids: "a34eIy9ulgU CVlKOFfpfDU jP1ntBbKx1I GzSaTUUE9Hk 27zmc5CuLks" },
  { id: "exousia", ids: "3owEP67ncbQ 1L8v5xy-B60 F_lOS2jlgpg KO66pYkfLlk hrKTs2jrMg0 1ZQx66GtvGE UXnUyY9JFK8 hKGSa1Wusv4 PNE5zP8o-Uk" },
  { id: "prophetic", ids: "DqEuqAphPPQ x8VV3wvwJe4 wjzcqgGGeRM HRfZc9aHJDw SVfEPOgQWtc zkNFKnwrld4 6Yspu_xb9xo" },
  { id: "gifts", ids: "B_hBfwJOj2A 3kSDbCkgh9k iVctaly9f1k" },
  { id: "message", ids: "DTTSgcuZDn8 92uTxg8q8B4" },
  { id: "growth", ids: "gyZIccEH5e8 KCGDhqS8uSE BuW-ZaEwbuI" },
] as const;

/** Explicitly curated videos only: no unfiltered external videoseries embeds. */
export const ATHOMS_PLAYLISTS = themes.map((theme) => ({
  id: theme.id,
  titleKey: `films.preaching.theme.${theme.id}` as const,
  videos: theme.ids.split(" ").flatMap((id) => {
    const video = ATHOMS_VIDEOS.find((item) => item.id === id);
    return video ? [video] : [];
  }),
}));