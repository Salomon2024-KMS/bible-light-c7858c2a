import { describe, expect, it } from "vitest";
import { buildQuizRound, isQuizAnswerCorrect, quizPool, QUIZ_CATEGORIES } from "./quiz-rounds";
import bank from "@/data/mcreveil-quiz.json";
import gospels from "@/data/quiz-gospels.json";
import { HERO_QUESTIONS, TRUE_FALSE_QUESTIONS, type HeroId } from "@/data/bible-games-data";

describe("French-only curated quiz pools", () => {
  it("does not repeat the previous failed round when unseen questions remain", () => {
    const first = buildQuizRound("mcreveil", "jesus", () => 0.42);
    const seen = first.map((q) => q.q);
    const second = buildQuizRound("mcreveil", "jesus", () => 0.42, seen);
    expect(second).toHaveLength(10);
    expect(second.every((q) => !seen.includes(q.q))).toBe(true);
  });
  it("prioritizes remaining unseen questions before reusing a small exhausted pool", () => {
    const pool = quizPool("heroes", "jesus");
    const seen = pool.slice(0, 10).map((q) => q.q);
    const next = buildQuizRound("heroes", "jesus", () => 0.42, seen);
    const unseen = pool.filter((q) => !seen.includes(q.q));
    expect(next.slice(0, unseen.length).map((q) => q.q).sort()).toEqual(unseen.map((q) => q.q).sort());
    expect(new Set(next.map((q) => q.q)).size).toBe(next.length);
  });
  it("reuses least recently seen questions when the pool is exhausted", () => {
    const seen = quizPool("heroes", "jesus").map((q) => q.q);
    const next = buildQuizRound("heroes", "jesus", () => 0.42, seen);
    expect(next.map((q) => q.q)).toEqual(seen.slice(0, 10));
  });
  it("keeps all 450 MC Réveil questions and their answer positions", () => {
    expect(quizPool("mcreveil")).toEqual(bank);
    expect(quizPool("mcreveil")).toHaveLength(450);
  });
  it("uses actual LSG Gospel verses with answers matching their source books", () => {
    expect(quizPool("jesus")).toHaveLength(80);
    quizPool("jesus").forEach((question, i) => {
      const source = gospels[i];
      if (!source) throw new Error("Missing Gospel verse");
      expect(source.book).toBeGreaterThanOrEqual(40);
      expect(source.book).toBeLessThanOrEqual(43);
      expect(question.answers).toEqual(source.books.map((book) => book - 40));
    });
  });
  it("preserves true/false correctness for every assertion", () => {
    quizPool("truefalse").forEach((q, i) => {
      const source = TRUE_FALSE_QUESTIONS[i];
      if (!source) throw new Error("Missing assertion");
      expect(isQuizAnswerCorrect(q, source.isTrue ? 0 : 1)).toBe(true);
      expect(isQuizAnswerCorrect(q, source.isTrue ? 1 : 0)).toBe(false);
    });
  });
  it("preserves hero correctness after option shuffling", () => {
    for (const hero of ["jesus", "moses", "david", "joseph", "samson"] satisfies HeroId[]) {
      const round = buildQuizRound("heroes", hero, () => 0.37);
      expect(round.length).toBeGreaterThan(0);
      for (const q of round) {
        const original = HERO_QUESTIONS.find((item) => item.q === q.q && item.hero === hero);
        if (!original) throw new Error("Missing hero question");
        const answer = q.answers[0];
        if (answer === undefined) throw new Error("Missing answer");
        expect(q.options[answer]).toBe(original.options[original.answer]);
      }
    }
  });
  it("covers 66 chapter counts and 65 next-book questions", () => {
    expect(quizPool("books")).toHaveLength(131);
    expect(quizPool("books")[0]?.options[0]).toBe("50");
    expect(quizPool("books")[36]?.options[0]).toBe("150");
    expect(quizPool("books")[130]?.options[0]).toBe("22");
    for (const q of quizPool("books")) {
      expect(q.answers).toEqual([0]);
      expect(new Set(q.options).size).toBe(q.options.length);
    }
  });
  it("produces 10 playable questions in each allowed category with valid answers", () => {
    for (const category of QUIZ_CATEGORIES) {
      const questions = buildQuizRound(category, "jesus", () => 0.42);
      expect(questions).toHaveLength(10);
      for (const q of questions) {
        expect(q.options.length).toBeGreaterThanOrEqual(2);
        for (const index of q.answers) {
          expect(index).toBeGreaterThanOrEqual(0);
          expect(index).toBeLessThan(q.options.length);
          expect(isQuizAnswerCorrect(q, index)).toBe(true);
        }
        expect(isQuizAnswerCorrect(q, -1)).toBe(false);
      }
    }
  });
});