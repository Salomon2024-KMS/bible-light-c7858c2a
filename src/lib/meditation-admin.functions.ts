import { createServerFn } from "@tanstack/react-start";
import { z } from "zod";
import { requireSupabaseAuth } from "@/integrations/supabase/auth-middleware";
import { audit, requirePerm } from "./admin-auth.server";

const Track = z.object({
  id: z.string().trim().min(1).max(80).regex(/^[a-z0-9-]+$/),
  title: z.string().trim().max(160),
  artist: z.string().trim().max(80).default("BIBLE LIGHT"),
  url: z.string().trim().max(1000),
  minutes: z.number().int().min(0).max(1440),
  sort: z.number().int().min(0).max(100000),
  active: z.boolean(),
  builtin: z.boolean(),
});

/** Create or update a meditation track (built-in overrides or new tracks). Audited. */
export const saveMeditationTrack = createServerFn({ method: "POST" })
  .middleware([requireSupabaseAuth])
  .inputValidator((d) => Track.parse(d))
  .handler(async ({ data, context }) => {
    const s = await requirePerm(context, "content");
    if (!data.builtin && !data.url) throw new Error("URL ou fichier audio requis");
    const { supabaseAdmin } = await import("@/integrations/supabase/client.server");
    const { error } = await supabaseAdmin.from("meditation_tracks").upsert(data);
    if (error) throw new Error(error.message);
    await audit(context, s.email, "meditation.save", data.id, { title: data.title, active: data.active });
    return { ok: true };
  });

export const deleteMeditationTrack = createServerFn({ method: "POST" })
  .middleware([requireSupabaseAuth])
  .inputValidator((d) => z.object({ id: z.string().min(1).max(80) }).parse(d))
  .handler(async ({ data, context }) => {
    const s = await requirePerm(context, "content");
    const { supabaseAdmin } = await import("@/integrations/supabase/client.server");
    const { data: row } = await supabaseAdmin.from("meditation_tracks").select("url").eq("id", data.id).maybeSingle();
    const { error } = await supabaseAdmin.from("meditation_tracks").delete().eq("id", data.id);
    if (error) throw new Error(error.message);
    if (row?.url?.startsWith("storage:")) await supabaseAdmin.storage.from("meditation-audio").remove([row.url.slice(8)]);
    await audit(context, s.email, "meditation.delete", data.id);
    return { ok: true };
  });

/** Public: short-lived listening URL for an active stored track (the bucket itself stays private, no listing). */
export const getMeditationAudioUrl = createServerFn({ method: "POST" })
  .inputValidator((d) => z.object({ path: z.string().trim().min(1).max(300).regex(/^[a-zA-Z0-9._/-]+$/).refine((p) => !p.includes("..") && !p.startsWith("/")) }).parse(d))
  .handler(async ({ data }) => {
    const { supabaseAdmin } = await import("@/integrations/supabase/client.server");
    const { data: row } = await supabaseAdmin.from("meditation_tracks").select("id").eq("url", `storage:${data.path}`).eq("active", true).maybeSingle();
    if (!row) return { url: null as string | null };
    // Short 5-minute signed URL so deactivated or removed tracks expire promptly; the player refreshes on demand while active.
    const { data: signed } = await supabaseAdmin.storage.from("meditation-audio").createSignedUrl(data.path, 60 * 5);
    return { url: signed?.signedUrl ?? null };
  });
