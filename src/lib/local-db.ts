import { supabase } from "@/integrations/supabase/client";

/**
 * Local-first personal tables. Signed-in users keep using their cloud rows;
 * without an account everything lives on the device (localStorage) and survives
 * restarts until the app is uninstalled.
 */
export type PTable = "journal_entries" | "prayers" | "memory_verses" | "reading_plans";
type Row = Record<string, unknown> & { id: string; created_at: string };

const K = (t: PTable) => `bible-light.local.${t}`;
const read = (t: PTable): Row[] => {
  try { return JSON.parse(localStorage.getItem(K(t)) ?? "[]"); } catch { return []; }
};
const write = (t: PTable, rows: Row[]) => localStorage.setItem(K(t), JSON.stringify(rows));
const uid = () => (crypto.randomUUID?.() ?? `${Date.now()}-${Math.random().toString(36).slice(2)}`);

const tables: PTable[] = ["journal_entries", "prayers", "memory_verses", "reading_plans"];
const transfers = new Map<string, Promise<void>>();

/** Claim guest rows before networking so a later account never receives them. */
function claim(t: PTable, userId: string) {
  const rows = read(t).map((row) => row["user_id"] ? row : { ...row, user_id: userId });
  write(t, rows);
  return rows.filter((row) => row["user_id"] === userId);
}

async function transfer(t: PTable, userId: string) {
  const key = `${userId}.${t}`;
  const active = transfers.get(key);
  if (active) return active;
  const pending = claim(t, userId);
  const run = async () => {
    for (const row of pending) {
      const { data: session } = await supabase.auth.getSession();
      if (session.session?.user.id !== userId) return;
      const payload: Row = { ...row, user_id: userId };
      // This table has no updated_at column in Cloud.
      if (t === "memory_verses") delete payload["updated_at"];
      const conflict = t === "memory_verses" ? "user_id,book,chapter,verse" : "id";
      const { error } = await (supabase.from(t) as any).upsert(payload, {
        onConflict: conflict, ignoreDuplicates: true,
      });
      if (error) throw error;
      // Only remove the exact snapshot acknowledged by Cloud, not newer local edits.
      write(t, read(t).filter((current) => current.id !== row.id || JSON.stringify(current) !== JSON.stringify(row)));
    }
  };
  const task = run().finally(() => transfers.delete(key));
  transfers.set(key, task);
  return task;
}

export async function syncPersonalData() {
  const { data } = await supabase.auth.getSession();
  const userId = data.session?.user.id;
  if (!userId) return;
  await Promise.all(tables.map((table) => transfer(table, userId)));
}

function sorted<T>(rows: Row[], opts: { eq?: Record<string, unknown>; order: string; asc?: boolean }): T[] {
  const dir = opts.asc ? 1 : -1;
  return rows.filter((r) => Object.entries(opts.eq ?? {}).every(([k, v]) => r[k] === v))
    .sort((a, b) => String(a[opts.order] ?? "").localeCompare(String(b[opts.order] ?? "")) * dir) as unknown as T[];
}

export async function signedIn() {
  const { data } = await supabase.auth.getSession();
  return !!data.session;
}

export async function pList<T>(t: PTable, opts: { eq?: Record<string, unknown>; order: string; asc?: boolean }): Promise<T[]> {
  const { data: auth } = await supabase.auth.getSession();
  const userId = auth.session?.user.id;
  if (userId) {
    try { await transfer(t, userId); } catch { /* Keep unsynced rows visible; retry on next read or reconnection. */ }
    let q = (supabase.from(t) as any).select("*");
    q = q.eq("user_id", userId);
    for (const [k, v] of Object.entries(opts.eq ?? {})) q = q.eq(k, v);
    const { data, error } = await q.order(opts.order, { ascending: !!opts.asc });
    const pending = read(t).filter((row) => row["user_id"] === userId);
    if (error && !pending.length) throw error;
    const merged = new Map<string, Row>((data ?? []).map((row: Row) => [row.id, row]));
    for (const row of pending) merged.set(row.id, row);
    return sorted<T>([...merged.values()], opts);
  }
  return sorted<T>(read(t).filter((row) => !row["user_id"]), opts);
}

export async function pInsert<T = Row>(t: PTable, row: Record<string, unknown>): Promise<T> {
  if (await signedIn()) {
    const { data, error } = await (supabase.from(t) as any).insert(row).select("*").single();
    if (error) throw error;
    return data as T;
  }
  const r = { ...row, id: uid(), created_at: new Date().toISOString(), updated_at: new Date().toISOString() } as Row;
  delete r["user_id"];
  write(t, [r, ...read(t)]);
  return r as unknown as T;
}

export async function pUpdate(t: PTable, id: string, patch: Record<string, unknown>) {
  const { data } = await supabase.auth.getSession();
  const userId = data.session?.user.id;
  if (userId) {
    await transfer(t, userId);
    const { error } = await (supabase.from(t) as any).update(patch).eq("id", id);
    if (error) throw error;
    return;
  }
  write(t, read(t).map((r) => (r.id === id && !r["user_id"] ? { ...r, ...patch, updated_at: new Date().toISOString() } : r)));
}

export async function pDelete(t: PTable, id: string) {
  const { data } = await supabase.auth.getSession();
  const userId = data.session?.user.id;
  if (userId) {
    await transfer(t, userId);
    const { error } = await (supabase.from(t) as any).delete().eq("id", id);
    if (error) throw error;
    return;
  }
  write(t, read(t).filter((r) => r.id !== id || !!r["user_id"]));
}

/** Device-only verse study rows (notes / bookmarks) saved by the Bible reader. */
export function localStudyRows(kind: "notes" | "bookmarks") {
  const out: { id: string; book: number; chapter: number; verse: number; content?: string; text?: string }[] = [];
  for (let i = 0; i < localStorage.length; i++) {
    const k = localStorage.key(i);
    if (!k) continue;
    const m = k.match(/^bible-light\.study\.(\d+)\.(\d+)$/);
    if (!m) continue;
    try {
      const d = JSON.parse(localStorage.getItem(k) ?? "null");
      const book = Number(m[1]), chapter = Number(m[2]);
      if (kind === "notes") for (const [v, c] of Object.entries(d.n ?? {})) out.push({ id: `${k}.${v}`, book, chapter, verse: Number(v), content: String(c) });
      else for (const v of d.b ?? []) out.push({ id: `${k}.${v}`, book, chapter, verse: v });
    } catch { /* skip */ }
  }
  return out.sort((a, b) => a.book - b.book || a.chapter - b.chapter || a.verse - b.verse);
}
