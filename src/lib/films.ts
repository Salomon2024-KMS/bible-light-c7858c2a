/** Free Bible films published by their rights holders' official channels (embedded, never re-hosted). */
export type FilmSection = "jesus" | "ot" | "nt" | "kids" | "series";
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
];

export const FILM_SECTIONS: FilmSection[] = ["jesus", "ot", "nt", "kids", "series"];
export const filmThumb = (id: string) => `https://i.ytimg.com/vi/${id}/hqdefault.jpg`;
export const filmEmbed = (id: string) => `https://www.youtube-nocookie.com/embed/${id}?autoplay=1&rel=0&modestbranding=1&playsinline=1`;
