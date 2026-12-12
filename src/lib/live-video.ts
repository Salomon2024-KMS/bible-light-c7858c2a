import { supabase } from "@/integrations/supabase/client";

/** Public STUN servers: enough for most Wi-Fi/4G; very closed networks would need a TURN relay. */
const ICE: RTCConfiguration = { iceServers: [{ urls: ["stun:stun.l.google.com:19302", "stun:stun1.l.google.com:19302"] }] };
const POLL_MS = 1500;

/** Signalling is non-trickle: wait until candidates are gathered so one SDP row carries everything. */
function gathered(pc: RTCPeerConnection) {
  if (pc.iceGatheringState === "complete") return Promise.resolve();
  return new Promise<void>((resolve) => {
    const done = () => { if (pc.iceGatheringState === "complete") { pc.removeEventListener("icegatheringstatechange", done); resolve(); } };
    pc.addEventListener("icegatheringstatechange", done);
    setTimeout(resolve, 4000);
  });
}

type PeerRow = { id: string; offer: RTCSessionDescriptionInit | null; answer: RTCSessionDescriptionInit | null };

/** Broadcaster side: sends the camera/mic stream to every approved viewer who asked for video. */
export function startLiveBroadcast(roomId: string, getStream: () => MediaStream | null, onViewers?: (n: number) => void) {
  const peers = new Map<string, { pc: RTCPeerConnection; answered: boolean }>();
  let stopped = false;
  const tick = async () => {
    const stream = getStream();
    const { data } = await supabase.from("live_video_peers").select("id, offer, answer").eq("room_id", roomId);
    if (stopped) return;
    const rows = (data ?? []) as unknown as PeerRow[];
    const ids = new Set(rows.map((row) => row.id));
    for (const [id, peer] of peers) if (!ids.has(id)) { peer.pc.close(); peers.delete(id); }
    for (const row of rows) {
      if (stopped) return;
      const known = peers.get(row.id);
      if (!known && row.offer) {
        await supabase.rpc("close_live_video", { p_peer: row.id });
        continue;
      }
      if (!known && !row.offer && stream) {
        const pc = new RTCPeerConnection(ICE);
        peers.set(row.id, { pc, answered: false });
        stream.getTracks().forEach((track) => pc.addTrack(track, stream));
        await pc.setLocalDescription(await pc.createOffer());
        await gathered(pc);
        if (stopped) { pc.close(); return; }
        const local = pc.localDescription;
        if (local) await supabase.rpc("write_live_video", { p_peer: row.id, p_description: { type: local.type, sdp: local.sdp } });
      } else if (known && !known.answered && row.answer) {
        known.answered = true;
        await known.pc.setRemoteDescription(row.answer).catch(() => {});
      }
    }
    onViewers?.([...peers.values()].filter((p) => p.pc.connectionState === "connected").length);
  };
  let timer: ReturnType<typeof setTimeout>;
  const loop = async () => { await tick().catch(() => {}); if (!stopped) timer = setTimeout(loop, POLL_MS); };
  void loop();
  return {
    /** Swap tracks after a camera switch without reconnecting viewers. */
    replaceStream(stream: MediaStream) {
      for (const { pc } of peers.values()) for (const sender of pc.getSenders()) {
        const next = stream.getTracks().find((track) => track.kind === sender.track?.kind);
        if (next) void sender.replaceTrack(next);
      }
    },
    stop() {
      stopped = true; clearTimeout(timer);
      peers.forEach(({ pc }, id) => { pc.close(); void supabase.rpc("close_live_video", { p_peer: id }); });
      peers.clear();
    },
  };
}

/** Viewer side: asks for video, answers the broadcaster's offer and reconnects when the link drops. */
export function watchLiveVideo(roomId: string, onStream: (stream: MediaStream | null) => void) {
  let stopped = false;
  let pc: RTCPeerConnection | null = null;
  let peerId: string | null = null;
  let timer: ReturnType<typeof setTimeout>;
  let disconnected: ReturnType<typeof setTimeout> | undefined;
  const restart = () => {
    clearTimeout(disconnected);
    const old = pc; pc = null;
    if (old) { old.onconnectionstatechange = null; old.close(); }
    const oldId = peerId; peerId = null;
    if (oldId) void supabase.rpc("close_live_video", { p_peer: oldId });
    onStream(null);
    if (!stopped) { clearTimeout(timer); timer = setTimeout(connect, 2000); }
  };
  const connect = async () => {
    try {
      const { data, error } = await supabase.rpc("begin_live_video", { p_room: roomId });
      if (stopped) { if (data) void supabase.rpc("close_live_video", { p_peer: data as string }); return; }
      if (error || !data) throw error;
      peerId = data as string;
      const waitOffer = async (): Promise<void> => {
        if (stopped) return;
        const { data: row } = await supabase.from("live_video_peers").select("offer").eq("id", peerId!).maybeSingle();
        if (stopped) return;
        const offer = (row as { offer: RTCSessionDescriptionInit | null } | null)?.offer;
        if (!offer) { timer = setTimeout(() => void waitOffer().catch(restart), POLL_MS); return; }
        pc = new RTCPeerConnection(ICE);
        pc.ontrack = (event) => onStream(event.streams[0] ?? new MediaStream([event.track]));
        pc.onconnectionstatechange = () => {
          clearTimeout(disconnected);
          if (pc?.connectionState === "disconnected") disconnected = setTimeout(restart, 3000);
          else if (pc && ["failed", "closed"].includes(pc.connectionState)) restart();
        };
        await pc.setRemoteDescription(offer);
        await pc.setLocalDescription(await pc.createAnswer());
        await gathered(pc);
        if (stopped) return;
        const local = pc.localDescription;
        if (local) await supabase.rpc("write_live_video", { p_peer: peerId!, p_description: { type: local.type, sdp: local.sdp } });
      };
      await waitOffer();
    } catch { restart(); }
  };
  void connect();
  return () => {
    stopped = true; clearTimeout(timer); clearTimeout(disconnected);
    if (pc) { pc.onconnectionstatechange = null; pc.close(); }
    if (peerId) void supabase.rpc("close_live_video", { p_peer: peerId });
  };
}
