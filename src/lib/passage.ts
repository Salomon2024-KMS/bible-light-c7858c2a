/** The share studio accepts at most this many characters of free text. */
export const PASSAGE_IMAGE_MAX = 1200;
const SOURCE_MAX = 200;

/** A passage short enough for a picture: cut on a word, never mid-word. */
export function passageForImage(text: string, max = PASSAGE_IMAGE_MAX) {
  const clean = text.replace(/\s+/g, " ").trim();
  if (clean.length <= max) return clean;
  const cut = clean.slice(0, max - 1);
  const space = cut.lastIndexOf(" ");
  return `${(space > max * 0.6 ? cut.slice(0, space) : cut).trimEnd()}…`;
}

/** Where a passage comes from: book, place in the book, author. */
export function passageSource(parts: { title: string; place?: string | undefined; author?: string | undefined }) {
  const head = [parts.title, parts.place].map((x) => x?.trim()).filter(Boolean).join(" · ");
  const full = parts.author?.trim() ? `${head} — ${parts.author.trim()}` : head;
  return full.length <= SOURCE_MAX ? full : `${full.slice(0, SOURCE_MAX - 1).trimEnd()}…`;
}

/** The text sent to another app: the whole passage, quoted, with its source. */
export function passageQuote(text: string, source: string) {
  const clean = text.trim();
  return source ? `« ${clean} » — ${source}` : `« ${clean} »`;
}
