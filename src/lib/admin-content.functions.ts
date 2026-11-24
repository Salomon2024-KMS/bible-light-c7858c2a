import { createServerFn } from "@tanstack/react-start";
import { z } from "zod";
import { requireSupabaseAuth } from "@/integrations/supabase/auth-middleware";
import { audit, requirePerm } from "./admin-auth.server";
import { findUserId, opDocumentStatus, opPublishTranslation, opReplyQuestion, opUpdateUser, opUpdateVerse } from "./admin-ops.server";

const db = async () => (await import("@/integrations/supabase/client.server")).supabaseAdmin;

/* ---------- Bibles ---------- */
export const adminTranslations = createServerFn({ method: "GET" })
  .middleware([requireSupabaseAuth])
  .handler(async ({ context }) => {
    await requirePerm(context, "content");
    const { data, error } = await (await db()).from("translations").select("id, name, language, license, published, sort").order("sort");
    if (error) throw new Error(error.message);
    return data;
  });

export const setTranslationPublished = createServerFn({ method: "POST" })
  .middleware([requireSupabaseAuth])
  .inputValidator((d) => z.object({ id: z.string().min(1).max(40), published: z.boolean() }).parse(d))
  .handler(async ({ data, context }) => opPublishTranslation(context, data));

export const createTranslation = createServerFn({ method: "POST" })
  .middleware([requireSupabaseAuth])
  .inputValidator((d) =>
    z.object({
      id: z.string().trim().regex(/^[a-z0-9_]{2,30}$/),
      name: z.string().trim().min(2).max(120),
      language: z.string().trim().min(2).max(8),
      license: z.string().trim().min(2).max(500),
      source_url: z.string().trim().url().max(500).optional().or(z.literal("")),
    }).parse(d),
  )
  .handler(async ({ data, context }) => {
    const s = await requirePerm(context, "content");
    const { error } = await (await db()).from("translations").insert({ ...data, source_url: data.source_url || null, published: false, sort: 50 });
    if (error) throw new Error(error.message);
    await audit(context, s.email, "bible.create", data.id, data);
    return { ok: true };
  });

/* ---------- Verses ---------- */
export const getVerseAdmin = createServerFn({ method: "POST" })
  .middleware([requireSupabaseAuth])
  .inputValidator((d) => z.object({ translation: z.string().max(40), book: z.number().int(), chapter: z.number().int(), verse: z.number().int() }).parse(d))
  .handler(async ({ data, context }) => {
    await requirePerm(context, "content");
    const c = await db();
    const { data: v } = await c.from("verses").select("text").eq("translation_id", data.translation).eq("book", data.book).eq("chapter", data.chapter).eq("verse", data.verse).maybeSingle();
    const { data: revs } = await c.from("verse_revisions").select("id, old_text, new_text, reason, created_at").eq("translation_id", data.translation).eq("book", data.book).eq("chapter", data.chapter).eq("verse", data.verse).order("created_at", { ascending: false }).limit(20);
    return { text: v?.text ?? null, revisions: revs ?? [] };
  });

export const updateVerseAdmin = createServerFn({ method: "POST" })
  .middleware([requireSupabaseAuth])
  .inputValidator((d) =>
    z.object({ translation: z.string().max(40), book: z.number().int().min(1).max(66), chapter: z.number().int().min(1), verse: z.number().int().min(1), text: z.string().trim().min(1).max(4000), reason: z.string().max(300).optional() }).parse(d),
  )
  .handler(async ({ data, context }) => opUpdateVerse(context, data));

/* ---------- Documents ---------- */
export const listDocumentsAdmin = createServerFn({ method: "GET" })
  .middleware([requireSupabaseAuth])
  .handler(async ({ context }) => {
    await requirePerm(context, "content");
    const { data, error } = await (await db()).from("documents").select("id, title, kind, status, source, license, created_at, updated_at, content").order("updated_at", { ascending: false });
    if (error) throw new Error(error.message);
    return (data ?? []).map((d) => ({ ...d, size: d.content.length, content: d.kind === "document" || d.kind === "hymnal" ? d.content : "" }));
  });

