/** Lingala names of the 66 canonical books, indexed by book number - 1. */
export const bookNamesLn = [
  "Ebandeli", "Exode", "Levitike", "Mitángo", "Deteronome", "Yosua", "Basambisi", "Ruta",
  "1 Samwele", "2 Samwele", "1 Bakonzi", "2 Bakonzi", "1 Ntango", "2 Ntango", "Esdrasi", "Nehemia",
  "Estere", "Yobo", "Nzembo", "Masese", "Mosakoli", "Loyembo ya Nzembo", "Yisaya", "Yirimia",
  "Bileli", "Ezekiele", "Danyele", "Oze", "Yoele", "Amosi", "Abdiasi", "Yona",
  "Mishe", "Nahumi", "Abakuki", "Sofonia", "Agai", "Zakari", "Malaki",
  "Matai", "Marko", "Luka", "Yoane", "Misala", "Baloma", "1 Bakolinti", "2 Bakolinti",
  "Bagalatia", "Baefese", "Bafilipi", "Bakolose", "1 Batesaloniki", "2 Batesaloniki",
  "1 Timote", "2 Timote", "Tito", "Filemoni", "Baebele", "Yakobo", "1 Petelo", "2 Petelo",
  "1 Yoane", "2 Yoane", "3 Yoane", "Yuda", "Emoniseli",
];

type NamedBook = { num: number; name_fr: string; name_en: string };

/** Book name for the active UI locale (Lingala, French, otherwise English). */
export function bookLabel(book: NamedBook, locale: string): string {
  if (locale === "ln") return bookNamesLn[book.num - 1] ?? book.name_fr;
  return locale === "fr" ? book.name_fr : book.name_en;
}
