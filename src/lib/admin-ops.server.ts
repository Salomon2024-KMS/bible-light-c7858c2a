import { audit, requirePerm, type StaffRole } from "./admin-auth.server";

type Ctx = { supabase: unknown; userId: string; claims?: unknown };
const admin = async () => (await import("@/integrations/supabase/client.server")).supabaseAdmin;

export const STAFF_ROLES: StaffRole[] = ["super_admin", "admin", "content_manager", "moderator"];

export async function findUserId(email: string) {
  const db = await admin();
  for (let page = 1; page <= 20; page++) {
    const { data, error } = await db.auth.admin.listUsers({ page, perPage: 200 });
    if (error) throw new Error(error.message);
    const u = data.users.find((x) => x.email?.toLowerCase() === email.toLowerCase());
    if (u) return u.id;
    if (data.users.length < 200) break;
  }
  throw new Error(`Utilisateur introuvable : ${email}`);
}

export async function opUpdateUser(
  ctx: Ctx,
  p: { id: string; email?: string | undefined; name?: string | undefined; disabled?: boolean | undefined; roles?: StaffRole[] | undefined },
  viaAi = false,
) {
  const s = await requirePerm(ctx, "users");
  if (p.id === ctx.userId && (p.disabled === true || p.roles)) throw new Error("self");
  const db = await admin();
  const patch: Record<string, unknown> = {};
  if (p.email) patch["email"] = p.email;
  if (p.name !== undefined) {
    const { data: cur } = await db.auth.admin.getUserById(p.id);
    patch["user_metadata"] = { ...(cur.user?.user_metadata ?? {}), display_name: p.name };
  }
  if (p.disabled !== undefined) patch["ban_duration"] = p.disabled ? "876000h" : "none";
  if (Object.keys(patch).length) {
    const { error } = await db.auth.admin.updateUserById(p.id, patch);
    if (error) throw new Error(error.message);
  }
  if (p.roles) {
    if (p.roles.includes("super_admin") && !s.roles.includes("super_admin")) throw new Error("Seul un super admin peut nommer un super admin");
    const { data: cur } = await db.from("user_roles").select("role").eq("user_id", p.id);
    const had = (cur ?? []).map((r) => r.role as string);
    if (had.includes("super_admin") && !s.roles.includes("super_admin")) throw new Error("Seul un super admin peut modifier un super admin");
    for (const r of STAFF_ROLES) {
      const want = p.roles.includes(r);
      if (want && !had.includes(r)) await db.from("user_roles").insert({ user_id: p.id, role: r as never });
      if (!want && had.includes(r)) await db.from("user_roles").delete().eq("user_id", p.id).eq("role", r as never);
    }
  }
  await audit(ctx, s.email, "user.update", p.id, { ...p }, viaAi);
  return { ok: true };
}

export async function opPublishTranslation(ctx: Ctx, p: { id: string; published: boolean }, viaAi = false) {
  const s = await requirePerm(ctx, "content");
  const db = await admin();
  const { error } = await db.from("translations").update({ published: p.published }).eq("id", p.id);
  if (error) throw new Error(error.message);
  await audit(ctx, s.email, p.published ? "bible.publish" : "bible.unpublish", p.id, {}, viaAi);
  return { ok: true };
}

export async function opUpdateVerse(
  ctx: Ctx,
  p: { translation: string; book: number; chapter: number; verse: number; text: string; reason?: string | undefined },
  viaAi = false,
) {
  const s = await requirePerm(ctx, "content");
  const db = await admin();
  const { data: cur } = await db.from("verses").select("text").eq("translation_id", p.translation).eq("book", p.book).eq("chapter", p.chapter).eq("verse", p.verse).maybeSingle();
  const { error } = await db.from("verses").upsert({ translation_id: p.translation, book: p.book, chapter: p.chapter, verse: p.verse, text: p.text }, { onConflict: "translation_id,book,chapter,verse" });
  if (error) throw new Error(error.message);
  await db.from("verse_revisions").insert({ translation_id: p.translation, book: p.book, chapter: p.chapter, verse: p.verse, old_text: cur?.text ?? null, new_text: p.text, editor_id: ctx.userId, reason: p.reason ?? "" });
  const ref = `${p.translation} ${p.book}:${p.chapter}:${p.verse}`;
  await audit(ctx, s.email, "verse.update", ref, { old: cur?.text ?? null, new: p.text }, viaAi);
  return { ok: true };
}

export async function opDocumentStatus(ctx: Ctx, p: { id: string; status: "draft" | "review" | "published" }, viaAi = false) {
  const s = await requirePerm(ctx, "content");
  const db = await admin();
  const { data: doc, error } = await db.from("documents").select("*").eq("id", p.id).single();
  if (error || !doc) throw new Error("Document introuvable");
  let inserted = 0;
  if (p.status === "published" && doc.kind === "bible_import") {
    const parsed = JSON.parse(doc.content) as { translation: string; verses: { b: number; c: number; v: number; t: string }[] };
    for (let i = 0; i < parsed.verses.length; i += 500) {
      const rows = parsed.verses.slice(i, i + 500).map((x) => ({ translation_id: parsed.translation, book: x.b, chapter: x.c, verse: x.v, text: x.t }));
      const { error: e } = await db.from("verses").upsert(rows, { onConflict: "translation_id,book,chapter,verse" });
      if (e) throw new Error(e.message);
      inserted += rows.length;
    }
  }
  if (doc.kind === "hymnal") {
    const h = JSON.parse(doc.content) as { category: "study" | "hymn"; author: string; description: string; chapters: { number: number; title: string; content: string }[] };
    const m = db as unknown as { from: (t: string) => any };
    if (p.status === "published") {
      const { error: e1 } = await m.from("manual_books").upsert({ id: doc.id, title: doc.title, author: h.author || null, description: h.description || null, category: h.category, published: true, sort: 10 }, { onConflict: "id" });
      if (e1) throw new Error(e1.message);
      await m.from("manual_chapters").delete().eq("book_id", doc.id);
      for (let i = 0; i < h.chapters.length; i += 200) {
        const rows = h.chapters.slice(i, i + 200).map((c) => ({ book_id: doc.id, number: c.number, title: c.title, content: c.content }));
        const { error: e2 } = await m.from("manual_chapters").insert(rows);
        if (e2) throw new Error(e2.message);
        inserted += rows.length;
      }
    } else {
      await m.from("manual_books").update({ published: false }).eq("id", doc.id);
    }
  }
  await db.from("documents").update({ status: p.status }).eq("id", p.id);
  await audit(ctx, s.email, `document.${p.status}`, doc.title, { id: p.id, inserted }, viaAi);
  return { ok: true, inserted };
}

export async function opReplyQuestion(ctx: Ctx, p: { id: string; reply: string }, viaAi = false) {
  const s = await requirePerm(ctx, "questions");
  const db = await admin();
  const { error } = await db.from("support_questions").update({ reply: p.reply, status: "answered", replied_at: new Date().toISOString() }).eq("id", p.id);
  if (error) throw new Error(error.message);
  await audit(ctx, s.email, "question.reply", p.id, { reply: p.reply }, viaAi);
  return { ok: true };
}