export const saveDocument = createServerFn({ method: "POST" })
  .middleware([requireSupabaseAuth])
  .inputValidator((d) =>
    z.object({
      id: z.string().uuid().optional(),
      title: z.string().trim().min(1).max(200),
      kind: z.enum(["document", "bible_import", "hymnal"]),
      content: z.string().max(12_000_000),
      source: z.string().max(500).default(""),
      license: z.string().max(500).default(""),
    }).parse(d),
  )
  .handler(async ({ data, context }) => {
    const s = await requirePerm(context, "content");
    const c = await db();
    if (data.id) {
      const { error } = await c.from("documents").update({ title: data.title, content: data.content, source: data.source, license: data.license }).eq("id", data.id);
      if (error) throw new Error(error.message);
      await audit(context, s.email, "document.edit", data.title, { id: data.id });
      return { id: data.id };
    }
    const { data: row, error } = await c.from("documents").insert({ title: data.title, kind: data.kind, content: data.content, source: data.source, license: data.license, status: "draft", created_by: context.userId }).select("id").single();
    if (error) throw new Error(error.message);
    await audit(context, s.email, "document.create", data.title, { id: row.id, kind: data.kind });
    return { id: row.id };
  });

export const setDocumentStatus = createServerFn({ method: "POST" })
  .middleware([requireSupabaseAuth])
  .inputValidator((d) => z.object({ id: z.string().uuid(), status: z.enum(["draft", "review", "published"]) }).parse(d))
  .handler(async ({ data, context }) => opDocumentStatus(context, data));

export const deleteDocument = createServerFn({ method: "POST" })
  .middleware([requireSupabaseAuth])
  .inputValidator((d) => z.object({ id: z.string().uuid() }).parse(d))
  .handler(async ({ data, context }) => {
    const s = await requirePerm(context, "content");
    await (await db()).from("documents").delete().eq("id", data.id);
    await audit(context, s.email, "document.delete", data.id);
    return { ok: true };
  });

/* ---------- Questions ---------- */
export const listQuestionsAdmin = createServerFn({ method: "GET" })
  .middleware([requireSupabaseAuth])
  .handler(async ({ context }) => {
    await requirePerm(context, "questions");
    const { data } = await (await db()).from("support_questions").select("*").order("created_at", { ascending: false }).limit(300);
    return data ?? [];
  });

export const replyQuestion = createServerFn({ method: "POST" })
  .middleware([requireSupabaseAuth])
  .inputValidator((d) => z.object({ id: z.string().uuid(), reply: z.string().trim().min(1).max(4000) }).parse(d))
  .handler(async ({ data, context }) => opReplyQuestion(context, data));

/* ---------- Audit ---------- */
export const listAudit = createServerFn({ method: "GET" })
  .middleware([requireSupabaseAuth])
  .handler(async ({ context }) => {
    await requirePerm(context, "audit");
    const { data } = await (await db()).from("admin_audit_log").select("*").order("created_at", { ascending: false }).limit(300);
    return data ?? [];
  });

/* ---------- AI admin assistant ---------- */
const actionSchema = z.discriminatedUnion("action", [
  z.object({ action: z.literal("disable_user"), email: z.string().email() }),
  z.object({ action: z.literal("enable_user"), email: z.string().email() }),
  z.object({ action: z.literal("set_roles"), email: z.string().email(), roles: z.array(z.enum(["super_admin", "admin", "content_manager", "moderator"])) }),
  z.object({ action: z.literal("publish_bible"), id: z.string(), published: z.boolean() }),
  z.object({ action: z.literal("update_verse"), translation: z.string(), book: z.number().int().min(1).max(66), chapter: z.number().int().min(1), verse: z.number().int().min(1), text: z.string().min(1).max(4000) }),
  z.object({ action: z.literal("document_status"), id: z.string().uuid(), status: z.enum(["draft", "review", "published"]) }),
  z.object({ action: z.literal("reply_question"), id: z.string().uuid(), reply: z.string().min(1).max(4000) }),
]);
export type AdminAction = z.infer<typeof actionSchema>;

