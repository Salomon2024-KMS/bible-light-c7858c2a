import { enqueueActivity } from "./activity-outbox";

export type StudyActivityKind = "commentary" | "dictionary";

const lastSent = new Map<string, number>();

/**
 * Records a commentary or dictionary consultation for signed-in users.
 * Deduplicates rapid repeated events for the same target within 60 seconds.
 */
export async function logStudyActivity(kind: StudyActivityKind, dedupeKey?: string): Promise<void> {
  const key = `${kind}:${dedupeKey ?? "default"}`;
  const now = Date.now();
  if (now - (lastSent.get(key) ?? 0) < 60_000) return;
  try {
    lastSent.set(key, now);
    await enqueueActivity({ kind, delta: 1 });
  } catch {
    // Best-effort analytics; never block reading.
  }
}