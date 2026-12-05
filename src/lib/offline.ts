import { supabase } from "@/integrations/supabase/client";
import type { Translation, Verse } from "@/lib/bible";
import { isEmbeddedTranslation } from "@/lib/embedded-bibles";

/**
 * Offline storage for downloaded Bible books (IndexedDB, key `${tr}.${book}.${chapter}`).
 * Only translations whose licence allows redistribution can be downloaded (see `canDownload`).
 */
const DB = "bible-light-offline";
const STORE = "chapters";
const INDEX_KEY = "bible-light.offline-index";
const ONLINE_CACHED_KEY = "bible-light.online-cached-v1";
const KV = "data";

function open(): Promise<IDBDatabase> {
  return new Promise((res, rej) => {
    const r = indexedDB.open(DB, 2);
    r.onupgradeneeded = () => {
      if (!r.result.objectStoreNames.contains(STORE)) r.result.createObjectStore(STORE);
      if (!r.result.objectStoreNames.contains(KV)) r.result.createObjectStore(KV);
    };
    r.onsuccess = () => res(r.result);
    r.onerror = () => rej(r.error);
  });
}

export async function getOfflineChapter(tr: string, b: number, c: number): Promise<Verse[] | null> {
  if (typeof indexedDB === "undefined") return null;
  const db = await open();
  return new Promise((res) => {
    const req = db.transaction(STORE).objectStore(STORE).get(`${tr}.${b}.${c}`);
    req.onsuccess = () => res((req.result as Verse[]) ?? null);
    req.onerror = () => res(null);
  });
}

export async function saveOfflineChapter(tr: string, b: number, c: number, verses: Verse[]): Promise<void> {
  if (typeof indexedDB === "undefined") return;
  const db = await open();
  await new Promise<void>((res, rej) => {
    const tx = db.transaction(STORE, "readwrite");
    tx.objectStore(STORE).put(verses, `${tr}.${b}.${c}`);
    tx.oncomplete = () => res();
    tx.onerror = () => rej(tx.error);
  });
}

export async function saveOfflineBookChapters(tr: string, book: number, byCh: Map<number, Verse[]>): Promise<void> {
  if (typeof indexedDB === "undefined") return;
  const db = await open();
  await new Promise<void>((res, rej) => {
    const tx = db.transaction(STORE, "readwrite");
    for (const [c, vs] of byCh) tx.objectStore(STORE).put(vs, `${tr}.${book}.${c}`);
    tx.oncomplete = () => res();
    tx.onerror = () => rej(tx.error);
  });
  const idx = listOffline().filter((e) => !(e.tr === tr && e.book === book));
  localStorage.setItem(INDEX_KEY, JSON.stringify([...idx, { tr, book }]));
}

const onlineCacheListeners = new Set<(ids: string[]) => void>();

export function listCachedOnlineBibles(): string[] {
  if (typeof localStorage === "undefined") return [];
  try {
    const parsed = JSON.parse(localStorage.getItem(ONLINE_CACHED_KEY) ?? "[]");
    return Array.isArray(parsed) ? parsed.filter((x): x is string => typeof x === "string") : [];
  } catch {
    return [];
  }
}

export const isOnlineBibleCached = (tr: string): boolean => listCachedOnlineBibles().includes(tr);

export function markOnlineBibleCached(tr: string): void {
  if (typeof localStorage === "undefined") return;
  const cur = listCachedOnlineBibles();
  if (cur.includes(tr)) return;
  const next = [...cur, tr];
  localStorage.setItem(ONLINE_CACHED_KEY, JSON.stringify(next));
  onlineCacheListeners.forEach((fn) => fn(next));
}

export function onOnlineCacheChange(listener: (ids: string[]) => void): () => void {
  onlineCacheListeners.add(listener);
  listener(listCachedOnlineBibles());
  return () => {
    onlineCacheListeners.delete(listener);
  };
}

/** Restricted licences (all rights reserved) cannot be downloaded. */
export const canDownload = (t: Translation) => !/©|all rights|tous droits|watch tower/i.test(t.license);

export type OfflineEntry = { tr: string; book: number };
export const listOffline = (): OfflineEntry[] => {
  try {
    return JSON.parse(localStorage.getItem(INDEX_KEY) ?? "[]");
  } catch {
    return [];
  }
};

export async function downloadBook(tr: string, book: number) {
  const rows: Verse[] = [];
  for (let from = 0; ; from += 1000) {
    const { data, error } = await supabase
      .from("verses")
      .select("book,chapter,verse,text")
      .eq("translation_id", tr)
      .eq("book", book)
      .order("chapter")
      .order("verse")
      .range(from, from + 999);
    if (error) throw error;
    rows.push(...(data as Verse[]));
    if (data.length < 1000) break;
  }
  const byCh = new Map<number, Verse[]>();
  for (const v of rows) byCh.set(v.chapter, [...(byCh.get(v.chapter) ?? []), v]);
  const db = await open();
  await new Promise<void>((res, rej) => {
    const tx = db.transaction(STORE, "readwrite");
    for (const [c, vs] of byCh) tx.objectStore(STORE).put(vs, `${tr}.${book}.${c}`);
    tx.oncomplete = () => res();
    tx.onerror = () => rej(tx.error);
  });
  const idx = listOffline().filter((e) => !(e.tr === tr && e.book === book));
  localStorage.setItem(INDEX_KEY, JSON.stringify([...idx, { tr, book }]));
}

