/** Free Bible films published by their rights holders' official channels (embedded, never re-hosted). */
export type FilmSection = "jesus" | "ot" | "nt" | "kids" | "series" | "chosen1" | "chosen2" | "chosen3";
export type Film = { id: string; title: string; duration: string; source: string; section: FilmSection };

export const FILMS: Film[] = [
  { id: "FReVxyoucNU", title: "JÉSUS — Le film", duration: "2 h 07", source: "Jesus Film Project", section: "jesus" },
  { id: "-cTI3S-tt3c", title: "La vie de Jésus selon l’Évangile de Jean", duration: "3 h 03", source: "Agapé France", section: "jesus" },
  { id: "SHyjrKlkd1A", title: "La vie de Jésus", duration: "3 h 03", source: "Jesus.net", section: "jesus" },
  { id: "62zJ3C-_Of4", title: "Le Sauveur", duration: "Film complet", source: "La Vie de Jésus", section: "jesus" },
  { id: "c8l0cF_gTbY", title: "JÉSUS — Film français", duration: "Film complet", source: "La Vie de Jésus", section: "jesus" },
  { id: "PRhDjB8twnA", title: "La Vie de Jésus — Film officiel HD", duration: "Film complet", source: "La Vie de Jésus", section: "jesus" },
  { id: "j9Ux5hyz0K4", title: "Jésus de Nazareth (Zeffirelli)", duration: "6 h 15", source: "YouTube", section: "jesus" },
  { id: "ECnaE1J47yw", title: "Magdalena — Un regard de femme sur Jésus", duration: "Film complet", source: "YouTube", section: "jesus" },
  { id: "7QQRXZPuelg", title: "Les Dix Commandements — 1re partie", duration: "Film complet", source: "YouTube", section: "ot" },
  { id: "FdbIPTSx520", title: "Les Dix Commandements — 2e partie", duration: "Film complet", source: "YouTube", section: "ot" },
  { id: "jVF641B4q0w", title: "Abraham", duration: "Film complet", source: "YouTube", section: "ot" },
  { id: "4MqKBCCGSro", title: "Joseph — La Bible (1995)", duration: "Film complet", source: "YouTube", section: "ot" },
  { id: "15qjndfAYvs", title: "Le Roi David", duration: "Film complet", source: "YouTube", section: "ot" },
  { id: "o4080qmQnus", title: "Le Livre des Actes", duration: "Film complet", source: "YouTube", section: "nt" },
  { id: "F0roNsuZgOk", title: "L’histoire de Jésus pour les enfants", duration: "1 h 02", source: "Agapé France", section: "kids" },
  { id: "zDHJf-uU1Jk", title: "Rivka — Le jour du mariage", duration: "27 min", source: "Jesus Film Project", section: "series" },
  { id: "2KG0hFx9ZO0", title: "Rivka — Amis et ennemis", duration: "25 min", source: "Jesus Film Project", section: "series" },
  { id: "PU0pLAQd0So", title: "Rivka — En famille", duration: "21 min", source: "Jesus Film Project", section: "series" },
  { id: "jK_7CzwuQyY", title: "Rivka — Le vent et les puits", duration: "24 min", source: "Jesus Film Project", section: "series" },
  { id: "QXrn1ASn8DM", title: "Rivka — Trouver la paix", duration: "20 min", source: "Jesus Film Project", section: "series" },
  { id: "cX--DBFC3EU", title: "Épisode 1 — Je t’appelle par ton nom", duration: "Épisode complet", source: "The Chosen France", section: "chosen1" },
  { id: "F8sEPxIZJx0", title: "Épisode 2 — Shabbat", duration: "Épisode complet", source: "The Chosen France", section: "chosen1" },
  { id: "8APgH_b8X2M", title: "Épisode 3 — Laissez venir à moi les petits enfants", duration: "Épisode complet", source: "The Chosen France", section: "chosen1" },
  { id: "QPPqbLSkLr8", title: "Épisode 4 — Le rocher sur lequel il est bâti", duration: "Épisode complet", source: "The Chosen France", section: "chosen1" },
  { id: "FcGqcqGlouI", title: "Épisode 5 — Le cadeau de mariage", duration: "Épisode complet", source: "The Chosen France", section: "chosen1" },
  { id: "6nBOQmeathQ", title: "Épisode 6 — Compassion indescriptible", duration: "Épisode complet", source: "The Chosen France", section: "chosen1" },
  { id: "Vcnt86e55jM", title: "Épisode 7 — Invitations", duration: "Épisode complet", source: "The Chosen France", section: "chosen1" },
  { id: "FzdgHA_9_O0", title: "Épisode 8 — C’est moi, je le suis", duration: "Épisode complet", source: "The Chosen France", section: "chosen1" },
  { id: "n7YCaBRzUlk", title: "Épisode 1 — Tonnerre", duration: "Épisode complet", source: "The Chosen France", section: "chosen2" },
  { id: "cYC1Q4GX_0Q", title: "Épisode 2 — Je t’ai vu", duration: "Épisode complet", source: "The Chosen France", section: "chosen2" },
  { id: "7g8OBxmqGjE", title: "Épisode 3 — Matthieu 4:24", duration: "Épisode complet", source: "The Chosen France", section: "chosen2" },
  { id: "GVTNV_Jpmc4", title: "Épisode 4 — L’occasion parfaite", duration: "Épisode complet", source: "The Chosen France", section: "chosen2" },
  { id: "5DFBMfF6iMM", title: "Épisode 5 — Esprit", duration: "Épisode complet", source: "The Chosen France", section: "chosen2" },
  { id: "4haT--0k0zw", title: "Épisode 6 — Illicite", duration: "Épisode complet", source: "The Chosen France", section: "chosen2" },
  { id: "dC0Bc7r0A6o", title: "Épisode 7 — Jugement dernier", duration: "Épisode complet", source: "The Chosen France", section: "chosen2" },
  { id: "82FRW8uT9qI", title: "Épisode 8 — Au-delà des montagnes", duration: "Épisode complet", source: "The Chosen France", section: "chosen2" },
  { id: "HDscC29yloY", title: "Épisode 1 — Les Retrouvailles", duration: "Épisode complet", source: "The Chosen France", section: "chosen3" },
  { id: "wLuiD8jUTBs", title: "Épisode 2 — Deux par deux", duration: "Épisode complet", source: "The Chosen France", section: "chosen3" },
  { id: "OYDL_iJWenI", title: "Épisode 3 — Médecin, guéris-toi toi-même", duration: "Épisode complet", source: "The Chosen France", section: "chosen3" },
  { id: "MfT6Wjnx9u8", title: "Épisode 4 — Purifié, partie 1", duration: "Épisode complet", source: "The Chosen France", section: "chosen3" },
  { id: "08DCU2iP4lo", title: "Épisode 5 — Purifié, partie 2", duration: "Épisode complet", source: "The Chosen France", section: "chosen3" },
  { id: "wZyozApy57c", title: "Épisode 6 — Intensité sous tente", duration: "Épisode complet", source: "The Chosen France", section: "chosen3" },
  { id: "Kj32a7G-EhI", title: "Épisode 7 — Des oreilles pour entendre", duration: "Épisode complet", source: "The Chosen France", section: "chosen3" },
  { id: "Xbs8iz8FMqs", title: "Épisode 8 — Subsistance", duration: "Épisode complet", source: "The Chosen France", section: "chosen3" },
];

export const FILM_SECTIONS: FilmSection[] = ["jesus", "chosen1", "chosen2", "chosen3", "ot", "nt", "kids", "series"];
export const filmThumb = (id: string) => `https://i.ytimg.com/vi/${id}/hqdefault.jpg`;
export const filmEmbed = (id: string) => `https://www.youtube-nocookie.com/embed/${id}?autoplay=1&rel=0&modestbranding=1&playsinline=1`;
