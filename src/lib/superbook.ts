/** Official Superbook FR episodes (CBN), embedded from YouTube only, never re-hosted. */
export type SuperbookEpisode = { id: string; season: number; episode: number; title: string; duration: string };

export const SUPERBOOK_EPISODES: SuperbookEpisode[] = [
  { id: "4-cneE5HunI", season: 1, episode: 1, title: "L’univers en un mot", duration: "23 min" },
  { id: "OsKiEV5kZyI", season: 1, episode: 4, title: "Des murs en eau", duration: "23 min" },
  { id: "Q-Ygyw0HCrs", season: 1, episode: 6, title: "Un défi de géant", duration: "23 min" },
  { id: "vhvzgVam9AE", season: 1, episode: 7, title: "À table les lions", duration: "23 min" },
  { id: "NKKvDQiyfSo", season: 1, episode: 8, title: "L’étoile du Roi", duration: "23 min" },
  { id: "KoSjKeR3eGQ", season: 1, episode: 13, title: "Apocalypse : la bataille finale", duration: "23 min" },
  { id: "pvRkmV3szEI", season: 2, episode: 1, title: "Le ventre de la baleine", duration: "23 min" },
  { id: "MebbukSx_xI", season: 2, episode: 3, title: "Du milieu de la fournaise", duration: "23 min" },
  { id: "28TpaU64uyA", season: 2, episode: 9, title: "L’arche, la colombe et l’arc-en-ciel", duration: "23 min" },
  { id: "2Ce1aHxWWb8", season: 2, episode: 12, title: "Reviens, mon fils", duration: "23 min" },
  { id: "guCaojPWPZQ", season: 3, episode: 1, title: "Une double moisson", duration: "26 min" },
  { id: "q89ND1WrXsg", season: 3, episode: 4, title: "Si tu sers à boire à mes chameaux", duration: "26 min" },
  { id: "aOdYsztDDPc", season: 3, episode: 5, title: "La fillette captive et le général lépreux", duration: "26 min" },
  { id: "OtpFCG0yhbI", season: 3, episode: 6, title: "Parle, ton serviteur écoute", duration: "26 min" },
  { id: "DLhzozqBFC0", season: 3, episode: 12, title: "Devine ou meurs", duration: "26 min" },
  { id: "Ub28agNyxIw", season: 3, episode: 13, title: "Qui me portera secours ?", duration: "26 min" },
];

export const SUPERBOOK_MARATHONS = [
  { id: "COGRCp-3leo", title: "Marathon — Saison 1", duration: "5 h 22" },
  { id: "2aTye6tv5pU", title: "Marathon — Saison 2", duration: "5 h 22" },
];