export async function removeBook(tr: string, book: number, chapters: number) {
  const db = await open();
  const tx = db.transaction(STORE, "readwrite");
  for (let c = 1; c <= chapters; c++) tx.objectStore(STORE).delete(`${tr}.${book}.${c}`);
  localStorage.setItem(INDEX_KEY, JSON.stringify(listOffline().filter((e) => !(e.tr === tr && e.book === book))));
}

/** localStorage cache for small reference lists (books, translations). */
export function cacheJson<T>(key: string, data?: T): T | null {
  if (typeof localStorage === "undefined") return null;
  if (data !== undefined) {
    localStorage.setItem(`bible-light.cache.${key}`, JSON.stringify(data));
    return data;
  }
  try {
    return JSON.parse(localStorage.getItem(`bible-light.cache.${key}`) ?? "null");
  } catch {
    return null;
  }
}

const autoBusy = new Set<string>();
/** Silently keep the book being read available offline (licence permitting). No prompt. */
export async function autoCacheBook(t: Translation | undefined, book: number) {
  if (!t || t.online || isEmbeddedTranslation(t.id) || !canDownload(t) || typeof indexedDB === "undefined" || !navigator.onLine) return;
  const k = `${t.id}.${book}`;
  if (autoBusy.has(k) || listOffline().some((e) => e.tr === t.id && e.book === book)) return;
  autoBusy.add(k);
  try { await downloadBook(t.id, book); } catch { /* retry next visit */ } finally { autoBusy.delete(k); }
}

/** Register the offline app shell (published app only, never inside the editor preview). */
export function registerOfflineShell() {
  if (typeof window === "undefined" || !("serviceWorker" in navigator) || !import.meta.env.PROD) return;
  if (window.self !== window.top || /id-preview--/.test(location.hostname)) return;
  navigator.serviceWorker.register("/sw.js").catch(() => undefined);
}

/** Generic offline datasets (people, places, strongs) stored in IndexedDB. */
export async function kvGet<T>(key: string): Promise<T | null> {
  if (typeof indexedDB === "undefined") return null;
  try {
    const db = await open();
    return await new Promise((res) => {
      const req = db.transaction(KV).objectStore(KV).get(key);
      req.onsuccess = () => res((req.result as T) ?? null);
      req.onerror = () => res(null);
    });
  } catch { return null; }
}
export async function kvSet(key: string, value: unknown) {
  if (typeof indexedDB === "undefined") return;
  const db = await open();
  await new Promise<void>((res, rej) => {
    const tx = db.transaction(KV, "readwrite");
    tx.objectStore(KV).put(value, key);
    tx.oncomplete = () => res();
    tx.onerror = () => rej(tx.error);
  });
}

/** Find one row of an offline dataset by key field. */
export async function offlineFind<T extends Record<string, unknown>>(set: "people" | "places" | "strongs", field: string, value: unknown): Promise<T | null> {
  const rows = await kvGet<T[]>(set);
  return rows?.find((r) => r[field] === value) ?? null;
}

async function fetchAll(table: "people" | "places" | "strongs") {
  const rows: unknown[] = [];
  for (let from = 0; ; from += 1000) {
    const { data, error } = await supabase.from(table).select("*").range(from, from + 999);
    if (error) throw error;
    rows.push(...data);
    if (data.length < 1000) break;
  }
  return rows;
}

/** Download all published Manuel books (study + hymns) and their chapters into IndexedDB. */
export async function syncManualOffline() {
  const books: unknown[] = [];
  const chapters: unknown[] = [];
  for (let from = 0; ; from += 1000) {
    const { data, error } = await (supabase.from("manual_books") as any).select("id,title,author,description,category,sort").range(from, from + 999);
    if (error) throw error;
    books.push(...data);
    if (data.length < 1000) break;
  }
  for (let from = 0; ; from += 1000) {
    const { data, error } = await supabase.from("manual_chapters").select("id,book_id,number,title,content").range(from, from + 999);
    if (error) throw error;
    chapters.push(...data);
    if (data.length < 1000) break;
  }
  await kvSet("manual_books", books);
  await kvSet("manual_chapters", chapters);
}

const manualBusy = new Set<string>();
/** Silently keep an opened Manuel book (hymnal / study book) available offline. No prompt. */
export async function autoCacheManualBook(id: string) {
  if (typeof indexedDB === "undefined" || !navigator.onLine || manualBusy.has(id)) return;
  manualBusy.add(id);
  try {
    const [b, c] = await Promise.all([
      (supabase.from("manual_books") as any).select("id,title,author,description,category,sort").eq("id", id).maybeSingle(),
      supabase.from("manual_chapters").select("id,book_id,number,title,content").eq("book_id", id).order("number"),
    ]);
    if (b.error || c.error || !b.data) return;
    const books = ((await kvGet<{ id: string }[]>("manual_books")) ?? []).filter((x) => x.id !== id);
    const chs = ((await kvGet<{ book_id: string }[]>("manual_chapters")) ?? []).filter((x) => x.book_id !== id);
    await kvSet("manual_books", [...books, b.data]);
    await kvSet("manual_chapters", [...chs, ...(c.data ?? [])]);
  } catch { /* retry next visit */ } finally { manualBusy.delete(id); }
}

