import { supabase } from "@/integrations/supabase/client";
import { syncActivityEvent } from "./activity-sync.functions";
import { activityEventSchema, claimActivities, type ActivityEvent, type QueuedActivity } from "./activity-policy";

const KEY = "bible-light.activity-outbox-v1";
function readQueue(): QueuedActivity[] {
  try {
    const raw: unknown = JSON.parse(localStorage.getItem(KEY) ?? "[]");
    if (!Array.isArray(raw)) return [];
    return raw.flatMap((value: QueuedActivity) => {
      const { owner, ...event } = value;
      const valid = activityEventSchema.safeParse(event);
      return valid.success && (owner === null || typeof owner === "string") ? [{ ...valid.data, owner }] : [];
    });
  } catch { return []; }
}

export async function enqueueActivity(input: Omit<ActivityEvent, "id" | "day"> & { day?: string }): Promise<void> {
  if (typeof localStorage === "undefined") return;
  try {
    const { data } = await supabase.auth.getSession();
    const event = activityEventSchema.parse({ ...input, id: crypto.randomUUID(), day: input.day ?? new Date().toISOString().slice(0, 10) });
    localStorage.setItem(KEY, JSON.stringify([...readQueue(), { ...event, owner: data.session?.user.id ?? null }]));
    await flushActivityOutbox();
  } catch { /* Reading and listening never depend on analytics availability. */ }
}

let flushing = false;
export async function flushActivityOutbox(): Promise<void> {
  if (flushing || typeof navigator === "undefined" || !navigator.onLine) return;
  flushing = true;
  try {
    const { data } = await supabase.auth.getSession();
    const userId = data.session?.user.id;
    if (!userId) return;
    localStorage.setItem(KEY, JSON.stringify(claimActivities(readQueue(), userId)));
    for (const queued of readQueue().filter((e) => e.owner === userId)) {
      const current = await supabase.auth.getSession();
      if (current.data.session?.user.id !== userId) return;
      const { owner: _owner, ...event } = queued;
      await syncActivityEvent({ data: event });
      localStorage.setItem(KEY, JSON.stringify(readQueue().filter((e) => e.id !== event.id || e.owner !== userId)));
    }
  } catch { /* Keep the original ID and date for idempotent retry. */ }
  finally { flushing = false; }
}