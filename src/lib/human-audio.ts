/**
 * Human-voice Bible audio URL resolver and dual-audio mixing helpers.
 * Serves verified free MP3 chapter recordings immediately, and is ready to
 * plug in Faith Comes By Hearing / Bible Brain streams once a key is added.
 */

const WORDPROJECT_AUDIO_BASE = "https://www.wordproaudio.net/bibles/app/audio";

/** Language code -> Wordproject public human-voice catalog ID (66 books). */
export const HUMAN_AUDIO_LANG_IDS: Record<string, number> = {
  en: 1,
  pt: 2,
  sw: 5,
  es: 6,
  fr: 7,
  de: 9,
  ar: 16,
};

export const DEFAULT_VOICE_VOLUME = 1;
export const DEFAULT_MUSIC_DUCK_VOLUME = 0.25;
export const MUSIC_DUCK_THRESHOLD = 0.35;

export function normalizeAudioLang(lang: string): string {
  return lang.trim().toLowerCase().split(/[-_]/)[0] ?? "";
}

export function hasHumanAudio(lang: string): boolean {
  const code = normalizeAudioLang(lang);
  return code in HUMAN_AUDIO_LANG_IDS;
}

/** Returns the MP3 URL for a Bible chapter, or null if unsupported or out of range. */
export function getHumanAudioUrl(lang: string, book: number, chapter: number): string | null {
  if (!Number.isInteger(book) || book < 1 || book > 66) return null;
  if (!Number.isInteger(chapter) || chapter < 1 || chapter > 150) return null;
  const langId = HUMAN_AUDIO_LANG_IDS[normalizeAudioLang(lang)];
  if (!langId) return null;
  return `${WORDPROJECT_AUDIO_BASE}/${langId}/${book}/${chapter}.mp3`;
}

/** Clamps an audio volume value safely to [0, 1]. */
export function clampAudioVolume(value: number): number {
  if (!Number.isFinite(value)) return DEFAULT_VOICE_VOLUME;
  return Math.min(1, Math.max(0, value));
}

/** Softens background music on initial dual-playback start so the human voice stays clear. */
export function computeBackgroundMusicVolume(currentVolume: number, voiceActive: boolean): number {
  const safe = clampAudioVolume(currentVolume);
  if (voiceActive && safe > MUSIC_DUCK_THRESHOLD) return DEFAULT_MUSIC_DUCK_VOLUME;
  return safe;
}

/** Formats seconds as m:ss (or h:mm:ss when >= 1 hour). */
export function formatAudioTime(seconds: number): string {
  if (!Number.isFinite(seconds) || seconds < 0) return "0:00";
  const total = Math.floor(seconds);
  const h = Math.floor(total / 3600);
  const m = Math.floor((total % 3600) / 60);
  const s = total % 60;
  const pad = (n: number) => String(n).padStart(2, "0");
  return h > 0 ? `${h}:${pad(m)}:${pad(s)}` : `${m}:${pad(s)}`;
}