import {
  GUESS_VERSE_BANK,
  HERO_QUESTIONS,
  TRUE_FALSE_QUESTIONS,
  type HeroId,
} from "@/data/bible-games-data";
import { stripTags } from "./bible";

export type GameMode = "mcq" | "truefalse" | "guessverse" | "heroes" | "chapter";

export interface GameQuestion {
  id: string;
  kind: "mcq" | "truefalse" | "guessverse";
  prompt: string;
  verseBefore?: string;
  verseAfter?: string;
  options: string[];
  answer: number;
  answers?: number[];
  ref?: string;
  explanation?: string;
}

export interface GameStats {
  totalPoints: number;
  gamesPlayed: number;
  bestStreak: number;
  bestByMode: Record<string, number>;
}

export interface GameLevel {
  level: number;
  title: string;
  nextAt: number | null;
}

const STORAGE_KEY = "bible-light.games-stats-v1";

const LEVELS: { min: number; title: string }[] = [
  { min: 0, title: "Disciple curieux" },
  { min: 150, title: "Explorateur biblique" },
  { min: 450, title: "Témoin fidèle" },
  { min: 900, title: "Sentinelle de la Parole" },
  { min: 1600, title: "Scribe érudit" },
];

export function shuffleList<T>(items: readonly T[], rng = Math.random): T[] {
  const arr = [...items];
  for (let i = arr.length - 1; i > 0; i--) {
    const j = Math.floor(rng() * (i + 1));
    const tmp = arr[i]!;
    arr[i] = arr[j]!;
    arr[j] = tmp;
  }
  return arr;
}

export function isAnswerCorrect(q: GameQuestion, selectedIndex: number): boolean {
  return q.answers ? q.answers.includes(selectedIndex) : selectedIndex === q.answer;
}

export function computeRoundPoints(score: number, bestStreak: number): number {
  if (score <= 0) return 0;
  return score * 10 + Math.max(0, bestStreak - 1) * 5;
}

export function getPlayerLevel(totalPoints: number): GameLevel {
  let idx = 0;
  for (let i = 0; i < LEVELS.length; i++) {
    if (totalPoints >= LEVELS[i]!.min) idx = i;
  }
  const current = LEVELS[idx]!;
  const next = LEVELS[idx + 1] ?? null;
  return { level: idx + 1, title: current.title, nextAt: next ? next.min : null };
}

export function buildTrueFalseRound(count = 10, rng = Math.random): GameQuestion[] {
  return shuffleList(TRUE_FALSE_QUESTIONS, rng)
    .slice(0, count)
    .map((item) => ({
      id: item.id,
      kind: "truefalse",
      prompt: item.statement,
      options: ["Vrai", "Faux"],
      answer: item.isTrue ? 0 : 1,
      ref: item.ref,
      explanation: item.explanation,
    }));
}

export function buildGuessVerseRound(count = 10, rng = Math.random): GameQuestion[] {
  return shuffleList(GUESS_VERSE_BANK, rng)
    .slice(0, count)
    .map((item) => {
      const options = shuffleList([item.missing, ...item.distractors], rng);
      return {
        id: item.id,
        kind: "guessverse",
        prompt: `Complétez ce verset (${item.ref})`,
        verseBefore: item.before,
        verseAfter: item.after,
        options,
        answer: options.indexOf(item.missing),
        ref: item.ref,
        explanation: `${item.before} ${item.missing}${item.after}`,
      };
    });
}

export function buildHeroRound(hero: HeroId, count = 10, rng = Math.random): GameQuestion[] {
  const pool = HERO_QUESTIONS.filter((q) => q.hero === hero);
  return shuffleList(pool, rng)
    .slice(0, count)
    .map((item) => {
      const correctText = item.options[item.answer]!;
      const shuffled = shuffleList(item.options, rng);
      return {
        id: item.id,
        kind: "mcq",
        prompt: item.q,
        options: shuffled,
        answer: shuffled.indexOf(correctText),
        ref: item.ref,
        explanation: item.explanation,
      };
    });
}

