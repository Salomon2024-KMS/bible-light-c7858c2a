import athomsVideos from "./athoms-videos.json";

export const ATHOMS_PLAYLISTS = [
  { id: "PLxU_YB0r_HwqD4CoU6o7g_Gkqg2w9aqX4", title: "Prédications du pasteur Athoms Mbuma" },
  { id: "PL3h7YyLNi6CSb62DBaSh2n3JAKodV9Fku", title: "EXOUSIA" },
];

/** Only the owner's 33 supplied videos, in their supplied order. */
export const ATHOMS_VIDEOS = athomsVideos;
export const ATHOMS_ANALYSIS_IDS = new Set(["wCemSqrDSZk"]);
export const preachingPlaylistEmbed = (id: string) =>
  `https://www.youtube-nocookie.com/embed/videoseries?list=${encodeURIComponent(id)}&autoplay=1&rel=0&playsinline=1`;