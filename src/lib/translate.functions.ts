import { createServerFn } from "@tanstack/react-start";
import { z } from "zod";

const LANGS: Record<string, string> = {
  fr: "français", en: "anglais", es: "espagnol", pt: "portugais",
  ln: "lingala", sw: "kiswahili", kg: "kikongo", lu: "tshiluba",
};

type Out = { definition: string | null; kjvDef: string | null; derivation: string | null; translated: boolean };

function hasCompleteTranslation(
  original: Pick<Out, "definition" | "kjvDef" | "derivation">,
  translated: Pick<Out, "definition" | "kjvDef" | "derivation">,
) {
  return (!original.definition || !!translated.definition)
    && (!original.kjvDef || !!translated.kjvDef)
    && (!original.derivation || !!translated.derivation);
}

/** Streams a Responses call and returns the accumulated output text. */
async function askAi(apiKey: string, system: string, user: string): Promise<string | null> {
  const res = await fetch("https://ai.gateway.lovable.dev/v1/responses", {
    method: "POST",
    headers: { "Content-Type": "application/json", "Lovable-API-Key": apiKey, Authorization: `Bearer ${apiKey}`, "X-Lovable-AIG-SDK": "fetch" },
    body: JSON.stringify({
      model: "openai/gpt-6-astra",
      stream: true,
      store: false,
      reasoning: { effort: "low" },
      instructions: system,
      input: [{ role: "user", content: user }],
    }),
  });
  if (!res.ok || !res.body) {
    console.error("strong translate failed", res.status, await res.text().catch(() => ""));
    return null;
  }
  const reader = res.body.getReader();
  const dec = new TextDecoder();
  let buf = "", out = "";
  for (;;) {
    const { done, value } = await reader.read();
    if (done) break;
    buf += dec.decode(value, { stream: true });
    let i;
    while ((i = buf.indexOf("\n")) >= 0) {
      const line = buf.slice(0, i).trim();
      buf = buf.slice(i + 1);
      if (!line.startsWith("data:")) continue;
      const payload = line.slice(5).trim();
      if (!payload || payload === "[DONE]") continue;
      try {
        const ev = JSON.parse(payload) as { type?: string; delta?: string };
        if (ev.type === "response.output_text.delta" && ev.delta) out += ev.delta;
      } catch { /* partial */ }
    }
  }
  return out;
}

/** Translates every explanatory Strong field into the UI language and caches it for everyone. */
export const translateStrong = createServerFn({ method: "POST" })
  .inputValidator((data) =>
    z.object({
      id: z.string().regex(/^[GH]\d{1,5}[a-z]?$/),
      locale: z.enum(["fr", "en", "es", "pt", "ln", "sw", "kg", "lu"]),
    }).parse(data),
  )
  .handler(async ({ data: input }): Promise<Out> => {
    const { supabaseAdmin } = await import("@/integrations/supabase/client.server");
    const { data: row } = await supabaseAdmin
      .from("strongs")
      .select("definition,kjv_def,derivation,definition_fr,kjv_def_fr,derivation_fr,i18n")
      .eq("id", input.id)
      .maybeSingle();
    const orig: Out = { definition: row?.definition ?? null, kjvDef: row?.kjv_def ?? null, derivation: row?.derivation ?? null, translated: false };
    if (!row || input.locale === "en") return orig;
    const french = { definition: row.definition_fr, kjvDef: row.kjv_def_fr, derivation: row.derivation_fr };
    if (input.locale === "fr" && hasCompleteTranslation(orig, french)) {
      return { ...french, translated: true };
    }
    const cache = (row.i18n ?? {}) as Record<string, { definition: string | null; kjvDef: string | null; derivation: string | null }>;
    const hit = cache[input.locale];
    if (hit && hasCompleteTranslation(orig, hit)) return { ...hit, translated: true };
    if (!orig.definition && !orig.kjvDef && !orig.derivation) return orig;
    // Only signed-in users may trigger paid AI translation; only content staff may update the shared dictionary.
    const { getOptionalUserId } = await import("./optional-auth.server");
    const userId = await getOptionalUserId();
    if (!userId) return orig;
    const apiKey = process.env["LOVABLE_API_KEY"];
    if (!apiKey) return orig;
    const target = LANGS[input.locale] ?? "français";
    try {
      const raw = await askAi(
        apiKey,
        `Tu traduis toute la partie explicative d'une fiche du dictionnaire Strong (grec/hébreu biblique) de l'anglais vers le ${target}. Traduis intégralement et naturellement la définition, l'étymologie/racine et tous les sens anglais associés à la King James, sans ajouter ni retirer d'information. Garde intacts les numéros Strong (ex. H430, G26), les mots hébreux/grecs, les translittérations et les indications grammaticales codées. Ne laisse aucun segment explicatif en anglais. Réponds UNIQUEMENT en JSON strict : {"definition":...,"kjvDef":...,"derivation":...} (null si l'entrée est null).`,
        JSON.stringify({ id: input.id, definition: orig.definition, kjvDef: orig.kjvDef, derivation: orig.derivation }),
      );
      const m = raw?.match(/\{[\s\S]*\}/);
      if (!m) return orig;
      // Only AI output derived from the stored English entry is accepted; validate shape and size.
      const field = z.string().max(8000).nullable().optional();
      const parsed = z.object({ definition: field, kjvDef: field, derivation: field }).safeParse(JSON.parse(m[0]));
      if (!parsed.success) return orig;
      const p = parsed.data;
      const out: Out = {
        definition: p.definition ?? orig.definition,
        kjvDef: p.kjvDef ?? orig.kjvDef,
        derivation: p.derivation ?? orig.derivation,
        translated: true,
      };
      const entry = { definition: out.definition, kjvDef: out.kjvDef, derivation: out.derivation };
      const { data: staffRoles } = await supabaseAdmin
        .from("user_roles")
        .select("role")
        .eq("user_id", userId)
        .in("role", ["super_admin", "admin", "content_manager"]);
      if (!staffRoles?.length) return out;
      // Only verified content staff persist missing translations to the shared dictionary table.
      const { data: fresh } = await supabaseAdmin.from("strongs").select("definition_fr,kjv_def_fr,derivation_fr,i18n").eq("id", input.id).maybeSingle();
      const freshCache = (fresh?.i18n ?? {}) as typeof cache;
      const already = input.locale === "fr"
        ? !!fresh && hasCompleteTranslation(orig, { definition: fresh.definition_fr, kjvDef: fresh.kjv_def_fr, derivation: fresh.derivation_fr })
        : !!freshCache[input.locale] && hasCompleteTranslation(orig, freshCache[input.locale]!);
      if (already) return out;
      await supabaseAdmin.from("strongs")
        .update(input.locale === "fr"
          ? { definition_fr: out.definition, kjv_def_fr: out.kjvDef, derivation_fr: out.derivation, i18n: { ...freshCache, fr: entry } }
          : { i18n: { ...freshCache, [input.locale]: entry } })
        .eq("id", input.id);
      return out;
    } catch (e) {
      console.error("strong translate error", e);
      return orig;
    }
  });
