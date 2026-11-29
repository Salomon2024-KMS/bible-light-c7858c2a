import { createServerFn } from "@tanstack/react-start";
import { createClient } from "@supabase/supabase-js";
import type { Database } from "@/integrations/supabase/types";
import { z } from "zod";

export const COMMUNITY_PERIODS = ["day", "week", "month", "quarter", "semester", "year"] as const;
export type Period = (typeof COMMUNITY_PERIODS)[number];

const count = z.number().int().nonnegative();
const alias = z.string().regex(/^#[0-9A-F]{6}$/);
const countLeader = z.object({ name: alias, count }).strict();
const chapterLeader = z.object({ name: alias, chapters: count }).strict();

export const communitySummarySchema = z.object({
  reading: z.object({
    chapters: count,
    verses: count,
    books: count,
    otChapters: count,
    ntChapters: count,
    minutes: count,
    readers: count,
  }).strict(),
  meditation: z.object({
    minutes: count,
    listeners: count,
    topTracks: z.array(z.object({ id: z.string(), minutes: count }).strict()).max(3),
  }).strict(),
  highlightsTotal: count,
  commentariesTotal: count,
  dictionaryTotal: count,
  quiz: z.array(z.object({ name: alias, score: count, levels: count }).strict()).max(100),
  top: z.array(z.object({ name: alias, points: count }).strict()).max(100),
  topReaders: z.array(z.object({
    name: alias,
    chapters: count,
    books: count,
    verses: count,
    minutes: count,
  }).strict()).max(100),
  topOldTestament: z.array(chapterLeader).max(100),
  topNewTestament: z.array(chapterLeader).max(100),
  topMeditation: z.array(z.object({ name: alias, minutes: count }).strict()).max(100),
  topHighlighters: z.array(countLeader).max(100),
  topCommentaries: z.array(countLeader).max(100),
  topDictionary: z.array(countLeader).max(100),
}).strict();

export type CommunitySummary = z.infer<typeof communitySummarySchema>;

export const getCommunityStats = createServerFn({ method: "GET" })
  .inputValidator((d: unknown) => z.object({ period: z.enum(COMMUNITY_PERIODS) }).parse(d))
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
