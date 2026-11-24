import { createServerFn } from "@tanstack/react-start";
import { z } from "zod";
import { requireSupabaseAuth } from "@/integrations/supabase/auth-middleware";
import { audit, requirePerm } from "./admin-auth.server";

/* Édition en direct du Manuel : les lecteurs voient les changements sans nouvelle version de l'app. */
const db = async () => (await import("@/integrations/supabase/client.server")).supabaseAdmin as unknown as { from: (t: string) => any };
const cat = z.enum(["study", "hymn", "song", "generals"]);
const chapter = z.object({ number: z.number().int().min(1), title: z.string().max(300).nullable(), content: z.string().max(400000) });

export const listManualBooksAdmin = createServerFn({ method: "GET" })
  .middleware([requireSupabaseAuth])
  .handler(async ({ context }) => {
    await requirePerm(context, "content");
    const c = await db();
    const [{ data: books, error }, { data: chs }] = await Promise.all([
      c.from("manual_books").select("id,title,author,description,category,sort,published").order("sort").order("title"),
      c.from("manual_chapters").select("book_id"),
    ]);
    if (error) throw new Error(error.message);
    const counts: Record<string, number> = {};
    for (const r of (chs ?? []) as { book_id: string }[]) counts[r.book_id] = (counts[r.book_id] ?? 0) + 1;
    return (books ?? []).map((b: Record<string, unknown>) => ({ ...b, chapters: counts[b["id"] as string] ?? 0 })) as {
      id: string; title: string; author: string | null; description: string | null; category: string; sort: number; published: boolean; chapters: number;
    }[];
  });

export const getManualBookAdmin = createServerFn({ method: "GET" })
  .middleware([requireSupabaseAuth])
  .inputValidator((d) => z.object({ id: z.string().uuid() }).parse(d))
  .handler(async ({ data, context }) => {
    await requirePerm(context, "content");
    const { data: rows, error } = await (await db()).from("manual_chapters").select("id,number,title,content").eq("book_id", data.id).order("number");
    if (error) throw new Error(error.message);
    return rows as { id: string; number: number; title: string | null; content: string }[];
  });

export const saveManualBook = createServerFn({ method: "POST" })
  .middleware([requireSupabaseAuth])
  .inputValidator((d) =>
    z.object({
      id: z.string().uuid().optional(),
      title: z.string().trim().min(1).max(300),
      author: z.string().trim().max(200).nullable(),
      description: z.string().trim().max(2000).nullable(),
      category: cat,
      sort: z.number().int().min(0).max(100000),
      published: z.boolean(),
      chapters: z.array(chapter).max(3000).optional(),
    }).parse(d))
  .handler(async ({ data, context }) => {
    const s = await requirePerm(context, "content");
    const c = await db();
    const { chapters, id, ...meta } = data;
    let bookId = id;
    if (bookId) {
      const { error } = await c.from("manual_books").update(meta).eq("id", bookId);
      if (error) throw new Error(error.message);
    } else {
      const { data: row, error } = await c.from("manual_books").insert(meta).select("id").single();
      if (error) throw new Error(error.message);
      bookId = row.id as string;
    }
    if (chapters) {
      await c.from("manual_chapters").delete().eq("book_id", bookId);
      for (let i = 0; i < chapters.length; i += 200) {
        const { error } = await c.from("manual_chapters").insert(chapters.slice(i, i + 200).map((x) => ({ ...x, book_id: bookId })));
        if (error) throw new Error(error.message);
      }
    }
    await audit(context, s.email, id ? "manual.book.update" : "manual.book.create", data.title, { id: bookId, chapters: chapters?.length });
    return { id: bookId! };
  });

export const saveManualChapter = createServerFn({ method: "POST" })
  .middleware([requireSupabaseAuth])
  .inputValidator((d) => chapter.extend({ id: z.string().uuid().optional(), book_id: z.string().uuid() }).parse(d))
  .handler(async ({ data, context }) => {
    const s = await requirePerm(context, "content");
    const c = await db();
    const { id, ...row } = data;
    const q = id ? c.from("manual_chapters").update(row).eq("id", id) : c.from("manual_chapters").insert(row);
    const { error } = await q;
    if (error) throw new Error(error.message);
    await audit(context, s.email, id ? "manual.chapter.update" : "manual.chapter.create", `${data.book_id}#${data.number}`, {});
    return { ok: true };
  });

export const deleteManualChapter = createServerFn({ method: "POST" })
  .middleware([requireSupabaseAuth])
  .inputValidator((d) => z.object({ id: z.string().uuid() }).parse(d))
  .handler(async ({ data, context }) => {
    const s = await requirePerm(context, "content");
    const { error } = await (await db()).from("manual_chapters").delete().eq("id", data.id);
    if (error) throw new Error(error.message);
    await audit(context, s.email, "manual.chapter.delete", data.id, {});
    return { ok: true };
  });

export const deleteManualBook = createServerFn({ method: "POST" })
  .middleware([requireSupabaseAuth])
  .inputValidator((d) => z.object({ id: z.string().uuid() }).parse(d))
  .handler(async ({ data, context }) => {
    const s = await requirePerm(context, "content");
    const c = await db();
    await c.from("manual_chapters").delete().eq("book_id", data.id);
    const { error } = await c.from("manual_books").delete().eq("id", data.id);
    if (error) throw new Error(error.message);
    await audit(context, s.email, "manual.book.delete", data.id, {});
    return { ok: true };
  });