export const aiPlanCommand = createServerFn({ method: "POST" })
  .middleware([requireSupabaseAuth])
  .inputValidator((d) => z.object({ command: z.string().trim().min(3).max(1000) }).parse(d))
  .handler(async ({ data, context }) => {
    await requirePerm(context, "ai");
    const apiKey = process.env["LOVABLE_API_KEY"];
    if (!apiKey) throw new Error("IA non configurée");
    const c = await db();
    const [{ data: trs }, { data: docs }, { data: qs }] = await Promise.all([
      c.from("translations").select("id, name, published"),
      c.from("documents").select("id, title, status").limit(50),
      c.from("support_questions").select("id, subject, status").eq("status", "open").limit(30),
    ]);
    const { createOpenAI } = await import("@ai-sdk/openai");
    const { streamText } = await import("ai");
    const provider = createOpenAI({ baseURL: "https://ai.gateway.lovable.dev/v1", apiKey, headers: { "Lovable-API-Key": apiKey, "X-Lovable-AIG-SDK": "vercel-ai-sdk" } });
    const system = `Tu convertis une consigne d'administrateur de Bible Light en UNE action JSON. Réponds uniquement avec un objet JSON, sans texte autour.
Actions possibles :
{"action":"disable_user","email":"..."} | {"action":"enable_user","email":"..."}
{"action":"set_roles","email":"...","roles":["super_admin"|"admin"|"content_manager"|"moderator"]} (liste complète des rôles voulus)
{"action":"publish_bible","id":"<id version>","published":true|false}
{"action":"update_verse","translation":"<id>","book":1-66 (1=Genèse, 40=Matthieu, 43=Jean),"chapter":n,"verse":n,"text":"nouveau texte exact donné par l'admin"}
{"action":"document_status","id":"<uuid>","status":"draft"|"review"|"published"}
{"action":"reply_question","id":"<uuid>","reply":"..."}
Si la consigne est ambiguë, impossible, ou demande d'inventer un texte biblique, réponds {"error":"explication en français"}. N'invente jamais le texte d'un verset : il doit être fourni par l'admin.
Versions : ${JSON.stringify(trs)}
Documents : ${JSON.stringify(docs)}
Questions ouvertes : ${JSON.stringify(qs)}`;
    const r = streamText({ model: provider.responses("openai/gpt-6-astra"), system, prompt: data.command });
    const text = await r.text;
    const m = text.match(/\{[\s\S]*\}/);
    if (!m) throw new Error("L'IA n'a pas compris la consigne.");
    const raw = JSON.parse(m[0]) as Record<string, unknown>;
    if (typeof raw["error"] === "string") return { error: raw["error"] as string };
    const parsed = actionSchema.safeParse(raw);
    if (!parsed.success) return { error: "Action non reconnue ou incomplète. Reformulez." };
    return { action: parsed.data };
  });

export const aiExecute = createServerFn({ method: "POST" })
  .middleware([requireSupabaseAuth])
  .inputValidator((d) => z.object({ action: actionSchema }).parse(d))
  .handler(async ({ data, context }) => {
    await requirePerm(context, "ai");
    const a = data.action;
    switch (a.action) {
      case "disable_user":
      case "enable_user":
        return opUpdateUser(context, { id: await findUserId(a.email), disabled: a.action === "disable_user" }, true);
      case "set_roles":
        return opUpdateUser(context, { id: await findUserId(a.email), roles: a.roles }, true);
      case "publish_bible":
        return opPublishTranslation(context, { id: a.id, published: a.published }, true);
      case "update_verse":
        return opUpdateVerse(context, { ...a, reason: "Assistant IA admin" }, true);
      case "document_status":
        return opDocumentStatus(context, a, true);
      case "reply_question":
        return opReplyQuestion(context, a, true);
    }
  });
