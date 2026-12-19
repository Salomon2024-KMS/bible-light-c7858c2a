import { useEffect, useState } from "react";
import type { User } from "@supabase/supabase-js";
import { supabase } from "@/integrations/supabase/client";

export type LiveMember = { user_id: string; display_name: string; role: string };
export type LiveMessage = {
  id: string; user_id: string; display_name: string; avatar_url?: string | null; body: string; created_at: string;
  kind?: string; ref?: string | null; edited_at?: string | null; meta?: { seconds?: number; peaks?: number[] } | null;
};
export type LiveVoiceClip = { blob: Blob; ext: string; seconds: number; peaks: number[] };
const MESSAGE_FIELDS = "id, user_id, display_name, avatar_url, body, created_at, kind, ref, meta, edited_at";
export const LIVE_VOICE_BUCKET = "live-voice";
export const LIVE_VOICE_MAX_SECONDS = 120;
export const isLiveVoice = (message: Pick<LiveMessage, "kind">) => message.kind === "audio";

/** Only the author corrects a written message; a voice message is never rewritten. */
export function canEditLiveMessage(message: Pick<LiveMessage, "user_id" | "kind">, userId: string | undefined) {
  return Boolean(userId) && message.user_id === userId && !isLiveVoice(message);
}

/** Only the preacher puts a listener's voice message on air, and only by choosing it. */
export function canAirLiveVoice(message: Pick<LiveMessage, "kind">, isBroadcaster: boolean) {
  return isBroadcaster && isLiveVoice(message);
}

async function chatAvatar() {
  const { data: auth } = await supabase.auth.getSession();
  const meta = auth.session?.user.user_metadata ?? {};
  const pic = String(meta["avatar_url"] ?? meta["picture"] ?? "");
  let avatar_url = /^https:\/\//.test(pic) && pic.length <= 1000 ? pic : null;
  const email = auth.session?.user.email?.trim().toLowerCase();
  if (!avatar_url && email) {
    // Gravatar (SHA-256 of the e-mail): a 404 falls back to the coloured initial in UserAvatar.
    const digest = await crypto.subtle.digest("SHA-256", new TextEncoder().encode(email));
    const hex = Array.from(new Uint8Array(digest), (b) => b.toString(16).padStart(2, "0")).join("");
    avatar_url = `https://gravatar.com/avatar/${hex}?s=96&d=404`;
  }
  return { avatar_url, userId: auth.session?.user.id };
}

/** Readable name for the audience list and chat: profile name, else the e-mail before "@". */
export function liveDisplayName(user: Pick<User, "email" | "user_metadata"> | null | undefined) {
  const meta = user?.user_metadata ?? {};
  const name = String(meta["full_name"] ?? meta["display_name"] ?? meta["name"] ?? "").trim();
  return (name || (user?.email ?? "").split("@")[0] || "Fidèle").slice(0, 80);
}

