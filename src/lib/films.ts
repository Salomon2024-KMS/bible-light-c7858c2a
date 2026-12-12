/** Free Bible films published by their rights holders' official channels (embedded, never re-hosted). */
export type FilmSection = "jesus" | "kids" | "series";
export type Film = { id: string; title: string; duration: string; source: string; section: FilmSection };

export const FILMS: Film[] = [
  { id: "FReVxyoucNU", title: "JÉSUS — Le film", duration: "2 h 07", source: "Jesus Film Project", section: "jesus" },
  { id: "-cTI3S-tt3c", title: "La vie de Jésus selon l’Évangile de Jean", duration: "3 h 03", source: "Agapé France", section: "jesus" },
  { id: "SHyjrKlkd1A", title: "La vie de Jésus", duration: "3 h 03", source: "Jesus.net", section: "jesus" },
  { id: "F0roNsuZgOk", title: "L’histoire de Jésus pour les enfants", duration: "1 h 02", source: "Agapé France", section: "kids" },
  { id: "zDHJf-uU1Jk", title: "Rivka — Le jour du mariage", duration: "27 min", source: "Jesus Film Project", section: "series" },
  { id: "2KG0hFx9ZO0", title: "Rivka — Amis et ennemis", duration: "25 min", source: "Jesus Film Project", section: "series" },
  { id: "PU0pLAQd0So", title: "Rivka — En famille", duration: "21 min", source: "Jesus Film Project", section: "series" },
  { id: "jK_7CzwuQyY", title: "Rivka — Le vent et les puits", duration: "24 min", source: "Jesus Film Project", section: "series" },
  { id: "QXrn1ASn8DM", title: "Rivka — Trouver la paix", duration: "20 min", source: "Jesus Film Project", section: "series" },
];

export const FILM_SECTIONS: FilmSection[] = ["jesus", "kids", "series"];
export const filmThumb = (id: string) => `https://i.ytimg.com/vi/${id}/hqdefault.jpg`;
export const filmEmbed = (id: string) => `https://www.youtube-nocookie.com/embed/${id}?autoplay=1&rel=0&modestbranding=1&playsinline=1`;
