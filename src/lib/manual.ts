import { queryOptions } from "@tanstack/react-query";
import { supabase } from "@/integrations/supabase/client";
import { kvGet } from "@/lib/offline";

/** Manuel library: books → chapters (lessons/hymns). Downloaded in the full offline sync; read from IndexedDB when offline. */
export type ManualBook = { id: string; title: string; author: string | null; description: string | null; category?: string };
export type ManualChapter = { id: string; number: number; title: string | null; content: string; audio_url?: string | null };
type OffBook = ManualBook & { category: string; sort: number };
type OffChapter = ManualChapter & { book_id: string };

export const authorLabel = (a: string | null | undefined) => (a && a.trim() ? a.trim() : "Auteur inconnu");

export type ManualCategory = "study" | "hymn" | "song" | "generals" | "course";

const offline = () => typeof navigator !== "undefined" && !navigator.onLine;

async function offlineBooks(category: ManualCategory) {
  const rows = await kvGet<OffBook[]>("manual_books");
  if (!rows) return null;
  return rows
    .filter((b) => b.category === category)
    .sort((a, b) => a.sort - b.sort || a.title.localeCompare(b.title))
    .map(({ id, title, author, description }) => ({ id, title, author, description }));
}

async function offlineBook(id: string) {
  const [books, chs] = await Promise.all([kvGet<OffBook[]>("manual_books"), kvGet<OffChapter[]>("manual_chapters")]);
  if (!books) return undefined;
  const b = books.find((x) => x.id === id);
  if (!b) return null;
  const chapters = (chs ?? []).filter((c) => c.book_id === id).sort((a, c) => a.number - c.number)
    .map(({ id, number, title, content, audio_url }) => ({ id, number, title, content, audio_url: audio_url ?? null }));
  return { book: { id: b.id, title: b.title, author: b.author, description: b.description, category: b.category }, chapters };
}

export const manualBooksQuery = (category: ManualCategory) =>
  queryOptions({
    queryKey: ["manual-books", category],
    queryFn: async () => {
      if (offline()) { const o = await offlineBooks(category); if (o && o.length > 0) return o; }
      const { data, error } = await (supabase.from("manual_books") as any)
        .select("id,title,author,description")
        .eq("category", category)
        .order("sort")
        .order("title");
      if (error) { const o = await offlineBooks(category); if (o && o.length > 0) return o; throw error; }
      return data as ManualBook[];
    },
  });

export const manualBookQuery = (id: string) =>
  queryOptions({
    queryKey: ["manual-book", id],
    queryFn: async () => {
      if (offline()) { const o = await offlineBook(id); if (o && o.chapters.length > 0) return o; }
      const [b, c] = await Promise.all([
        supabase.from("manual_books").select("id,title,author,description,category").eq("id", id).maybeSingle(),
        supabase.from("manual_chapters").select("id,number,title,content,audio_url").eq("book_id", id).order("number"),
      ]);
      if (b.error || c.error) {
        const o = await offlineBook(id);
        if (o && o.chapters.length > 0) return o;
        throw b.error ?? c.error;
      }
      return b.data ? { book: b.data as ManualBook, chapters: (c.data ?? []) as ManualChapter[] } : null;
    },
  });

/** Pour les cantiques, le titre commence par le numéro d'origine : « 172a · Titre ». */
export function splitHymnTitle(title: string | null | undefined, fallback: number) {
  const m = /^\s*(\d+[a-z]?)\s*·\s*(.*)$/i.exec(title ?? "");
  return m ? { num: m[1], name: m[2] } : { num: String(fallback), name: title ?? "" };
}
