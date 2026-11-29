import { z } from "zod";

export const activityEventSchema = z.object({
  id: z.string().uuid(),
  day: z.string().regex(/^\d{4}-\d{2}-\d{2}$/),
  kind: z.enum(["reading", "meditation", "commentary", "dictionary"]),
  book: z.number().int().min(1).max(66).optional(),
  chapter: z.number().int().min(1).max(150).optional(),
  seconds: z.number().int().min(1).max(600).optional(),
  trackId: z.string().min(1).max(100).optional(),
  delta: z.number().int().min(1).max(20).optional(),
}).strict().superRefine((e, ctx) => {
  if (e.kind === "reading" && (e.book === undefined || e.chapter === undefined || e.seconds === undefined))
    ctx.addIssue({ code: "custom", message: "Reading requires chapter and duration" });
  if (e.kind === "meditation" && (!e.trackId || e.seconds === undefined))
    ctx.addIssue({ code: "custom", message: "Listening requires track and duration" });
  if ((e.kind === "commentary" || e.kind === "dictionary") && e.delta === undefined)
    ctx.addIssue({ code: "custom", message: "Consultation requires count" });
});

export type ActivityEvent = z.infer<typeof activityEventSchema>;
export type QueuedActivity = ActivityEvent & { owner: string | null };

/** A score relative to the most active person, not a percentage of app features used. */
export function activityPercentage(points: number, leaderPoints: number): number {
  if (leaderPoints <= 0 || points <= 0) return 0;
  return Math.min(100, Math.round(points * 100 / leaderPoints));
}

export function claimActivities(events: QueuedActivity[], userId: string): QueuedActivity[] {
  return events.map((e) => e.owner === null ? { ...e, owner: userId } : e);
}