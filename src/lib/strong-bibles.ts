import type { Translation, Verse } from "@/lib/bible";

/**
 * Translations read chapter by chapter from the Bible Strong service. They stay
 * online-only (publisher copyright): only chapters the reader opened are kept
 * on the device, never a whole Bible.
 */
export type StrongApiTranslation = Translation & {
  online: true;
  /** Version code expected by the remote service. */
  remoteId: string;
  /** Present when the version only carries the New Testament. */
  ntOnly?: true;
};

const SOURCE = "https://bible-strong.app";
const row = (remoteId: string, name: string, language: string, license: string, ntOnly = false): StrongApiTranslation => ({
  id: `bs_${remoteId.toLowerCase()}`,
  remoteId,
  name,
  language,
  license,
  source_url: SOURCE,
  has_strongs: false,
  online: true,
  ...(ntOnly ? { ntOnly: true as const } : {}),
});

export const STRONG_API_TRANSLATIONS: StrongApiTranslation[] = [
  row("NBS", "Nouvelle Bible Segond (NBS)", "fr", "Nouvelle Bible Segond — © Société biblique française, 2002"),
  row("NEG79", "Nouvelle Édition de Genève 1979 (NEG)", "fr", "Nouvelle Édition de Genève — © Société Biblique de Genève, 1979"),
  row("NVS78P", "Segond révisée « à la Colombe » 1978", "fr", "Nouvelle Version Segond révisée (Colombe) — © Société biblique française, 1978"),
  row("NFC", "Nouvelle Français courant (NFC)", "fr", "Nouvelle Français courant — © Société biblique française – Bibli'O, 2019"),
  row("DBR", "Darby révisée", "fr", "Bible Darby révisée — © Bibles et Publications Chrétiennes, Valence"),
  row("BCC1923", "Bible Crampon 1923", "fr", "Domaine public — Bible Crampon, édition de 1923"),
  row("AMP", "Amplified Bible (AMP)", "en", "Amplified® Bible — © The Lockman Foundation, 2015"),
  row("CSB", "Christian Standard Bible (CSB)", "en", "Christian Standard Bible® — © Holman Bible Publishers, 2017"),
  row("EASY", "EasyEnglish Bible", "en", "EasyEnglish Bible — © MissionAssist, 2018"),
  row("ESV", "English Standard Version (ESV)", "en", "ESV® Bible — © Crossway, 2001"),
  row("GW", "GOD'S WORD Translation (GW)", "en", "GOD'S WORD® — © God's Word to the Nations Mission Society, 1995"),
  row("NASB2020", "New American Standard Bible 2020 (NASB)", "en", "NASB® — © The Lockman Foundation, 2020"),
  row("NIV", "New International Version (NIV)", "en", "NIV® — © Biblica, Inc., 1973, 1978, 1984, 2011"),
  row("NKJV", "New King James Version (NKJV)", "en", "NKJV® — © Thomas Nelson, 1982"),
  row("NLT", "New Living Translation (NLT)", "en", "NLT — © Tyndale House Foundation, 1996, 2004, 2015"),
  row("TLV", "Tree of Life Version (TLV)", "en", "Tree of Life Version — © Messianic Jewish Family Bible Society, 2015"),
  row("DEL", "Delitzsch (hébreu, AT + NT)", "he", "Domaine public — Nouveau Testament hébreu de Franz Delitzsch"),
  row("TR1624", "Textus Receptus 1624 — Elzevir (grec, NT)", "grc", "Domaine public — Textus Receptus (Elzevir, 1624)", true),
  row("TR1894", "Textus Receptus 1894 — Scrivener (grec, NT)", "grc", "Domaine public — Textus Receptus (Scrivener, 1894)", true),
];

const BY_ID = new Map(STRONG_API_TRANSLATIONS.map((t) => [t.id, t]));
export const isStrongApiTranslation = (id: string): boolean => BY_ID.has(id);
export const getStrongApiTranslation = (id: string): StrongApiTranslation | undefined => BY_ID.get(id);
export const isStrongApiNtOnly = (id: string): boolean => BY_ID.get(id)?.ntOnly === true;

/** Reads the service's chapter payload; unknown shapes yield no verse instead of broken text. */
export function parseStrongApiChapter(payload: unknown, book: number, chapter: number): Verse[] {
  const list = (payload as { verses?: unknown } | null)?.verses;
  if (!Array.isArray(list)) return [];
  const out: Verse[] = [];
  for (const raw of list) {
    const item = raw as { number?: unknown; text?: unknown } | null;
    if (!item || typeof item.number !== "number" || typeof item.text !== "string") continue;
    const text = item.text.replace(/\s+/g, " ").trim();
    if (text) out.push({ book, chapter, verse: item.number, text });
  }
  return out.sort((a, b) => a.verse - b.verse);
}