const STOP_WORDS = new Set([
  "dans", "pour", "avec", "sans", "mais", "donc", "vous", "nous", "leur", "leurs",
  "cette", "celui", "celle", "ceux", "elles", "sont", "était", "étaient", "comme",
  "quand", "alors", "aussi", "tout", "tous", "toute", "toutes", "plus", "même",
  "après", "avant", "entre", "contre", "sous", "vers", "chez", "être", "avoir",
]);

export function buildChapterGuessRound(
  verses: { verse: number; text: string }[],
  bookName: string,
  chapter: number,
  count = 8,
  rng = Math.random,
): GameQuestion[] {
  const cleaned = verses.map((v) => ({ verse: v.verse, text: stripTags(v.text).trim() }));
  const vocab = Array.from(
    new Set(
      cleaned.flatMap((v) =>
        (v.text.match(/[A-Za-zÀ-ÖØ-öø-ÿ'-]{5,}/g) ?? []).filter(
          (w) => !STOP_WORDS.has(w.toLowerCase()),
        ),
      ),
    ),
  );
  if (vocab.length < 4) return [];

  const candidates = shuffleList(cleaned, rng);
  const questions: GameQuestion[] = [];

  for (const v of candidates) {
    if (questions.length >= count) break;
    const words = (v.text.match(/[A-Za-zÀ-ÖØ-öø-ÿ'-]{5,}/g) ?? []).filter(
      (w) => !STOP_WORDS.has(w.toLowerCase()),
    );
    if (words.length === 0) continue;
    const target = words[Math.floor(rng() * words.length)]!;
    const idx = v.text.indexOf(target);
    if (idx < 0) continue;

    const distractors = shuffleList(
      vocab.filter((w) => w.toLowerCase() !== target.toLowerCase()),
      rng,
    ).slice(0, 3);
    if (distractors.length < 3) continue;

    const options = shuffleList([target, ...distractors], rng);
    const ref = `${bookName} ${chapter}:${v.verse}`;
    questions.push({
      id: `ch-${chapter}-${v.verse}`,
      kind: "guessverse",
      prompt: `Complétez ${ref}`,
      verseBefore: v.text.slice(0, idx).trimEnd(),
      verseAfter: v.text.slice(idx + target.length),
      options,
      answer: options.indexOf(target),
      ref,
      explanation: v.text,
    });
  }
  return questions;
}

export function loadGameStats(): GameStats {
  if (typeof localStorage === "undefined") {
    return { totalPoints: 0, gamesPlayed: 0, bestStreak: 0, bestByMode: {} };
  }
  try {
    const raw = JSON.parse(localStorage.getItem(STORAGE_KEY) ?? "null") as Partial<GameStats> | null;
    if (!raw || typeof raw !== "object") {
      return { totalPoints: 0, gamesPlayed: 0, bestStreak: 0, bestByMode: {} };
    }
    return {
      totalPoints: Number(raw.totalPoints) || 0,
      gamesPlayed: Number(raw.gamesPlayed) || 0,
      bestStreak: Number(raw.bestStreak) || 0,
      bestByMode: raw.bestByMode && typeof raw.bestByMode === "object" ? raw.bestByMode : {},
    };
  } catch {
    return { totalPoints: 0, gamesPlayed: 0, bestStreak: 0, bestByMode: {} };
  }
}

export function saveGameResult(
  modeKey: string,
  score: number,
  bestStreak: number,
): { stats: GameStats; pointsEarned: number; isNewRecord: boolean } {
  const prev = loadGameStats();
  const pointsEarned = computeRoundPoints(score, bestStreak);
  const prevBest = prev.bestByMode[modeKey] ?? 0;
  const isNewRecord = score > prevBest && score > 0;
  const stats: GameStats = {
    totalPoints: prev.totalPoints + pointsEarned,
    gamesPlayed: prev.gamesPlayed + 1,
    bestStreak: Math.max(prev.bestStreak, bestStreak),
    bestByMode: { ...prev.bestByMode, [modeKey]: Math.max(prevBest, score) },
  };
  if (typeof localStorage !== "undefined") {
    try {
      localStorage.setItem(STORAGE_KEY, JSON.stringify(stats));
    } catch { /* ignore quota errors */ }
  }
  return { stats, pointsEarned, isNewRecord };
}