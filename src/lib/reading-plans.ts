import { pDelete, pInsert, pList, pUpdate } from "@/lib/local-db";
import { parseReference, type Book } from "@/lib/bible";

export type PlanDay = { day: number; passages: string; theme: string };
export type ReadingPlan = {
  id: string;
  title: string;
  thread_id: string | null;
  days: PlanDay[];
  completed: number[];
  updated_at: string;
};

const clean = (s: string) => s.replace(/\*\*|__|`/g, "").replace(/\[([^\]]+)\]\([^)]*\)/g, "$1").trim();

/** Extract day rows from a markdown table whose first column holds the day number. */
export function parsePlanTable(md: string): PlanDay[] {
  const out: PlanDay[] = [];
  const seen = new Set<number>();
  for (const line of md.split("\n")) {
    if (!line.trim().startsWith("|")) continue;
    const cells = line.trim().replace(/^\||\|$/g, "").split("|").map(clean);
    const m = cells[0]?.match(/(\d{1,3})/);
    if (!m || cells.length < 2) continue;
    const day = Number(m[1]);
    if (seen.has(day) || !cells[1]) continue;
    seen.add(day);
    out.push({ day, passages: cells[1], theme: cells[2] ?? "" });
  }
  return out.length >= 2 ? out : [];
}

/** First readable reference of a passages cell, for the "resume" link. */
export function firstRef(passages: string, books: Book[] | undefined) {
  if (!books) return null;
  for (const chunk of passages.split(/[;,/]|\bet\b|\band\b/)) {
    const r = parseReference(chunk.replace(/[–—-]\s*\d.*$/, "").trim(), books);
    if (r) return r;
  }
  return null;
}

export const nextDay = (p: ReadingPlan) => p.days.find((d) => !p.completed.includes(d.day)) ?? null;

export async function listPlans(): Promise<ReadingPlan[]> {
  return pList<ReadingPlan>("reading_plans", { order: "updated_at" });
}

export async function savePlan(title: string, threadId: string | null, days: PlanDay[]) {
  const r = await pInsert<{ id: string }>("reading_plans", { title: title.slice(0, 120), thread_id: threadId, days, completed: [] });
  return r.id;
}

export async function setCompleted(id: string, completed: number[]) {
  await pUpdate("reading_plans", id, { completed });
}

export async function deletePlan(id: string) {
  await pDelete("reading_plans", id);
}
