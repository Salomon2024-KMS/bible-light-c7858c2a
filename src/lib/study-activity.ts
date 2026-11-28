import { supabase } from "@/integrations/supabase/client";
import { recordStudyActivity } from "@/lib/study-activity.functions";

export type StudyActivityKind = "commentary" | "dictionary";

const lastSent = new Map<string, number>();

/**
 * Records a commentary or dictionary consultation for signed-in users.
 * Deduplicates rapid repeated events for the same target within 60 seconds.
 */
export async function logStudyActivity(kind: StudyActivityKind, dedupeKey?: string): Promise<void> {
  if (typeof navigator !== "undefined" && !navigator.onLine) return;
  const key = `${kind}:${dedupeKey ?? "default"}`;
  const now = Date.now();
  if (now - (lastSent.get(key) ?? 0) < 60_000) return;
  try {
    const { data } = await supabase.auth.getSession();
    if (!data.session) return;
    lastSent.set(key, now);
    await recordStudyActivity({ data: { kind, delta: 1 } });
  } catch {
    // Best-effort analytics; never block reading.
  }
}