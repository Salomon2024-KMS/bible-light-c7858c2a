import { useCallback, useEffect, useRef, useState } from "react";
import type { User } from "@supabase/supabase-js";
import { supabase } from "@/integrations/supabase/client";
import { CallMesh, type CallSnapshot, type ModerationAction } from "@/lib/group-call";
import { liveDisplayName } from "@/lib/live-chat";

export type CallPhase = "idle" | "joining" | "joined" | "missing" | "full" | "ended" | "removed";
type OpenCall = Extract<CallSnapshot, { status: "open" }>;
const SYNC_MS = 1500;

function avatarOf(user: User) {
  const meta = user.user_metadata ?? {};
  const pic = String(meta["avatar_url"] ?? meta["picture"] ?? "");
  return /^https:\/\//.test(pic) && pic.length <= 500 ? pic : "";
}

/** One participant's side of a group audio call: room state, audio links and the local microphone. */
type Mix = { ctx: AudioContext; out: MediaStreamAudioDestinationNode; mic: MediaStreamAudioSourceNode | null; music: MediaStreamAudioSourceNode | null };

/** `music` is the moderator's background music; it travels on the moderator's own line, under the voice. */
export function useGroupCall(code: string, user: User | null, music: MediaStream | null = null, musicOn = false) {
  const [phase, setPhase] = useState<CallPhase>("idle");
  const [call, setCall] = useState<OpenCall | null>(null);
  const [speaking, setSpeaking] = useState<string[]>([]);
  const [micError, setMicError] = useState(false);
  const [community, setCommunity] = useState<string | null>(null);
  const roomRef = useRef<string | null>(null);
  const meshRef = useRef<CallMesh | null>(null);
  const trackRef = useRef<MediaStreamTrack | null>(null);
  const acquiring = useRef(false);
  const timers = useRef<{ sync?: ReturnType<typeof setTimeout>; level?: ReturnType<typeof setInterval> }>({});
  const active = useRef(false);

  const mixRef = useRef<Mix | null>(null);
  const musicRef = useRef<MediaStream | null>(null);

  /** Sends the microphone alone, or the microphone and the music together while music is playing. */
  const publish = useCallback(() => {
    const mic = trackRef.current;
    const tune = musicRef.current;
    if (!tune) {
      if (mixRef.current) { void mixRef.current.ctx.close().catch(() => {}); mixRef.current = null; }
      meshRef.current?.setTrack(mic);
      return;
    }
    try {
      if (!mixRef.current) {
        const ctx = new AudioContext();
        mixRef.current = { ctx, out: ctx.createMediaStreamDestination(), mic: null, music: null };
      }
      const mix = mixRef.current;
      void mix.ctx.resume().catch(() => {});
      mix.mic?.disconnect(); mix.music?.disconnect();
      mix.mic = mic ? mix.ctx.createMediaStreamSource(new MediaStream([mic])) : null;
      mix.mic?.connect(mix.out);
      mix.music = mix.ctx.createMediaStreamSource(tune);
      mix.music.connect(mix.out);
      meshRef.current?.setTrack(mix.out.stream.getAudioTracks()[0] ?? mic);
    } catch { meshRef.current?.setTrack(mic); }
  }, []);

  const releaseMic = useCallback(() => {
    trackRef.current?.stop();
    trackRef.current = null;
    publish();
  }, [publish]);

  const teardown = useCallback((notify: boolean) => {
    active.current = false;
    clearTimeout(timers.current.sync);
    clearInterval(timers.current.level);
    musicRef.current = null;
    releaseMic();
    meshRef.current?.close();
    meshRef.current = null;
    const room = roomRef.current;
    roomRef.current = null;
    if (notify && room) void supabase.rpc("leave_call", { p_room: room });
  }, [releaseMic]);

  const sync = useCallback(async () => {
    const room = roomRef.current;
    const mesh = meshRef.current;
    if (!room || !mesh || !user || !active.current) return;
    const { data, error } = await supabase.rpc("call_sync", { p_room: room });
    if (!active.current || roomRef.current !== room) return;
    if (error) return; // a network blip keeps the call; the next refresh retries
    const snapshot = data as unknown as CallSnapshot | null;
    if (snapshot) setCommunity(snapshot.community_id ?? null);
    if (!snapshot || snapshot.status !== "open") {
      teardown(false);
      setCall(null);
      setPhase(snapshot?.status === "removed" ? "removed" : "ended");
      return;
    }
    setCall(snapshot);
    mesh.apply(snapshot.participants, snapshot.signals);
    const me = snapshot.participants.find((p) => p.user_id === user.id);
    if (me?.mic_on && !trackRef.current && !acquiring.current) {
      acquiring.current = true;
      try {
        const stream = await navigator.mediaDevices.getUserMedia({ audio: { echoCancellation: true, noiseSuppression: true, autoGainControl: true } });
        const track = stream.getAudioTracks()[0] ?? null;
        if (!active.current || !track) { track?.stop(); return; }
        trackRef.current = track;
        publish();
        setMicError(false);
      } catch {
        setMicError(true);
        await supabase.rpc("set_call_state", { p_room: room, p_mic: false, p_hand: Boolean(me.hand_raised_at) });
      } finally { acquiring.current = false; }
    } else if (me && !me.mic_on && trackRef.current && !acquiring.current) {
      releaseMic();
    }
  }, [user, teardown, releaseMic, publish]);

  const loop = useCallback(async () => {
    await sync().catch(() => {});
    if (active.current) timers.current.sync = setTimeout(() => void loop(), SYNC_MS);
  }, [sync]);

  /** Must be called from a tap so the phone allows sound. */
  const join = useCallback(async () => {
    if (!user || active.current) return;
    setPhase("joining");
    const { data, error } = await supabase.rpc("join_call", { p_code: code, p_name: liveDisplayName(user), p_avatar: avatarOf(user) });
    if (error || !data) { setPhase(error?.message.includes("call_full") ? "full" : error?.message.includes("call_removed") ? "removed" : "missing"); return; }
    roomRef.current = data as string;
    meshRef.current = new CallMesh(roomRef.current, user.id);
    active.current = true;
    setPhase("joined");
    timers.current.level = setInterval(() => {
      const next = meshRef.current?.speaking() ?? [];
      setSpeaking((prev) => (prev.length === next.length && prev.every((id, i) => id === next[i]) ? prev : next));
    }, 300);
    void loop();
  }, [user, code, loop]);

  const me = call?.participants.find((p) => p.user_id === user?.id) ?? null;

  const setState = useCallback(async (mic: boolean, hand: boolean) => {
    const room = roomRef.current;
    if (!room) return;
    await supabase.rpc("set_call_state", { p_room: room, p_mic: mic, p_hand: hand });
    await sync();
  }, [sync]);

  const toggleMic = useCallback(() => { if (me) { setMicError(false); void setState(!me.mic_on, Boolean(me.hand_raised_at)); } }, [me, setState]);
  const toggleHand = useCallback(() => { if (me) void setState(me.mic_on, !me.hand_raised_at); }, [me, setState]);
  const moderate = useCallback(async (action: ModerationAction, target?: string) => {
    const room = roomRef.current;
    if (!room || !user) return;
    await supabase.rpc("moderate_call", { p_room: room, p_action: action, p_user: target ?? user.id });
    await sync();
  }, [user, sync]);
  const leave = useCallback(async () => {
    const room = roomRef.current;
    teardown(false);
    setCall(null);
    setPhase("idle");
    // Wait for the departure to be recorded: the last person leaving closes the call for everyone.
    if (room) await supabase.rpc("leave_call", { p_room: room });
  }, [teardown]);

  // Listeners are told the music is on, so they keep the moderator's line open even with a closed microphone.
  const sharing = phase === "joined" && me?.role === "host" && musicOn && Boolean(music);
  useEffect(() => {
    const room = roomRef.current;
    if (phase !== "joined" || !room) return;
    musicRef.current = sharing ? music : null;
    publish();
    void supabase.rpc("set_call_music", { p_room: room, p_on: sharing });
  }, [phase, sharing, music, publish]);

  useEffect(() => {
    const bye = () => teardown(true);
    window.addEventListener("pagehide", bye);
    return () => { window.removeEventListener("pagehide", bye); teardown(true); };
  }, [teardown]);

  return { phase, call, me, speaking, micError, community, join, leave, toggleMic, toggleHand, moderate };
}
