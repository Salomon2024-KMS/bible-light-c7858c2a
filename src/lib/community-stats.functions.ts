import { createServerFn } from "@tanstack/react-start";
import { z } from "zod";

export type Period = "day" | "week" | "month" | "year";
const DAYS: Record<Period, number> = { day: 1, week: 7, month: 30, year: 365 };
/** Public alias, never an email: keeps leaderboards anonymous. */
/** Keeps only valid "part-level" entries (15 parts x 5 levels) with a 0..6 score. */
const quizVals = (d: unknown) => Object.entries((d ?? {}) as Record<string, unknown>)
  .filter(([k, v]) => /^([0-9]|1[0-4])-[0-4]$/.test(k) && typeof v === "number" && Number.isInteger(v) && v >= 0 && v <= 6)
  .map(([, v]) => v as number);
const alias = (id: string) => `#${id.replace(/-/g, "").slice(0, 6).toUpperCase()}`;

export const getCommunityStats = createServerFn({ method: "GET" })
  .inputValidator((d: unknown) => z.object({ period: z.enum(["day", "week", "month", "year"]) }).parse(d))
  .handler(async ({ data }) => {
    const { supabaseAdmin } = await import("@/integrations/supabase/client.server");
    const since = new Date(Date.now() - (DAYS[data.period] - 1) * 86400000).toISOString().slice(0, 10);
    const [reads, meds, quiz] = await Promise.all([
      supabaseAdmin.from("reading_log").select("user_id,book,chapter,seconds").gte("day", since).limit(50000),
      supabaseAdmin.from("meditation_log" as never).select("user_id,track_id,seconds").gte("day", since).limit(50000),
      supabaseAdmin.from("quiz_progress").select("user_id,data,updated_at").limit(5000),
    ]);
    const r = reads.data ?? [];
    const m = ((meds.data ?? []) as unknown) as { user_id: string; track_id: string; seconds: number }[];
    const q = (quiz.data ?? []).filter((x) => x.updated_at.slice(0, 10) >= since);

    const readers = new Map<string, { s: number; ch: number }>();
    // Rows are capped server-side; a chapter only counts when it was actually read for 30 s.
    for (const x of r) { const u = readers.get(x.user_id) ?? { s: 0, ch: 0 }; u.s += Math.min(x.seconds, 1800); if (x.seconds >= 30) u.ch++; readers.set(x.user_id, u); }
    const listeners = new Map<string, number>();
    const tracks = new Map<string, number>();
    for (const x of m) { listeners.set(x.user_id, (listeners.get(x.user_id) ?? 0) + x.seconds); tracks.set(x.track_id, (tracks.get(x.track_id) ?? 0) + x.seconds); }
    const quizRank = q.map((x) => {
      const vals = quizVals(x.data);
      return { name: alias(x.user_id), score: vals.reduce((a, v) => a + v, 0), levels: vals.filter((v) => v >= 5).length };
    }).filter((x) => x.score > 0).sort((a, b) => b.score - a.score).slice(0, 10);

    const users = new Map<string, number>();
    readers.forEach((v, k) => users.set(k, (users.get(k) ?? 0) + Math.round(v.s / 60) + v.ch * 2));
    // Meditation time is self-reported by the device, so it does not earn ranking points.
    for (const x of q) { const s = quizVals(x.data).reduce((a, v) => a + v, 0); users.set(x.user_id, (users.get(x.user_id) ?? 0) + s); }

    return {
      reading: {
        chapters: r.length,
        minutes: Math.round(r.reduce((a, x) => a + x.seconds, 0) / 60),
        readers: readers.size,
      },
      meditation: {
        minutes: Math.round(m.reduce((a, x) => a + x.seconds, 0) / 60),
        listeners: listeners.size,
        topTracks: [...tracks].sort((a, b) => b[1] - a[1]).slice(0, 3).map(([id, s]) => ({ id, minutes: Math.round(s / 60) })),
      },
      quiz: quizRank,
      top: [...users].sort((a, b) => b[1] - a[1]).slice(0, 10).map(([id, pts]) => ({ name: alias(id), points: pts })),
    };
  });
