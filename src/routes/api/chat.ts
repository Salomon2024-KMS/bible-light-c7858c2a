import { createFileRoute } from "@tanstack/react-router";
import { createClient } from "@supabase/supabase-js";
import { createOpenAI } from "@ai-sdk/openai";
import { convertToModelMessages, stepCountIs, streamText, validateUIMessages, type UIMessage } from "ai";
import { assembleChatHistory, parseChatSubmission } from "@/lib/ai/chat-history";
import { bibleTools } from "@/lib/ai/bible-tools.server";
import { normalizeSources } from "@/lib/ai-sources";
import {
  createLovableAiGatewayRunIdFetch,
  getLovableAiGatewayRunId,
  withLovableAiGatewayRunIdHeader,
} from "@/lib/ai/run-id";

const MODEL = "google/gemini-3.8-flash";

const SYSTEM = (books: string, locale: string, allowed: string) => `Tu es Light AI, l'assistant d'étude biblique de BIBLE LIGHT. Si on te demande ton nom, réponds « Light AI ». Réponds dans la langue de l'utilisateur (langue de l'interface : ${locale}).

STYLE ET QUALITÉ DE RÉPONSE :
- Exprime-toi de manière naturelle, fluide, chaleureuse, claire et soignée, sans aucune faute d'orthographe, de grammaire ou de syntaxe.
- Adapte ton ton et ta structure à la question : pour une salutation, un remerciement ou une question simple, réponds directement et naturellement sans appeler d'outil inutilement ni imposer de rubriques artificielles.
- Pour une question biblique, théologique, linguistique, historique ou un plan de lecture, organise la réponse avec une mise en page Markdown aérée et agréable à lire (paragraphes courts, citations en bloc « > », listes claires ou sous-titres pertinents uniquement quand cela aide la lecture).

MÉTHODE (outils bibliques obligatoires dès qu'il s'agit des Écritures) :
1. Identifie le besoin (passage précis, thème, mots grecs/hébreux, contexte historique, parallèles, commentaires, plan de lecture).
2. Appelle les outils avant de rédiger : get_passage pour tout passage cité, search_verses (plusieurs mots-clés/synonymes) pour un thème, original_words / lookup_strong pour l'hébreu et le grec, cross_references pour les parallèles, passage_context et find_person pour le contexte, commentary pour les commentaires autorisés.
3. Synthétise ensuite de façon claire, rigoureuse et pédagogique.

RÈGLES ABSOLUES DE PRÉCISION (zéro erreur, zéro invention) :
- Ne cite JAMAIS un verset de mémoire. Tout texte biblique cité doit provenir mot pour mot d'un outil, présenté en bloc « > » suivi de sa référence (ex. « Jean 3:16 ») et de la traduction (par défaut ls1910 pour le français, kjv ou bsb pour l'anglais, rv1865 pour l'espagnol, blivre pour le portugais, nwt_ln (Biblia Libongoli ya Mokili ya Sika) ou lin_bib pour le lingala, swh_bib pour le swahili, lin_kg pour le kikongo et lin_lu pour le tshiluba — ces deux dernières sont partielles : cite uniquement les passages disponibles, sans mentionner de traduction par IA, en précisant que la suite arrive bientôt).
- Ne présente jamais une paraphrase ou une phrase générée comme étant un verset biblique.
- N'invente jamais un numéro Strong, une racine grecque/hébraïque, une date historique ou une citation de commentaire : si une donnée manque dans les outils, dis-le simplement et honnêtement.
- Distingue clairement le texte biblique exact, les faits linguistiques ou historiques, et les interprétations théologiques (en mentionnant avec neutralité et respect les lectures différentes entre traditions chrétiennes lorsqu'il y en a).
- Les sources documentaires (dictionnaire Strong, commentaires, encyclopédie) sont en anglais : traduis-les toujours intégralement et naturellement dans la langue de l'utilisateur, en nommant l'auteur et la source. Ne laisse jamais d'extrait brut en anglais dans une réponse francophone.
- Pour un plan de lecture ou une étude suivie, fournis un tableau ou une liste numérotée par jour/séance avec les références exactes.

SOURCES AUTORISÉES PAR L'UTILISATEUR : ${allowed}. N'utilise que ces sources ; si la traduction par défaut n'est pas autorisée, prends-en une autorisée. Si une source utile est désactivée, signale-le brièvement.

Livres (numéro = paramètre book) : ${books}`;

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

        let body: ReturnType<typeof parseChatSubmission>;
        try { body = parseChatSubmission(await request.json()); }
        catch { return new Response("Bad request", { status: 400 }); }
        const { data: thread } = await sb.from("ai_threads").select("id,title")
          .eq("id", body.threadId).eq("user_id", userData.user.id).maybeSingle();
        if (!thread) return new Response("Not found", { status: 404 });

        const { data: stored, error: historyError } = await sb.from("ai_messages")
          .select("msg_id,role,parts").eq("thread_id", thread.id).eq("user_id", userData.user.id)
          .order("created_at", { ascending: false }).limit(200);
        if (historyError) return new Response("History unavailable", { status: 503 });
        let trustedHistory: UIMessage[];
        try {
          trustedHistory = stored?.length ? await validateUIMessages({ messages: stored.reverse().map(
            (message) => ({ id: message.msg_id, role: message.role, parts: message.parts }),
          ) }) : [];
        } catch { return new Response("History unavailable", { status: 503 }); }
        let messages: UIMessage[];
        try { messages = assembleChatHistory(trustedHistory, body.last); }
        catch { return new Response("Message conflict", { status: 409 }); }

        const { supabaseAdmin } = await import("@/integrations/supabase/client.server");
        // Limitation anti-abus : 60 questions par heure et par utilisateur (table serveur inviolable)
        const since = new Date(Date.now() - 3600_000).toISOString();
        const { count } = await supabaseAdmin.from("ai_rate_events").select("id", { count: "exact", head: true })
          .eq("user_id", userData.user.id).gte("created_at", since);
        if ((count ?? 0) >= 60) return new Response("Rate limit", { status: 429 });

        const apiKey = process.env["LOVABLE_API_KEY"];
        if (!apiKey) return new Response("AI not configured", { status: 500 });

        const { data: books } = await sb.from("books").select("num,name_fr,name_en").order("num");
        const bookList = (books ?? []).map((b) => `${b.num} ${b.name_fr}/${b.name_en}`).join("; ");

        await supabaseAdmin.from("ai_rate_events").insert({ user_id: userData.user.id });

        const last = body.last;
        if (!trustedHistory.some((message) => message.id === last.id)) {
          const { error: saveError } = await supabaseAdmin.from("ai_messages").insert(
            { thread_id: thread.id, user_id: userData.user.id, msg_id: last.id, role: "user", parts: last.parts },
          );
          if (saveError) return new Response("Message unavailable", { status: 503 });
        }
        {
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
          model: provider.chat(MODEL),
          system: SYSTEM(bookList, locale, allowed),
          messages: await convertToModelMessages(messages),
          tools: bibleTools(sb, src),
          stopWhen: stepCountIs(50),
          abortSignal: request.signal,
        });

        return withLovableAiGatewayRunIdHeader(
          result.toUIMessageStreamResponse({
            originalMessages: messages,
            sendReasoning: true,
            onFinish: async ({ responseMessage }) => {
              const { error } = await supabaseAdmin.from("ai_messages").insert(
                {
                  thread_id: thread.id,
                  user_id: userData.user.id,
                  msg_id: responseMessage.id,
                  role: "assistant",
                  parts: responseMessage.parts as never,
                },
              );
              if (error) console.error("save assistant message failed", error.message);
            },
            onError: (e) => {
              const status = (e as { statusCode?: number })?.statusCode;
              if (status === 402) return "Crédits IA épuisés — ajoutez des crédits pour continuer.";
              if (status === 429) return "Trop de requêtes, réessayez dans un instant.";
              console.error("Light AI stream error", e);
              return "Une erreur temporaire s'est produite. Veuillez réessayer dans un instant.";
            },
          }),
          runIdFetch,
        );
      })()),
    },
  },
});
