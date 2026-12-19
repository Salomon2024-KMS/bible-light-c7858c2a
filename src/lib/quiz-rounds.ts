import mcreveil from "@/data/mcreveil-quiz.json";
import books from "@/data/quiz-books.json";
import gospels from "@/data/quiz-gospels.json";
import { HERO_QUESTIONS, TRUE_FALSE_QUESTIONS, type HeroId } from "@/data/bible-games-data";

// Only curated French sources enter this quiz; never fall back to English Cloud rows.
export const QUIZ_CATEGORIES = ["mcreveil", "truefalse", "heroes", "books", "jesus"] as const;
export type QuizCategory = (typeof QUIZ_CATEGORIES)[number];
export type QuizQuestion = {
  q: string;
  options: string[];
  answers: number[];
  explanation?: string;
};

function shuffle<T>(items: readonly T[], rng: () => number): T[] {
  const result = [...items];
  for (let i = result.length - 1; i > 0; i--) {
    const j = Math.floor(rng() * (i + 1));
    const a = result[i];
    const b = result[j];
    if (a === undefined || b === undefined) continue;
    result[i] = b;
    result[j] = a;
  }
  return result;
}

export function quizPool(category: QuizCategory, hero: HeroId = "jesus"): QuizQuestion[] {
  if (category === "mcreveil") return mcreveil;
  if (category === "jesus") {
    const evangelists = books.filter((book) => book.num >= 40 && book.num <= 43);
    return gospels.map((item) => ({
      q: `Dans quel évangile lit-on : « ${item.text} » ?`,
      options: evangelists.map((book) => book.name_fr),
      answers: item.books.map((book) => evangelists.findIndex((b) => b.num === book)),
      explanation: `${evangelists.find((b) => b.num === item.book)?.name_fr ?? ""} ${item.chapter}:${item.verse} — Louis Segond 1910`,
    }));
  }
  if (category === "truefalse") {
    return TRUE_FALSE_QUESTIONS.map((item) => ({
      q: item.statement, options: ["Vrai", "Faux"], answers: [item.isTrue ? 0 : 1],
      explanation: `${item.ref} — ${item.explanation}`,
    }));
  }
  if (category === "heroes") {
    return HERO_QUESTIONS.filter((item) => item.hero === hero).map((item) => ({
      q: item.q, options: [...item.options], answers: [item.answer],
      explanation: `${item.ref} — ${item.explanation}`,
    }));
  }
  return books.flatMap((book): QuizQuestion[] => {
    const options = Array.from(new Set([book.chapters, book.chapters + 1, book.chapters + 3, Math.max(1, book.chapters - 2)])).map(String);
    const chapters = { q: `Combien de chapitres compte ${book.name_fr} ?`, options, answers: [0] };
    const next = books.find((b) => b.num === book.num + 1);
    if (!next) return [chapters];
    const names = [next, ...books.filter((b) => b.num !== next.num && b.num !== book.num).slice(0, 3)].map((b) => b.name_fr);
    return [chapters, { q: `Quel livre vient après ${book.name_fr} ?`, options: names, answers: [0] }];
  });
}

export function buildQuizRound(category: QuizCategory, hero: HeroId = "jesus", rng = Math.random, seen: readonly string[] = []): QuizQuestion[] {
  const pool = quizPool(category, hero);
  const history = new Map(seen.map((text, index) => [text, index]));
  const fresh = shuffle(pool.filter((item) => !history.has(item.q)), rng);
  // Small pools must eventually reuse questions: prefer the least recently seen,
  // but always exhaust unseen questions first and never duplicate within a round.
  const previous = pool.filter((item) => history.has(item.q)).sort((a, b) => (history.get(a.q) ?? 0) - (history.get(b.q) ?? 0));
  return [...fresh, ...previous].slice(0, 10).map((item) => {
    // Keep MC Réveil untouched, including the position of “Aucune bonne réponse”.
    if (category === "mcreveil" || category === "truefalse") return item;
    const indices = shuffle(item.options.map((_, i) => i), rng);
    return { ...item, options: indices.map((i) => item.options[i] ?? ""), answers: item.answers.map((i) => indices.indexOf(i)) };
  });
}

export function isQuizAnswerCorrect(question: QuizQuestion, choice: number): boolean {
  return question.answers.includes(choice);
}
// Stage progression: every quiz is a fixed ladder of stages; a stage opens only
// once the previous one is passed, so progress means the same thing on each visit.
export const STAGE_PASS_RATIO = 0.7;
export type StageProgress = Record<string, number[]>; // track key -> best score per stage

export const stageSize = (category: QuizCategory): number => (category === "heroes" ? 6 : 10);
export const stageTrackKey = (category: QuizCategory, hero: HeroId = "jesus"): string =>
  category === "heroes" ? `${category}:${hero}` : category;
export const stagePassMark = (total: number): number => Math.ceil(total * STAGE_PASS_RATIO);
export const isStagePassed = (score: number, total: number): boolean => total > 0 && score >= stagePassMark(total);

export function quizStageCount(category: QuizCategory, hero: HeroId = "jesus"): number {
  return Math.max(1, Math.floor(quizPool(category, hero).length / stageSize(category)));
}

/** Questions of one stage in source order; the last stage absorbs the remainder. */
export function quizStageQuestions(category: QuizCategory, hero: HeroId, stage: number): QuizQuestion[] {
  const pool = quizPool(category, hero);
  const size = stageSize(category);
  const count = quizStageCount(category, hero);
  if (stage < 0 || stage >= count) return [];
  return pool.slice(stage * size, stage === count - 1 ? pool.length : (stage + 1) * size);
}

export function buildQuizStage(category: QuizCategory, hero: HeroId, stage: number, rng = Math.random): QuizQuestion[] {
  return shuffle(quizStageQuestions(category, hero, stage), rng).map((item) => {
    // Keep MC Réveil untouched, including the position of “Aucune bonne réponse”.
    if (category === "mcreveil" || category === "truefalse") return item;
    const indices = shuffle(item.options.map((_, i) => i), rng);
    return { ...item, options: indices.map((i) => item.options[i] ?? ""), answers: item.answers.map((i) => indices.indexOf(i)) };
  });
}

export function stageBest(progress: StageProgress, category: QuizCategory, hero: HeroId, stage: number): number {
  return progress[stageTrackKey(category, hero)]?.[stage] ?? 0;
}
export function stageCleared(progress: StageProgress, category: QuizCategory, hero: HeroId, stage: number): boolean {
  return isStagePassed(stageBest(progress, category, hero, stage), quizStageQuestions(category, hero, stage).length);
}
export function stageUnlocked(progress: StageProgress, category: QuizCategory, hero: HeroId, stage: number): boolean {
  return stage === 0 || stageCleared(progress, category, hero, stage - 1);
}
export function recordStageScore(progress: StageProgress, category: QuizCategory, hero: HeroId, stage: number, score: number): StageProgress {
  const key = stageTrackKey(category, hero);
  const best = [...(progress[key] ?? [])];
  for (let i = 0; i <= stage; i++) best[i] = best[i] ?? 0;
  best[stage] = Math.max(best[stage] ?? 0, score);
  return { ...progress, [key]: best };
}
