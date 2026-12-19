import mylesPortrait from "@/assets/preaching/myles-munroe.jpeg.asset.json";
import jacquesPortrait from "@/assets/preaching/jacques-amessan.jpeg.asset.json";
import athomsPortrait from "@/assets/preaching/athoms-mbuma.jpeg.asset.json";
import michaelPortrait from "@/assets/preaching/michael-orokpo.jpeg.asset.json";

/** Owner-confirmed portraits; video playlists are added only from supplied sources. */
export const PREACHERS = [
  { id: "myles-munroe", name: "Myles Munroe", titleKey: "films.preaching.pastor", portrait: mylesPortrait.url, position: "50% 15%" },
  { id: "jacques-amessan", name: "Jacques Amessan", titleKey: "films.preaching.evangelist", portrait: jacquesPortrait.url, position: "50% 0%" },
  { id: "athoms-mbuma", name: "Athom’s Mbuma", titleKey: "films.preaching.doctor", portrait: athomsPortrait.url, position: "50% 0%" },
  { id: "michael-orokpo", name: "Michael Orokpo", titleKey: "films.preaching.apostle", portrait: michaelPortrait.url, position: "50% 8%" },
] as const;

/** Free Bible films (YouTube, or `drive` files from the owner's shared Drive folder) published by their rights holders' official channels (embedded, never re-hosted). */
export type FilmSection = "jesus" | "ot" | "nt" | "kids" | "series" | "chosen1" | "marche" | "commandments" | "rivka" | "verites";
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
  { id: "1rUOOMnPUJeJDCovelZ1NCmt2SLx9N0ta", title: "Chronologie 1 — Deux Bibles, deux âges du monde : 1 200 ans d’écart", duration: "Enseignement", source: "Vérités Bibliques", section: "verites", drive: true },
  { id: "1eNfGZLEytSbe252NqmVmcP-kp81wjfOP", title: "Chronologie 2 — L’heure du Messie : Jésus attendu vers l’an 5 500", duration: "Enseignement", source: "Vérités Bibliques", section: "verites", drive: true },
  { id: "1PQDdxkXxr_Hluxt3mwtYhTBUuUWs26_X", title: "Chronologie 3 — Le calcul : où tombe Jésus avec la Septante, l’hébreu et le calendrier juif", duration: "Enseignement", source: "Vérités Bibliques", section: "verites", drive: true },
  { id: "1PzpjfiBAiZCKv49JkZ80Ljc9KZXLFumZ", title: "Chronologie 4 — A-t-on voulu cacher le Messie ? Les chiffres de la Genèse en procès", duration: "Enseignement", source: "Vérités Bibliques", section: "verites", drive: true },
  { id: "1KV5PkzPGh5GubqT1hOi_6S0pyHfZlq_p", title: "Chronologie 5 — Qui étaient ces scribes ? Akiba, Aquila et la Bible fixée après 70", duration: "Enseignement", source: "Vérités Bibliques", section: "verites", drive: true },
  { id: "1rmg2JyfvobAzjFcvKmQM3u6NEtacukMX", title: "Chronologie 6 — Les années perses disparues : le Seder Olam et les 70 semaines de Daniel", duration: "Enseignement", source: "Vérités Bibliques", section: "verites", drive: true },
  { id: "1B_sQ9CGFO-yQG2Zt2VUGfDRxPZRa1Wja", title: "Chronologie 7 — Les versets qui dérangent : Psaume 22, Ésaïe 53 et Qumrân", duration: "Enseignement", source: "Vérités Bibliques", section: "verites", drive: true },
  { id: "1RAOri-PJySdA-9HdPkvsFXC4kH0q8t1n", title: "Chronologie 8 — Les livres mis de côté : Hénoch, Daniel et la Septante", duration: "Enseignement", source: "Vérités Bibliques", section: "verites", drive: true },
  { id: "1FsRksMmbW_5_6U0Y1KRvqlelHZqPEkPo", title: "Chronologie 9 — Scaliger et Petau : qui a fixé l’âge du monde ?", duration: "Enseignement", source: "Vérités Bibliques", section: "verites", drive: true },
  { id: "1cxFZntGcYInCdr5xxqYT8ugc4_ZdF7mv", title: "Chronologie 10 — Les siècles fantômes", duration: "Enseignement", source: "Vérités Bibliques", section: "verites", drive: true },
  { id: "1ihjpEu876R-dGy8qqVLVFep7ZO-xb7jQ", title: "Chronologie 11 — Notre ligne du temps : de la création à l’an 70", duration: "Enseignement", source: "Vérités Bibliques", section: "verites", drive: true },
  { id: "1hTpKXdSXqZZ4xi1I-DKlDog4Y7n-R3lN", title: "Changer les temps 1 — Notre calendrier ne vient pas de la Bible", duration: "Enseignement", source: "Vérités Bibliques", section: "verites", drive: true },
  { id: "1Hk_5apjn5FxK_ogBSx2wBtLxwjU9PXBJ", title: "Changer les temps 2 — Les quatre jours qu’Hénoch nous reproche d’oublier", duration: "Enseignement", source: "Vérités Bibliques", section: "verites", drive: true },
  { id: "1suaMvPkKgC3urmLqojapbbLKwUvUFVuH", title: "Changer les temps 3 — Le calendrier n’a jamais été neutre", duration: "Enseignement", source: "Vérités Bibliques", section: "verites", drive: true },
  { id: "1SZ7mcX96k18RlKSz9Df9GnWAYFZvL5bq", title: "Changer les temps 4 — 2012, la fin du monde maya", duration: "Enseignement", source: "Vérités Bibliques", section: "verites", drive: true },
  { id: "1GE1Vu9e-CK8pOmPX4lq2z8gmOYLXciV_", title: "Changer les temps 5 — Le calendrier juif d’aujourd’hui est-il celui de Moïse ?", duration: "Enseignement", source: "Vérités Bibliques", section: "verites", drive: true },
  { id: "1dOcYfJhVv8bJPgllAhJx-b3HESpK4bww", title: "Changer les temps 6 — Constantin a-t-il inventé le dimanche ?", duration: "Enseignement", source: "Vérités Bibliques", section: "verites", drive: true },
  { id: "1ARIQm47Yob_1f-i0L5ep6MOZyZxYY14L", title: "Changer les temps 7 — Pourquoi Pâques ne tombe plus à la date des apôtres", duration: "Enseignement", source: "Vérités Bibliques", section: "verites", drive: true },
  { id: "11yoHftjuxBJD0rbj9qjCjS7vra8JHgK0", title: "Changer les temps 8 — Jésus est né avant Jésus-Christ", duration: "Enseignement", source: "Vérités Bibliques", section: "verites", drive: true },
  { id: "1YpFT7UUykBc2z1qFPuxxTNgLC3uaPKdK", title: "Changer les temps 9 — 1582 : dix jours ont disparu", duration: "Enseignement", source: "Vérités Bibliques", section: "verites", drive: true },
  { id: "1gtt5dPxSyP_3Fqx6zeiCHsRN4yCM1XhU", title: "Et si Jésus avait raison 1 — « Cette génération ne passera point »", duration: "Enseignement", source: "Vérités Bibliques", section: "verites", drive: true },
  { id: "1lHtl-ztxyXW3_M8Kg5wIRRQkKvbA4GEt", title: "Et si Jésus avait raison 2 — L’an 70 : le jour où tout a changé", duration: "Enseignement", source: "Vérités Bibliques", section: "verites", drive: true },
  { id: "108X2a9xWYEeYuoXr0R_lnlDaEvkkssGW", title: "Et si Jésus avait raison 3 — Le règne caché : mille ans effacés", duration: "Enseignement", source: "Vérités Bibliques", section: "verites", drive: true },
  { id: "1w02t_hQ-6b7TwgdAh7VrVBnLLfRrfkBk", title: "Et si Jésus avait raison 4 — La réinitialisation : qui a réécrit l’histoire ?", duration: "Enseignement", source: "Vérités Bibliques", section: "verites", drive: true },
  { id: "1ZMfdhcBMiv84wpU2RswGZsOkbCMIxSgq", title: "Matthieu 24 (1) — « Pas pierre sur pierre »", duration: "Enseignement", source: "Vérités Bibliques", section: "verites", drive: true },
  { id: "18Bj8N_RwKnGreVM9ausKDPqJ0dKYwSZC", title: "Matthieu 24 (2) — « Pas encore la fin »", duration: "Enseignement", source: "Vérités Bibliques", section: "verites", drive: true },
  { id: "1PMHnenATuxz2zNr2MS4kdpgdylKztbKK", title: "Matthieu 24 (3) — « Fuyez » : l’abomination de la désolation", duration: "Enseignement", source: "Vérités Bibliques", section: "verites", drive: true },
  { id: "15PGjda9UH49OzsnyaOlh0upuYF_sxatx", title: "Matthieu 24 (4) — « Ne le croyez pas » : l’éclair et les aigles", duration: "Enseignement", source: "Vérités Bibliques", section: "verites", drive: true },
  { id: "12HaVUPqOZtxj0DU855Zf5JamTClj9djp", title: "Matthieu 24 (5) — « Aussitôt » : le soleil s’obscurcira", duration: "Enseignement", source: "Vérités Bibliques", section: "verites", drive: true },
  { id: "1HEDEn-BpcgQ41iXTvfAxz2pr9nyGDI1s", title: "Matthieu 24 (6) — « Cette génération ne passera point »", duration: "Enseignement", source: "Vérités Bibliques", section: "verites", drive: true },
  { id: "1P6OShcGnmRUSycz6Ob14RiQ4pFLEqj1z", title: "Matthieu 24 (7) — « Personne ne sait le jour ni l’heure »", duration: "Enseignement", source: "Vérités Bibliques", section: "verites", drive: true },
  { id: "1HVDXVZPYxBqy1SuSWzpdchBgGKysTdHg", title: "Matthieu 25 (8) — Les dix vierges et les talents", duration: "Enseignement", source: "Vérités Bibliques", section: "verites", drive: true },
  { id: "1lWd_FgwgT9LAWR-pFFTg5b8_PWDl4S8B", title: "Matthieu 25 (9) — Le jugement des nations", duration: "Enseignement", source: "Vérités Bibliques", section: "verites", drive: true },
  { id: "1OLSdZ6K4FRXfrXRyJW3_CEgQ4PFMkzRy", title: "Libres par grâce 1 — Tu n’es plus accusé", duration: "Enseignement", source: "Vérités Bibliques", section: "verites", drive: true },
  { id: "1jb4QcCIZtm4vjO8dZxIZ7UmK819fSaeh", title: "Libres par grâce 2 — Le sacrifice parfait", duration: "Enseignement", source: "Vérités Bibliques", section: "verites", drive: true },
  { id: "1eEYBZG8tK8mXW3By0Xx6Hp_btdCUQJlk", title: "Libres par grâce 3 — Aucune condamnation", duration: "Enseignement", source: "Vérités Bibliques", section: "verites", drive: true },
  { id: "1DI1cJR4YWjLpN7iziXbDmnsQ8CAxsk8Z", title: "Libres par grâce 4 — Les versets qui font peur", duration: "Enseignement", source: "Vérités Bibliques", section: "verites", drive: true },
  { id: "1WZ5zQwclEkniwEq_ZzVUABizLZuaFZ_u", title: "Libres par grâce 5 — L’enfer : ce que la Bible dit vraiment", duration: "Enseignement", source: "Vérités Bibliques", section: "verites", drive: true },
  { id: "1WaQvgqc5-zo0Zp3S0kYlP5SRRYSUNIo-", title: "Libres par grâce 6 — Quand je tombe encore", duration: "Enseignement", source: "Vérités Bibliques", section: "verites", drive: true },
  { id: "12sOSRCkDRR3ByF7sbL4gH5HQvNTCZYk4", title: "Libres par grâce 7 — Scellé et libre (fin)", duration: "Enseignement", source: "Vérités Bibliques", section: "verites", drive: true },
  { id: "1FPw_h-wISAHzQ46LQV5efpMPgp30La8c", title: "Ils le savaient déjà : la Bible de 1560", duration: "Enseignement", source: "Vérités Bibliques", section: "verites", drive: true },
  { id: "1MtuYxV7cV9TDlzKSLYJ4LIfrdgnrHFhA", title: "Comment il te voit", duration: "Enseignement", source: "Vérités Bibliques", section: "verites", drive: true },
];

export const FILM_SECTIONS: FilmSection[] = ["chosen1", "marche", "verites", "rivka", "commandments", "ot", "jesus", "nt"];
/** Existing, visually checked thumbnails; covers never change playback order. */
const PLAYLIST_COVER_IDS: Partial<Record<FilmSection, string>> = {
  chosen1: "1CFT1p85swjlKI8mg9IvoR6QfzLjoEQm8",
  verites: "1rUOOMnPUJeJDCovelZ1NCmt2SLx9N0ta",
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