let libBusy = false;
/** Silently cache the Manuel library list (all books) when the library is opened. */
export async function autoCacheManualLibrary() {
  if (libBusy || typeof indexedDB === "undefined" || !navigator.onLine) return;
  libBusy = true;
  try {
    const { data, error } = await (supabase.from("manual_books") as any).select("id,title,author,description,category,sort");
    if (error || !data) return;
    const existing = (await kvGet<{ id: string }[]>("manual_books")) ?? [];
    const ids = new Set((data as { id: string }[]).map((x) => x.id));
    await kvSet("manual_books", [...data]);
    // keep chapters only for books still published
    const chs = (await kvGet<{ book_id: string }[]>("manual_chapters")) ?? [];
    if (existing.length) await kvSet("manual_chapters", chs.filter((c) => ids.has(c.book_id)));
  } catch { /* next visit */ } finally { libBusy = false; }
}

const setBusy = new Set<string>();
/** Silently cache a reference dataset (people, places) when a page using it is opened. */
export async function autoCacheDataset(set: "people" | "places") {
  if (setBusy.has(set) || typeof indexedDB === "undefined" || !navigator.onLine) return;
  setBusy.add(set);
  try { if (!(await kvGet(set))) await kvSet(set, await fetchAll(set)); } catch { /* next visit */ } finally { setBusy.delete(set); }
}

export type SyncState = { done: number; total: number; running: boolean };
const SYNC_KEY = "bible-light.full-sync-v2";
let syncing = false;
const listeners = new Set<(s: SyncState) => void>();
let state: SyncState = { done: 0, total: 0, running: false };
const emit = (s: Partial<SyncState>) => { state = { ...state, ...s }; listeners.forEach((l) => l(state)); };
export const onSyncState = (l: (s: SyncState) => void) => { listeners.add(l); l(state); return () => { listeners.delete(l); }; };

/**
 * Silently downloads everything the licences allow (all Bibles, people, places,
 * Strong cards, images) the first time the app is online. Resumable, no prompt.
 */
export async function fullOfflineSync(force = false) {
  if (syncing || typeof indexedDB === "undefined" || !navigator.onLine) return;
  if (!force && localStorage.getItem(SYNC_KEY) === "done") {
    // Bibles already stored: still refresh the Manuel library silently so newly added books/hymnals work offline.
    try { await syncManualOffline(); } catch { /* next launch */ }
    return;
  }
  syncing = true;
  try {
    await navigator.storage?.persist?.().catch(() => false);
    const [{ data: trs }, { data: books }] = await Promise.all([
      supabase.from("translations").select("*").eq("published", true).order("sort"),
      supabase.from("books").select("*").order("num"),
    ]);
    if (!trs || !books) return;
    cacheJson("translations-v3", trs);
    cacheJson("books", books);
    const allowed = (trs as Translation[]).filter(canDownload);
    const jobs = allowed.flatMap((t) => books.map((b) => ({ tr: t.id, book: b.num as number })));
    emit({ running: true, total: jobs.length + 4, done: 0 });
    // Images (logo + share backgrounds) so the service worker keeps them.
    const imgs = Object.values(import.meta.glob("/src/assets/bg/*.jpg", { eager: true, query: "?url", import: "default" })) as string[];
    await Promise.all(imgs.map((u) => fetch(u).catch(() => undefined)));
    emit({ done: 1 });
    for (const set of ["people", "places"] as const) {
      if (!(await kvGet(set))) await kvSet(set, await fetchAll(set));
      emit({ done: state.done + 1 });
    }
    // Manuel library (study books + hymnals) — refreshed on every sync so new content appears offline.
    try { await syncManualOffline(); } catch { /* next launch */ }
    const { data: sess } = await supabase.auth.getSession();
    let strongsOk = !!(await kvGet("strongs"));
    if (!strongsOk && sess.session) { await kvSet("strongs", await fetchAll("strongs")); strongsOk = true; }
    emit({ done: state.done + 1 });
    const have = new Set(listOffline().map((e) => `${e.tr}.${e.book}`));
    for (const j of jobs) {
      if (!navigator.onLine) return;
      if (!have.has(`${j.tr}.${j.book}`)) { try { await downloadBook(j.tr, j.book); } catch { /* next launch */ } }
      emit({ done: state.done + 1 });
    }
    const missing = jobs.some((j) => !listOffline().some((e) => e.tr === j.tr && e.book === j.book));
    if (!missing && strongsOk) localStorage.setItem(SYNC_KEY, "done");
  } finally {
    syncing = false;
    emit({ running: false });
  }
}
