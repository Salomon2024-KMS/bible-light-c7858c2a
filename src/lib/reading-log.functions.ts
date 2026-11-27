import { createServerFn } from "@tanstack/react-start";
import { z } from "zod";
import { requireSupabaseAuth } from "@/integrations/supabase/auth-middleware";

const MAX_CALL_SECONDS = 600;
const MAX_CHAPTER_DAY_SECONDS = 1800;
const MAX_DAILY_SECONDS = 14400;
const MAX_DAILY_CHAPTERS = 60;

const ReadingInput = z.object({
  book: z.number().int().min(1).max(66),
  chapter: z.number().int().min(1).max(150),
  seconds: z.number().int().min(1).max(MAX_CALL_SECONDS),
});

/** Records bounded Bible reading time on the server using the server's UTC date and daily caps. */
export const recordReading = createServerFn({ method: "POST" })
  .middleware([requireSupabaseAuth])
  .inputValidator((d: unknown) => ReadingInput.parse(d))
  .handler(async ({ data, context }) => {
    const { supabaseAdmin } = await import("@/integrations/supabase/client.server");
    const day = new Date().toISOString().slice(0, 10);
    const { data: todayRows, error: readErr } = await supabaseAdmin
      .from("reading_log")
      .select("id,book,chapter,seconds")
      .eq("user_id", context.userId)
      .eq("day", day);
    if (readErr) throw new Error(readErr.message);

    const rows = todayRows ?? [];
    const totalToday = rows.reduce((sum, r) => sum + r.seconds, 0);
    const remainingDaily = Math.max(0, MAX_DAILY_SECONDS - totalToday);
    if (remainingDaily <= 0) return { ok: true, recorded: 0 };

    const existing = rows.find((r) => r.book === data.book && r.chapter === data.chapter);
    if (existing) {
      const allowed = Math.min(data.seconds, remainingDaily, Math.max(0, MAX_CHAPTER_DAY_SECONDS - existing.seconds));
      if (allowed <= 0) return { ok: true, recorded: 0 };
      const { error } = await supabaseAdmin
        .from("reading_log")
        .update({ seconds: existing.seconds + allowed })
        .eq("id", existing.id)
        .eq("user_id", context.userId);
      if (error) throw new Error(error.message);
      return { ok: true, recorded: allowed };
    }

    if (rows.length >= MAX_DAILY_CHAPTERS) return { ok: true, recorded: 0 };
    const allowed = Math.min(data.seconds, remainingDaily, MAX_CHAPTER_DAY_SECONDS);
    const { error } = await supabaseAdmin
      .from("reading_log")
      .insert({ user_id: context.userId, day, book: data.book, chapter: data.chapter, seconds: allowed });
    if (error) throw new Error(error.message);
    return { ok: true, recorded: allowed };
  });