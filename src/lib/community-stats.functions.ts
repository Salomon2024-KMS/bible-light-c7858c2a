import { createServerFn } from "@tanstack/react-start";
import { createClient } from "@supabase/supabase-js";
import type { Database } from "@/integrations/supabase/types";
import { z } from "zod";

export type Period = "day" | "week" | "month" | "year";
const count = z.number().int().nonnegative();
const alias = z.string().regex(/^#[0-9A-F]{6}$/);
export const communitySummarySchema = z.object({
  reading: z.object({ chapters: count, minutes: count, readers: count }).strict(),
  meditation: z.object({
    minutes: count, listeners: count,
    topTracks: z.array(z.object({ id: z.string(), minutes: count }).strict()).max(3),
  }).strict(),
  quiz: z.array(z.object({ name: alias, score: count, levels: count }).strict()).max(10),
  top: z.array(z.object({ name: alias, points: count }).strict()).max(10),
}).strict();

export const getCommunityStats = createServerFn({ method: "GET" })
  .inputValidator((d: unknown) => z.object({ period: z.enum(["day", "week", "month", "year"]) }).parse(d))
  .handler(async ({ data }) => {
    const url = process.env["SUPABASE_URL"];
    const key = process.env["SUPABASE_PUBLISHABLE_KEY"];
    if (!url || !key) throw new Error("Statistics unavailable");
    // Public callers can read only the fixed aggregate projection, never personal rows.
    const publicClient = createClient<Database>(url, key, {
      auth: { persistSession: false, autoRefreshToken: false },
      global: { fetch: (input, init) => {
        const headers = new Headers(init?.headers);
        if (key.startsWith("sb_") && headers.get("Authorization") === `Bearer ${key}`) headers.delete("Authorization");
        headers.set("apikey", key);
        return fetch(input, { ...init, headers });
      } },
    });
    const { data: summary, error } = await publicClient.rpc("community_stats_summary", { period: data.period });
    if (error) throw new Error("Statistics unavailable");
    const parsed = communitySummarySchema.safeParse(summary);
    if (!parsed.success) throw new Error("Statistics unavailable");
    return parsed.data;
  });
