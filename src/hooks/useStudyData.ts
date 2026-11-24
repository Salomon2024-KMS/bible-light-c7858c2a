import { useMutation, useQuery, useQueryClient } from "@tanstack/react-query";
import { supabase } from "@/integrations/supabase/client";
import type { HighlightColor } from "@/lib/bible";

/**
 * Per-chapter personal data (highlights, bookmarks, notes).
 * Local-first: always saved on the device (works without account or network);
 * when signed in and online, mirrored silently to the cloud.
 */
type Local = { h: Record<number, HighlightColor>; b: number[]; n: Record<number, string> };
const LKEY = (b: number, c: number) => `bible-light.study.${b}.${c}`;

function readLocal(book: number, chapter: number): Local {
  try {
    return { h: {}, b: [], n: {}, ...JSON.parse(localStorage.getItem(LKEY(book, chapter)) ?? "{}") };
  } catch {
    return { h: {}, b: [], n: {} };
  }
}
const writeLocal = (book: number, chapter: number, d: Local) => localStorage.setItem(LKEY(book, chapter), JSON.stringify(d));
const online = () => typeof navigator === "undefined" || navigator.onLine;

export function useChapterStudy(userId: string | undefined, book: number, chapter: number) {
  const qc = useQueryClient();
  const key = ["study", userId ?? "local", book, chapter];
  const q = useQuery({
    queryKey: key,
    queryFn: async () => {
      let d = readLocal(book, chapter);
      if (userId && online()) {
        const [h, b, n] = await Promise.all([
          supabase.from("highlights").select("verse,color").match({ book, chapter }),
          supabase.from("bookmarks").select("verse").match({ book, chapter }),
          supabase.from("notes").select("verse,content").match({ book, chapter }),
        ]);
        if (!h.error && !b.error && !n.error) {
          d = {
            h: { ...Object.fromEntries(h.data.map((r) => [r.verse, r.color as HighlightColor])), ...d.h },
            b: [...new Set([...d.b, ...b.data.map((r) => r.verse)])],
            n: { ...Object.fromEntries(n.data.map((r) => [r.verse, r.content])), ...d.n },
          };
          writeLocal(book, chapter, d);
        }
      }
      return {
        highlights: new Map(Object.entries(d.h).map(([v, c]) => [Number(v), c])),
        bookmarks: new Set(d.b),
        notes: new Map(Object.entries(d.n).map(([v, c]) => [Number(v), c])),
      };
    },
  });
  const invalidate = () => qc.invalidateQueries({ queryKey: key });
  const cloud = (fn: () => PromiseLike<unknown>) => {
    if (userId && online()) void Promise.resolve(fn()).catch(() => undefined);
  };

  const setHighlight = useMutation({
    mutationFn: async ({ verse, color }: { verse: number; color: HighlightColor | null }) => {
      const d = readLocal(book, chapter);
      if (color) d.h[verse] = color; else delete d.h[verse];
      writeLocal(book, chapter, d);
      cloud(() => color
        ? supabase.from("highlights").upsert({ book, chapter, verse, color, user_id: userId! }, { onConflict: "user_id,book,chapter,verse" })
        : supabase.from("highlights").delete().match({ book, chapter, verse }));
    },
    onSuccess: invalidate,
  });
  const toggleBookmark = useMutation({
    mutationFn: async ({ verse, on }: { verse: number; on: boolean }) => {
      const d = readLocal(book, chapter);
      d.b = on ? [...new Set([...d.b, verse])] : d.b.filter((x) => x !== verse);
      writeLocal(book, chapter, d);
      cloud(() => on
        ? supabase.from("bookmarks").insert({ book, chapter, verse, user_id: userId! })
        : supabase.from("bookmarks").delete().match({ book, chapter, verse }));
    },
    onSuccess: invalidate,
  });
  const saveNote = useMutation({
    mutationFn: async ({ verse, content }: { verse: number; content: string }) => {
      const d = readLocal(book, chapter);
      if (content.trim()) d.n[verse] = content; else delete d.n[verse];
      writeLocal(book, chapter, d);
      cloud(() => content.trim()
        ? supabase.from("notes").upsert({ book, chapter, verse, content, user_id: userId!, updated_at: new Date().toISOString() }, { onConflict: "user_id,book,chapter,verse" })
        : supabase.from("notes").delete().match({ book, chapter, verse }));
    },
    onSuccess: invalidate,
  });
  return { data: q.data, setHighlight, toggleBookmark, saveNote };
}
