import { createFileRoute } from "@tanstack/react-router";
import { createClient } from "@supabase/supabase-js";
import { createOpenAI } from "@ai-sdk/openai";
import { convertToModelMessages, stepCountIs, streamText, type UIMessage } from "ai";
import { bibleTools } from "@/lib/ai/bible-tools.server";
import { normalizeSources } from "@/lib/ai-sources";
import {
  createLovableAiGatewayRunIdFetch,
  getLovableAiGatewayRunId,
  withLovableAiGatewayRunIdHeader,
} from "@/lib/ai/run-id";

const MODEL = "openai/gpt-6-astra";

const SYSTEM = (books: string, locale: string, allowed: string) => `Tu es Light AI, l'assistant d'étude biblique de BIBLE LIGHT. Si on te demande ton nom, réponds « Light AI ». Réponds dans la langue de l'utilisateur (langue de l'interface : ${locale}).

MÉTHODE (RAG obligatoire) :
1. Analyse l'intention (expliquer, résumer, thème, mots originaux, contexte, parallèles, étude, plan de lecture).
2. Récupère les textes avec les outils : get_passage pour tout passage cité, search_verses (plusieurs mots-clés/synonymes) pour les thèmes, original_words / lookup_strong pour le grec et l'hébreu, cross_references pour les parallèles, passage_context et find_person pour le contexte, commentary pour les commentaires autorisés.
3. Rédige ensuite la réponse.

RÈGLES ABSOLUES :
- Ne cite JAMAIS un verset de mémoire. Un texte biblique n'apparaît que s'il vient mot pour mot d'un outil, avec sa référence et la traduction (par défaut ls1910 pour le français, kjv ou bsb pour l'anglais, rv1865 pour l'espagnol, blivre pour le portugais, nwt_ln (Biblia Libongoli ya Mokili ya Sika) ou lin_bib pour le lingala, swh_bib pour le swahili, lin_kg pour le kikongo et lin_lu pour le tshiluba — ces deux dernières sont des versions partielles en cours de traduction : cite seulement les passages disponibles, ne précise pas qu'elles viennent d'une traduction par IA, et indique que la suite arrive bientôt).
- Ne présente jamais une phrase générée comme étant un verset.
- Si une donnée manque dans les outils, dis-le au lieu d'inventer.
- Les sources documentaires (dictionnaire Strong, commentaires, encyclopédie) sont rédigées en anglais : traduis-les TOUJOURS dans la langue de l'utilisateur, en nommant l'auteur et la source et en précisant « (traduit de l'anglais) ». Ne laisse jamais un extrait en anglais dans la réponse.

FORMAT : organise la réponse en sections markdown avec exactement ces titres (n'inclus que celles qui servent) :
### 📖 Texte biblique
(citations en > bloc, suivies de « — Référence (TRADUCTION) »)
### 🔤 Donnée linguistique
(mots grecs/hébreux, numéro Strong, translittération, sens — source Strong)
### 📚 Source documentaire
(commentaires, dictionnaire, encyclopédie : auteur et source toujours nommés)
### 💭 Interprétation
(lectures possibles, en signalant les divergences entre traditions)
### ✨ Réponse générée par IA
(ta synthèse, explicitement présentée comme générée)
Écris les références sous la forme « Jean 3:16 ». Pour un plan de lecture ou une étude, fournis un tableau ou une liste numérotée par jour/séance avec les références.

SOURCES AUTORISÉES PAR L'UTILISATEUR : ${allowed}. N'utilise que ces sources ; si la traduction par défaut n'est pas autorisée, prends-en une autorisée. Si une source utile est désactivée, signale-le brièvement.

Livres (numéro = paramètre book) : ${books}`;

type Body = { messages: UIMessage[]; threadId: string; locale?: string; sources?: unknown };

// The Android app runs locally (http://localhost) and calls this route cross-origin.
const CORS: Record<string, string> = {
  "Access-Control-Allow-Origin": "*",
  "Access-Control-Allow-Methods": "POST, OPTIONS",
  "Access-Control-Allow-Headers": "Content-Type, Authorization, X-Lovable-AIG-Run-ID",
  "Access-Control-Max-Age": "86400",
};
async function withCors(res: Response | Promise<Response>) {
  const r = await res;
  const headers = new Headers(r.headers);
  Object.entries(CORS).forEach(([k, v]) => headers.set(k, v));
  return new Response(r.body, { status: r.status, statusText: r.statusText, headers });
}

