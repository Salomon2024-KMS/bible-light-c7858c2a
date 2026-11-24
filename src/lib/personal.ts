import { supabase } from "@/integrations/supabase/client";

/* ---------- Reading log (stats) ---------- */
type PendingRead = { day: string; book: number; chapter: number; seconds: number };
const PENDING_KEY = "bible-light.pending-reads";

const readPending = (): PendingRead[] => {
  try { return JSON.parse(localStorage.getItem(PENDING_KEY) || "[]"); } catch { return []; }
};

/** Merge a reading into a pending list (same day/book/chapter adds seconds). */
export function mergePending(list: PendingRead[], r: PendingRead): PendingRead[] {
  const i = list.findIndex((x) => x.day === r.day && x.book === r.book && x.chapter === r.chapter);
  if (i < 0) return [...list, r];
  const copy = list.slice();
  const cur = copy[i]!;
  copy[i] = { ...cur, seconds: cur.seconds + r.seconds };
  return copy;
}

async function sendReading(r: PendingRead) {
  const { data, error } = await supabase.from("reading_log").select("id,seconds").match({ day: r.day, book: r.book, chapter: r.chapter }).maybeSingle();
  if (error) throw error;
  const res = data
    ? await supabase.from("reading_log").update({ seconds: data.seconds + r.seconds }).eq("id", data.id)
    : await supabase.from("reading_log").insert(r);
  if (res.error) throw res.error;
}

/** Records reading time; kept on the device while offline or signed out, sent when connection returns. */
export async function logReading(book: number, chapter: number, seconds: number) {
  const day = new Date().toISOString().slice(0, 10);
  localStorage.setItem(PENDING_KEY, JSON.stringify(mergePending(readPending(), { day, book, chapter, seconds })));
  await flushPendingReads();
}

let flushing = false;
/** Sends readings stored on the device to the account (online + signed in only). */
export async function flushPendingReads() {
  if (flushing || typeof navigator === "undefined" || !navigator.onLine) return;
  const { data: s } = await supabase.auth.getSession();
  if (!s.session) return;
  flushing = true;
  try {
    let next = readPending()[0];
    while (next) {
      const sent: PendingRead = next;
      await sendReading(sent);
      const rest = readPending().filter((x) => !(x.day === sent.day && x.book === sent.book && x.chapter === sent.chapter && x.seconds === sent.seconds));
      localStorage.setItem(PENDING_KEY, JSON.stringify(rest));
      next = rest[0];
    }
  } catch { /* kept for next retry */ } finally { flushing = false; }
}

export function streak(days: string[]) {
  const set = new Set(days);
  const d = new Date();
  const key = (x: Date) => x.toISOString().slice(0, 10);
  if (!set.has(key(d))) d.setUTCDate(d.getUTCDate() - 1);
  let n = 0;
  while (set.has(key(d))) {
    n++;
    d.setUTCDate(d.getUTCDate() - 1);
  }
  return n;
}

/* ---------- Memorisation (SM-2 spaced repetition) ---------- */
export type MemoryVerse = {
  id: string; book: number; chapter: number; verse: number; translation_id: string; text: string;
  stage: number; ease: number; interval_days: number; reps: number; due_at: string;
};
export const MEMORY_STAGES = 4; // 0 read, 1 missing words, 2 complete, 3 recite

export async function addMemoryVerse(v: { book: number; chapter: number; verse: number; translation_id: string; text: string }) {
  const { signedIn, pInsert, pList } = await import("@/lib/local-db");
  if (!(await signedIn())) {
    const all = await pList<MemoryVerse>("memory_verses", { order: "due_at" });
    if (all.some((m) => m.book === v.book && m.chapter === v.chapter && m.verse === v.verse)) return;
    await pInsert("memory_verses", { ...v, stage: 0, ease: 2.5, interval_days: 0, reps: 0, due_at: new Date().toISOString() });
    return;
  }
  const { error } = await supabase.from("memory_verses").upsert(v, { onConflict: "user_id,book,chapter,verse", ignoreDuplicates: true });
  if (error) throw error;
}

/** quality: 1 hard, 3 good, 5 easy. */
export function schedule(m: MemoryVerse, quality: 1 | 3 | 5) {
  let { ease, interval_days: interval, reps, stage } = m;
  if (quality < 3) {
    reps = 0;
    interval = 0;
  } else {
    reps += 1;
    interval = reps === 1 ? 1 : reps === 2 ? 3 : Math.round(interval * ease);
    if (stage < MEMORY_STAGES) stage += 1;
  }
  ease = Math.max(1.3, ease + (0.1 - (5 - quality) * (0.08 + (5 - quality) * 0.02)));
  const due = new Date(Date.now() + interval * 86400000 + (quality < 3 ? 10 * 60000 : 0));
  return { ease, interval_days: interval, reps, stage, due_at: due.toISOString() };
}

export const normWords = (s: string) =>
  s.normalize("NFD").replace(/[\u0300-\u036f]/g, "").toLowerCase().replace(/[^\p{L}\p{N}\s]/gu, " ").split(/\s+/).filter(Boolean);

export function similarity(a: string, b: string) {
  const A = normWords(a);
  const B = normWords(b);
  if (!A.length) return 0;
  let hit = 0;
  const pool = [...B];
  for (const w of A) {
    const i = pool.indexOf(w);
    if (i >= 0) {
      hit++;
      pool.splice(i, 1);
    }
  }
  return hit / Math.max(A.length, B.length);
}

/** Turn a spoken query ("Jean 3 verset 16") into a reference string ("Jean 3:16"). */
export function normalizeSpoken(s: string) {
  return s
    .trim()
    .replace(/\b(chapitre|chapter|cap[ií]tulo)\s*/gi, "")
    .replace(/(\d+)\s*(versets?|verses?|vers[ií]culos?|v\.)\s*(\d+)/gi, "$1:$3")
    .replace(/[.?!]$/, "");
}
