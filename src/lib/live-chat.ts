import { useEffect, useState } from "react";
import type { User } from "@supabase/supabase-js";
import { supabase } from "@/integrations/supabase/client";

export type LiveMember = { user_id: string; display_name: string; role: string };
export type LiveMessage = { id: string; user_id: string; display_name: string; body: string; created_at: string };

/** Readable name for the audience list and chat: profile name, else the e-mail before "@". */
export function liveDisplayName(user: Pick<User, "email" | "user_metadata"> | null | undefined) {
  const meta = user?.user_metadata ?? {};
  const name = String(meta["full_name"] ?? meta["display_name"] ?? meta["name"] ?? "").trim();
  return (name || (user?.email ?? "").split("@")[0] || "Fidèle").slice(0, 80);
}

/** Approved participants of a room, refreshed whenever someone joins or is admitted. */
export function useLiveAudience(roomId: string | null) {
  const [members, setMembers] = useState<LiveMember[]>([]);
  useEffect(() => {
    if (!roomId) return;
    let active = true;
    const load = () => void supabase.from("live_members").select("user_id, display_name, role")
      .eq("room_id", roomId).eq("status", "approved").order("created_at")
      .then(({ data }) => { if (active && data) setMembers(data); });
    load();
    const channel = supabase.channel(`live-members-${roomId}-${Math.random().toString(36).slice(2)}`)
      .on("postgres_changes", { event: "*", schema: "public", table: "live_members", filter: `room_id=eq.${roomId}` }, load)
      .subscribe();
    return () => { active = false; void supabase.removeChannel(channel); };
  }, [roomId]);
  return members;
}

/** Live chat messages of a room (latest 200), with instant arrivals. */
export function useLiveChat(roomId: string | null) {
  const [messages, setMessages] = useState<LiveMessage[]>([]);
  useEffect(() => {
    if (!roomId) return;
    let active = true;
    void supabase.from("live_messages").select("id, user_id, display_name, body, created_at")
      .eq("room_id", roomId).order("created_at", { ascending: false }).limit(200)
      .then(({ data }) => { if (active && data) setMessages(data.reverse()); });
    const channel = supabase.channel(`live-chat-${roomId}-${Math.random().toString(36).slice(2)}`)
      .on("postgres_changes", { event: "INSERT", schema: "public", table: "live_messages", filter: `room_id=eq.${roomId}` }, (payload) => {
        const row = payload.new as LiveMessage;
        setMessages((list) => (list.some((m) => m.id === row.id) ? list : [...list, row].slice(-200)));
      })
      .subscribe();
    return () => { active = false; void supabase.removeChannel(channel); };
  }, [roomId]);
  const send = async (body: string, displayName: string) => {
    const text = body.trim().slice(0, 500);
    if (!roomId || !text) return;
    const { data, error } = await supabase.from("live_messages")
      .insert({ room_id: roomId, body: text, display_name: displayName })
      .select("id, user_id, display_name, body, created_at").single();
    if (error) throw error;
    setMessages((list) => (list.some((m) => m.id === data.id) ? list : [...list, data]));
  };
  return { messages, send };
}

export type LiveRequest = { user_id: string; display_name: string };

/** Pending access requests of a room, visible to its owner only (RLS). */
export function useLiveRequests(roomId: string | null) {
  const [requests, setRequests] = useState<LiveRequest[]>([]);
  useEffect(() => {
    if (!roomId) return;
    let active = true;
    const load = () => void supabase.from("live_members").select("user_id, display_name")
      .eq("room_id", roomId).eq("status", "pending").order("created_at")
      .then(({ data }) => { if (active && data) setRequests(data); });
    load();
    const channel = supabase.channel(`live-requests-${roomId}-${Math.random().toString(36).slice(2)}`)
      .on("postgres_changes", { event: "*", schema: "public", table: "live_members", filter: `room_id=eq.${roomId}` }, load)
      .subscribe();
    return () => { active = false; void supabase.removeChannel(channel); };
  }, [roomId]);
  return requests;
}

export async function decideLiveRequest(roomId: string, userId: string, approve: boolean) {
  const { error } = await supabase.rpc("decide_live_member", { p_room: roomId, p_user: userId, p_status: approve ? "approved" : "denied" });
  if (error) throw error;
}
