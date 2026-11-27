import { createServerFn } from "@tanstack/react-start";
import { z } from "zod";
import { requireSupabaseAuth } from "@/integrations/supabase/auth-middleware";
import quizBank from "@/data/mcreveil-quiz.json";
import { LEVEL_SIZE, isPass, key, passed, unlocked, type Progress } from "./academy";

type BankItem = { q: string; options: string[]; answers: number[]; part: number; level: number };
const BANK = quizBank as BankItem[];

const AttemptInput = z.object({
  part: z.number().int().min(0).max(14),
  level: z.number().int().min(0).max(4),
  rescue: z.boolean().default(false),
  answers: z.array(z.object({ q: z.string().min(1).max(600), pick: z.number().int().min(-1).max(20) })).min(1).max(12),
});

/** Grades a quiz attempt on the server against the authoritative question bank and updates quiz_progress. */
export const submitQuizAttempt = createServerFn({ method: "POST" })
  .middleware([requireSupabaseAuth])
  .inputValidator((d: unknown) => AttemptInput.parse(d))
  .handler(async ({ data, context }) => {
    const { supabaseAdmin } = await import("@/integrations/supabase/client.server");
    const { data: row } = await supabaseAdmin
      .from("quiz_progress")
      .select("data")
      .eq("user_id", context.userId)
      .maybeSingle();
    const current = ((row?.data ?? {}) as Progress);
    if (!unlocked(current, data.part, data.level)) {
      throw new Error("Level locked");
    }

    const pool = data.rescue
      ? BANK.filter((item) => item.part === data.part && item.level !== data.level)
      : BANK.filter((item) => item.part === data.part && item.level === data.level);
    const byQuestion = new Map(pool.map((item) => [item.q, item]));

    const expectedCount = data.rescue ? 2 : pool.length;
    if (expectedCount === 0 || data.answers.length !== expectedCount) {
      throw new Error("Invalid attempt length");
    }

    const seen = new Set<string>();
    let score = 0;
    for (const ans of data.answers) {
      if (seen.has(ans.q)) throw new Error("Duplicate question");
      seen.add(ans.q);
      const item = byQuestion.get(ans.q);
      if (!item) throw new Error("Question not in pool");
      if (item.answers.includes(ans.pick)) score++;
    }

    const ok = data.rescue ? score === expectedCount : isPass(score, expectedCount);
    const k = key(data.part, data.level);
    const prev = current[k] ?? 0;
    let nextScore = prev;
    if (ok && !passed(current, data.part, data.level)) {
      nextScore = Math.max(prev, data.rescue ? Math.ceil(LEVEL_SIZE * 0.7) : Math.min(score, LEVEL_SIZE));
    } else if (!data.rescue && score > prev) {
      nextScore = Math.min(score, LEVEL_SIZE);
    }

    const next: Progress = nextScore !== prev ? { ...current, [k]: nextScore } : current;
    if (nextScore !== prev) {
      await supabaseAdmin.from("quiz_progress").upsert({
        user_id: context.userId,
        data: next,
        updated_at: new Date().toISOString(),
      });
    }
    return { progress: next, score, total: expectedCount, passed: ok };
  });