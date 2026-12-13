/** Free Bible films (YouTube, or `drive` files from the owner's shared Drive folder) published by their rights holders' official channels (embedded, never re-hosted). */
export type FilmSection = "jesus" | "ot" | "nt" | "kids" | "series" | "chosen1" | "marche" | "commandments" | "rivka";
export type Film = { id: string; title: string; duration: string; source: string; section: FilmSection; drive?: boolean };

export const FILMS: Film[] = [
  { id: "FReVxyoucNU", title: "JÉSUS — Le film", duration: "2 h 07", source: "Jesus Film Project", section: "jesus" },
  { id: "-cTI3S-tt3c", title: "La vie de Jésus selon l’Évangile de Jean", duration: "3 h 03", source: "Agapé France", section: "jesus" },
  { id: "SHyjrKlkd1A", title: "La vie de Jésus", duration: "3 h 03", source: "Jesus.net", section: "jesus" },
  { id: "62zJ3C-_Of4", title: "Le Sauveur", duration: "Film complet", source: "La Vie de Jésus", section: "jesus" },
  { id: "c8l0cF_gTbY", title: "JÉSUS — Film français", duration: "Film complet", source: "La Vie de Jésus", section: "jesus" },
  { id: "PRhDjB8twnA", title: "La Vie de Jésus — Film officiel HD", duration: "Film complet", source: "La Vie de Jésus", section: "jesus" },
  { id: "j9Ux5hyz0K4", title: "Jésus de Nazareth (Zeffirelli)", duration: "6 h 15", source: "YouTube", section: "jesus" },
  { id: "ECnaE1J47yw", title: "Magdalena — Un regard de femme sur Jésus", duration: "Film complet", source: "YouTube", section: "jesus" },
  { id: "11OdVM6N1g1eWU9bSXtGGOKAh8dtewYO5", title: "Marcher avec Jésus — La Nouvelle Naissance en Christ", duration: "Film complet", source: "Bible Light", section: "marche", drive: true },
  { id: "1p2lmDwlN926EGnQJaM76mD1XivxiEv5L", title: "La Marche avec Jésus — Épisode 1", duration: "Film complet", source: "Bible Light", section: "marche", drive: true },
  { id: "1HL1E7YkqAy7I4m-lFU9IxNor5Aw94i9U", title: "La Marche avec Jésus — Épisode 2", duration: "Film complet", source: "Bible Light", section: "marche", drive: true },
  { id: "1mJvTwsMubwjdv_5QWdzd_aI8nYuAmi68", title: "La Marche avec Jésus — Épisode 3", duration: "Film complet", source: "Bible Light", section: "marche", drive: true },
  { id: "1Rr6MyS6pU6Jq_TP1Nql_6jE053e4S-XW", title: "La Marche avec Jésus — Épisode 4", duration: "Film complet", source: "Bible Light", section: "marche", drive: true },
  { id: "18aQ54MHQZYW4IOW7SNh0UQxXcDep4c-C", title: "La Marche avec Jésus — Épisode 5 (fin)", duration: "Film complet", source: "Bible Light", section: "marche", drive: true },
  { id: "7QQRXZPuelg", title: "Les Dix Commandements — 1re partie", duration: "Film complet", source: "YouTube", section: "commandments" },
  { id: "FdbIPTSx520", title: "Les Dix Commandements — 2e partie", duration: "Film complet", source: "YouTube", section: "commandments" },
  { id: "jVF641B4q0w", title: "Abraham", duration: "Film complet", source: "YouTube", section: "ot" },
  { id: "4MqKBCCGSro", title: "Joseph — La Bible (1995)", duration: "Film complet", source: "YouTube", section: "ot" },
  { id: "15qjndfAYvs", title: "Le Roi David", duration: "Film complet", source: "YouTube", section: "ot" },
  { id: "o4080qmQnus", title: "Le Livre des Actes", duration: "Film complet", source: "YouTube", section: "nt" },
  { id: "F0roNsuZgOk", title: "L’histoire de Jésus pour les enfants", duration: "1 h 02", source: "Agapé France", section: "kids" },
  { id: "zDHJf-uU1Jk", title: "Rivka — Le jour du mariage", duration: "27 min", source: "Jesus Film Project", section: "rivka" },
  { id: "2KG0hFx9ZO0", title: "Rivka — Amis et ennemis", duration: "25 min", source: "Jesus Film Project", section: "rivka" },
  { id: "PU0pLAQd0So", title: "Rivka — En famille", duration: "21 min", source: "Jesus Film Project", section: "rivka" },
  { id: "jK_7CzwuQyY", title: "Rivka — Le vent et les puits", duration: "24 min", source: "Jesus Film Project", section: "rivka" },
  { id: "QXrn1ASn8DM", title: "Rivka — Trouver la paix", duration: "20 min", source: "Jesus Film Project", section: "rivka" },
  { id: "1WIj92H-aURXXCkJmRLSAvGPjxvSURB1X", title: "The Chosen — Épisode 1 : Je t’ai appelé par ton nom", duration: "Épisode complet", source: "Google Drive", section: "chosen1", drive: true },
  { id: "1CFT1p85swjlKI8mg9IvoR6QfzLjoEQm8", title: "The Chosen — Épisode 2 : Shabbat", duration: "Épisode complet", source: "Google Drive", section: "chosen1", drive: true },
  { id: "110qb3Dy4zcFY6-avFJ_2q3v-mu3WSyxA", title: "The Chosen — Épisode 3 : Jésus aime les petits enfants", duration: "Épisode complet", source: "Google Drive", section: "chosen1", drive: true },
  { id: "1kk-Ggh2Utv8kw93PPOfe6RBbEyYoW0TK", title: "The Chosen — Épisode 4 : Le rocher sur lequel il est bâti", duration: "Épisode complet", source: "Google Drive", section: "chosen1", drive: true },
  { id: "1fmqK2n1_YoirjpLs8UyJtnlVeU1CaBeg", title: "The Chosen — Épisode 5 : Le cadeau de mariage", duration: "Épisode complet", source: "Google Drive", section: "chosen1", drive: true },
  { id: "1EZFEg1zFYEFeuhOg3qFY2Io5SwWlGe62", title: "The Chosen — Épisode 6 : Compassion indicible", duration: "Épisode complet", source: "Google Drive", section: "chosen1", drive: true },
  { id: "1ibdqUKnXB_6EO6vD1AgyfuiL2ejPzX5w", title: "The Chosen — Épisode 7 : Invitations", duration: "Épisode complet", source: "Google Drive", section: "chosen1", drive: true },
  { id: "1GH5SKJ5-7yQ4jG3iG-UbOsfpuQXubNxz", title: "The Chosen — Épisode 8 : Je suis celui-là", duration: "Épisode complet", source: "Google Drive", section: "chosen1", drive: true },
];

export const FILM_SECTIONS: FilmSection[] = ["chosen1", "marche", "rivka", "commandments", "ot", "jesus", "nt"];
/** Existing, visually checked thumbnails; covers never change playback order. */
const PLAYLIST_COVER_IDS: Partial<Record<FilmSection, string>> = {
  chosen1: "1CFT1p85swjlKI8mg9IvoR6QfzLjoEQm8",
  marche: "18aQ54MHQZYW4IOW7SNh0UQxXcDep4c-C",
};
export function playlistCover(items: readonly Film[]): Film | undefined {
  const first = items[0];
  if (!first) return undefined;
  return items.find((film) => film.id === PLAYLIST_COVER_IDS[first.section]) ?? first;
}
export const filmThumb = (id: string, drive?: boolean) =>
  drive ? `https://lh3.googleusercontent.com/d/${id}=w640` : `https://i.ytimg.com/vi/${id}/hqdefault.jpg`;
export const filmEmbed = (id: string, drive?: boolean) =>
  drive ? `https://drive.google.com/file/d/${id}/preview` : `https://www.youtube-nocookie.com/embed/${id}?autoplay=1&rel=0&modestbranding=1&playsinline=1`;