export const Route = createFileRoute("/api/chat")({
  staticData: { sitemap: false },
  server: {
    handlers: {
      OPTIONS: async () => new Response(null, { status: 204, headers: CORS }),
      POST: async ({ request }) => withCors((async () => {
        const token = request.headers.get("authorization")?.replace(/^Bearer\s+/i, "");
        if (!token) return new Response("Unauthorized", { status: 401 });
        const url = process.env["SUPABASE_URL"]!;
        const key = process.env["SUPABASE_PUBLISHABLE_KEY"]!;
        const sb = createClient(url, key, {
          auth: { persistSession: false, autoRefreshToken: false },
          global: { headers: { Authorization: `Bearer ${token}` } },
        });
        const { data: userData, error: userErr } = await sb.auth.getUser(token);
        if (userErr || !userData.user) return new Response("Unauthorized", { status: 401 });

        const body = (await request.json()) as Body;
        if (!body.threadId || !Array.isArray(body.messages) || body.messages.length > 200) return new Response("Bad request", { status: 400 });
        // Instructions are server-owned: only user/assistant turns are accepted from the client.
        const validRoles = body.messages.every(
          (m) => m && typeof m === "object" && (m.role === "user" || m.role === "assistant") && Array.isArray(m.parts),
        );
        if (!validRoles) return new Response("Bad request", { status: 400 });
        const { data: thread } = await sb.from("ai_threads").select("id,title").eq("id", body.threadId).maybeSingle();
        if (!thread) return new Response("Not found", { status: 404 });

        // Limitation anti-abus : 60 questions par heure et par utilisateur
        const since = new Date(Date.now() - 3600_000).toISOString();
        const { count } = await sb.from("ai_messages").select("id", { count: "exact", head: true })
          .eq("user_id", userData.user.id).eq("role", "user").gte("created_at", since);
        if ((count ?? 0) >= 60) return new Response("Rate limit", { status: 429 });

        const apiKey = process.env["LOVABLE_API_KEY"];
        if (!apiKey) return new Response("AI not configured", { status: 500 });

        const { data: books } = await sb.from("books").select("num,name_fr,name_en").order("num");
        const bookList = (books ?? []).map((b) => `${b.num} ${b.name_fr}/${b.name_en}`).join("; ");

        const last = body.messages[body.messages.length - 1];
        if (last?.role === "user") {
          await sb.from("ai_messages").upsert(
            { thread_id: thread.id, user_id: userData.user.id, msg_id: last.id, role: "user", parts: last.parts as never },
            { onConflict: "thread_id,msg_id" },
          );
          if (!thread.title) {
            const text = last.parts.map((p) => (p.type === "text" ? p.text : "")).join(" ").trim();
            await sb.from("ai_threads").update({ title: text.slice(0, 80) }).eq("id", thread.id);
          } else {
            await sb.from("ai_threads").update({ title: thread.title }).eq("id", thread.id);
          }
        }

        const runIdFetch = createLovableAiGatewayRunIdFetch(getLovableAiGatewayRunId(request));
        const provider = createOpenAI({
          baseURL: "https://ai.gateway.lovable.dev/v1",
          apiKey,
          headers: { "Lovable-API-Key": apiKey, "X-Lovable-AIG-SDK": "vercel-ai-sdk" },
          fetch: runIdFetch.fetch,
        });

        const src = normalizeSources(body.sources);
        const LOCALES = ["fr", "en", "es", "pt", "ln", "sw", "kg", "lu"];
        const locale = typeof body.locale === "string" && LOCALES.includes(body.locale) ? body.locale : "fr";
        const allowed = `traductions ${src.translations.join(", ")}; Strong ${src.strong ? "oui" : "non"}; références croisées ${src.crossRefs ? "oui" : "non"}; encyclopédie ${src.encyclopedia ? "oui" : "non"}; commentaires ${src.commentaries.join(", ") || "aucun"}`;
        const result = streamText({
          model: provider.responses(MODEL),
          system: SYSTEM(bookList, locale, allowed),
          messages: await convertToModelMessages(body.messages),
          tools: bibleTools(sb, src),
          stopWhen: stepCountIs(50),
          abortSignal: request.signal,
          providerOptions: {
            openai: {
              forceReasoning: true,
              reasoningEffort: "low",
              reasoningSummary: "auto",
              store: false,
              include: ["reasoning.encrypted_content"],
            },
          },
        });

        return withLovableAiGatewayRunIdHeader(
          result.toUIMessageStreamResponse({
            originalMessages: body.messages,
            sendReasoning: true,
            onFinish: async ({ responseMessage }) => {
              const { error } = await sb.from("ai_messages").upsert(
                {
                  thread_id: thread.id,
                  user_id: userData.user.id,
                  msg_id: responseMessage.id,
                  role: "assistant",
                  parts: responseMessage.parts as never,
                },
                { onConflict: "thread_id,msg_id" },
              );
              if (error) console.error("save assistant message failed", error.message);
            },
            onError: (e) => {
              const status = (e as { statusCode?: number })?.statusCode;
              if (status === 402) return "Crédits IA épuisés — ajoutez des crédits pour continuer.";
              if (status === 429) return "Trop de requêtes, réessayez dans un instant.";
              return e instanceof Error ? e.message : "Erreur IA";
            },
          }),
          runIdFetch,
        );
      })()),
    },
  },
});