/** Approved participants of a room, refreshed whenever someone joins or is admitted. */
export function useLiveMembers(roomId: string | null) {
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

/** Active devices are separate from durable invitations; the server deduplicates users. */
export function useLiveAudience(roomId: string | null) {
  const [result, setResult] = useState<{ roomId: string; members: LiveMember[] } | null>(null);
  useEffect(() => {
    if (!roomId) return;
    let active = true;
    let timer: ReturnType<typeof setTimeout>;
    const load = async () => {
      const { data, error } = await supabase.rpc("current_live_audience", { p_room: roomId });
      if (!active) return;
      setResult({ roomId, members: error ? [] : data ?? [] });
      timer = setTimeout(() => void load(), 5000);
    };
    void load();
    return () => { active = false; clearTimeout(timer); };
  }, [roomId]);
  return result?.roomId === roomId ? result.members : [];
}

/** One lease per page: closing one tab must not disconnect another tab. */
export function useLivePresence(roomId: string | null, userId: string | undefined, enabled: boolean) {
  useEffect(() => {
    if (!roomId || !userId || !enabled) return;
    const session = crypto.randomUUID();
    let active = true;
    let timer: ReturnType<typeof setTimeout>;
    const leave = () => supabase.rpc("touch_live_presence", { p_room: roomId, p_session: session, p_leave: true });
    const touch = async () => {
      await supabase.rpc("touch_live_presence", { p_room: roomId, p_session: session, p_leave: false });
      if (!active) { await leave(); return; }
      timer = setTimeout(() => void touch(), 10000);
    };
    const exit = () => { active = false; clearTimeout(timer); void leave(); };
    const restore = () => { if (!active) { active = true; void touch(); } };
    window.addEventListener("pagehide", exit);
    window.addEventListener("pageshow", restore);
    void touch();
    return () => {
      window.removeEventListener("pagehide", exit);
      window.removeEventListener("pageshow", restore);
      exit();
    };
  }, [roomId, userId, enabled]);
}

export function useLiveRoomStatus(roomId: string | null) {
  const [result, setResult] = useState<{ roomId: string; status: string } | null>(null);
  useEffect(() => {
    if (!roomId) return;
    let active = true;
    let timer: ReturnType<typeof setTimeout>;
    const load = async () => {
      const { data } = await supabase.from("live_rooms").select("status").eq("id", roomId).maybeSingle();
      if (!active) return;
      setResult({ roomId, status: data?.status ?? "ended" });
      timer = setTimeout(() => void load(), 1000);
    };
    void load();
    return () => { active = false; clearTimeout(timer); };
  }, [roomId]);
  return result?.roomId === roomId ? result.status : null;
}

export function useLiveRoomOnAir(roomId: string | null) {
  return useLiveRoomStatus(roomId) === "live";
}

/** Live chat messages of a room (latest 200), with instant arrivals. */
export function useLiveChat(roomId: string | null) {
  const status = useLiveRoomStatus(roomId);
  const activeRoom = status === "live" ? roomId : null;
  const [result, setResult] = useState<{ roomId: string; messages: LiveMessage[] } | null>(null);
  const messages = result?.roomId === activeRoom ? result.messages : [];
  const setMessages = (update: (list: LiveMessage[]) => LiveMessage[]) => {
    if (activeRoom) setResult(previous => ({ roomId: activeRoom, messages: update(previous?.roomId === activeRoom ? previous.messages : []) }));
  };
  useEffect(() => {
    if (!activeRoom) return;
    let active = true;
    const roomId = activeRoom;
    void supabase.from("live_messages").select(MESSAGE_FIELDS)
      .eq("room_id", roomId).order("created_at", { ascending: false }).limit(200)
      .then(({ data }) => { if (active && data) setMessages(() => (data as unknown as LiveMessage[]).reverse()); });
    const channel = supabase.channel(`live-chat-${roomId}-${Math.random().toString(36).slice(2)}`)
      .on("postgres_changes", { event: "*", schema: "public", table: "live_messages", filter: `room_id=eq.${roomId}` }, (payload) => {
        if (!active || payload.eventType === "DELETE") return;
        const row = payload.new as LiveMessage;
        // A corrected message replaces the earlier wording in place.
        setMessages((list) => (list.some((m) => m.id === row.id) ? list.map((m) => (m.id === row.id ? { ...m, ...row } : m)) : [...list, row].slice(-200)));
      })
      .subscribe();
    return () => { active = false; void supabase.removeChannel(channel); };
  }, [activeRoom]);
  const send = async (body: string, displayName: string) => {
    const text = body.trim().slice(0, 500);
    if (!activeRoom || !text) return;
    const { avatar_url } = await chatAvatar();
    const { data, error } = await supabase.from("live_messages")
      .insert({ room_id: activeRoom, body: text, display_name: displayName, avatar_url })
      .select(MESSAGE_FIELDS).single();
    if (error) throw error;
    const row = data as unknown as LiveMessage;
    setMessages((list) => (list.some((m) => m.id === row.id) ? list : [...list, row]));
  };
  const edit = async (id: string, body: string) => {
    const text = body.trim().slice(0, 500);
    if (!text) return;
    const { data, error } = await supabase.rpc("edit_live_message", { p_message: id, p_body: text });
    if (error || !data) throw error ?? new Error("Message was not changed");
    setMessages((list) => list.map((m) => (m.id === id ? { ...m, body: text, edited_at: new Date().toISOString() } : m)));
  };
  const sendVoice = async (clip: LiveVoiceClip, displayName: string) => {
    if (!activeRoom) throw new Error("off air");
    const { avatar_url, userId } = await chatAvatar();
    if (!userId) throw new Error("auth");
    const path = `${activeRoom}/${userId}/${crypto.randomUUID()}.${clip.ext}`;
    const uploaded = await supabase.storage.from(LIVE_VOICE_BUCKET).upload(path, clip.blob, { contentType: clip.blob.type || "audio/webm" });
    if (uploaded.error) throw uploaded.error;
    const { data, error } = await supabase.rpc("send_live_voice", {
      p_room: activeRoom, p_path: path, p_seconds: Math.min(LIVE_VOICE_MAX_SECONDS, clip.seconds), p_peaks: clip.peaks,
      p_name: displayName, p_avatar: avatar_url ?? "",
    });
    if (error || !data) throw error ?? new Error("Voice message was not sent");
    const row = data as unknown as LiveMessage;
    setMessages((list) => (list.some((m) => m.id === row.id) ? list : [...list, row]));
  };
  return { messages, send, edit, sendVoice, onAir: status === "live" };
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
