import { supabase } from "@/integrations/supabase/client";
import { PROJECTION_PUBLIC_ORIGIN } from "./projection-remote";

export type LiveRoom = { id: string; code: string; title: string };

/** Public link for a live room code; always the published site, never a local address. */
export function liveShareUrl(code: string) {
  return new URL(`/live/${encodeURIComponent(code)}`, PROJECTION_PUBLIC_ORIGIN).href;
}

/** Reuse the owner's open room, or create one: code and link are always generated automatically. */
export async function ensureLiveRoom(ownerId: string, title: string): Promise<LiveRoom> {
  const { data: existing, error } = await supabase
    .from("live_rooms")
    .select("id, code, title")
    .eq("owner_id", ownerId)
    .neq("status", "ended")
    .order("created_at", { ascending: false })
    .limit(1)
    .maybeSingle();
  if (error) throw error;
  if (existing) return existing;
  const { data: previous } = await supabase.from("live_rooms").select("title, standby")
    .eq("owner_id", ownerId).eq("status", "ended").order("created_at", { ascending: false }).limit(1).maybeSingle();
  title = previous?.title || title;
  const { data, error: createError } = await supabase.rpc("create_live_room", { p_title: title, p_listed: true });
  if (createError) throw createError;
  const created = data as { id: string; code: string };
  if (previous?.standby) {
    const { data: saved, error: saveError } = await supabase.rpc("save_live_standby", { p_room: created.id, p_standby: previous.standby });
    if (saveError || !saved) throw saveError ?? new Error("Visual was not restored");
  }
  return { ...created, title };
}

export async function endLiveRoom(id: string) {
  const { error } = await supabase.rpc("set_live_status", { p_room: id, p_status: "ended" });
  if (error) throw error;
}

/** Stopping is terminal: a later broadcast must use a fresh room and invitation. */
export async function setLiveRoomOnAir(id: string, onAir: boolean) {
  const { data, error } = await supabase.rpc("set_live_status", { p_room: id, p_status: onAir ? "live" : "ended" });
  if (error) throw error;
  if (!data) throw new Error("Live status was not changed");
}
