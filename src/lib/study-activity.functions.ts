import { createServerFn } from "@tanstack/react-start";
import { z } from "zod";
import { requireSupabaseAuth } from "@/integrations/supabase/auth-middleware";

const MAX_DAILY_COUNT = 500;

const StudyActivityInput = z.object({
  kind: z.enum(["commentary", "dictionary"]),
  delta: z.number().int().min(1).max(20).default(1),
});

/** Records bounded commentary or dictionary consultations for the signed-in account. */
export const recordStudyActivity = createServerFn({ method: "POST" })
  .middleware([requireSupabaseAuth])
  .inputValidator((d: unknown) => StudyActivityInput.parse(d))
  .handler(async ({ data, context }) => {
    const day = new Date().toISOString().slice(0, 10);
    const { data: existing, error: readErr } = await context.supabase
      .from("study_activity_log")
      .select("id,count")
      .eq("user_id", context.userId)
      .eq("day", day)
      .eq("kind", data.kind)
      .maybeSingle();
    if (readErr) throw new Error(readErr.message);

    if (existing) {
      const nextCount = Math.min(MAX_DAILY_COUNT, existing.count + data.delta);
      if (nextCount === existing.count) return { ok: true, count: existing.count };
      const { error } = await context.supabase
        .from("study_activity_log")
        .update({ count: nextCount, updated_at: new Date().toISOString() })
        .eq("id", existing.id)
        .eq("user_id", context.userId);
      if (error) throw new Error(error.message);
      return { ok: true, count: nextCount };
    }

    const initial = Math.min(MAX_DAILY_COUNT, data.delta);
    const { error } = await context.supabase
      .from("study_activity_log")
      .insert({ user_id: context.userId, day, kind: data.kind, count: initial });
    if (error) throw new Error(error.message);
    return { ok: true, count: initial };
  });