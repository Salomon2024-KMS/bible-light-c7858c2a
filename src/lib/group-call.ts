import { supabase } from "@/integrations/supabase/client";
import { PROJECTION_PUBLIC_ORIGIN } from "./projection-remote";

/** Direct phone-to-phone audio: beyond this, devices cannot hold one link per participant. */
export const CALL_CAPACITY = 30;

export type CallParticipant = {
  user_id: string;
  session: string;
  display_name: string;
  avatar_url: string | null;
  role: "host" | "member";
  mic_on: boolean;
  /** The moderator is playing background music: their line stays open even with the microphone closed. */
  music_on?: boolean;
  can_speak: boolean;
  hand_raised_at: string | null;
  joined_at: string;
};
export type CallSignal = { from: string; kind: "offer" | "answer"; payload: RTCSessionDescriptionInit };
export type CallSnapshot =
  | { status: "ended"; community_id?: string | null }
  | { status: "removed"; community_id?: string | null }
  | { status: "open"; title: string; code: string; owner_id: string; muted_all: boolean; participants: CallParticipant[]; signals: CallSignal[];
      /** The community this call belongs to, when the reader is one of its members. */
      community_id?: string | null;
      /** Stopping the call for everyone: a community's administrators, or the creator of a meeting outside a community. */
      can_end?: boolean };

/** Hanging up returns to the community's discussion, as a group call does in a chat; other meetings return to the meetings list. */
export function callExit(communityId: string | null | undefined) {
  return communityId ? { to: "/communaute/$id" as const, params: { id: communityId } } : { to: "/appels" as const };
}

/** Raised hands come first, oldest request first, so the moderator sees them at the top of the grid. */
export function orderParticipants(list: CallParticipant[]): CallParticipant[] {
  return [...list].sort((a, b) => {
    if (a.hand_raised_at && b.hand_raised_at) return a.hand_raised_at.localeCompare(b.hand_raised_at);
    if (a.hand_raised_at) return -1;
    if (b.hand_raised_at) return 1;
    if (a.role !== b.role) return a.role === "host" ? -1 : 1;
    return a.joined_at.localeCompare(b.joined_at);
  });
}

/** When the moderator has closed every microphone, only the moderator and whoever was given the floor may speak. */
export function canOpenMic(person: Pick<CallParticipant, "role" | "can_speak">, mutedAll: boolean) {
  return person.role === "host" || !mutedAll || person.can_speak;
}

/** A closed microphone is silenced on every phone, unless that person is playing the meeting's background music. */
export function isHeard(person: Pick<CallParticipant, "mic_on" | "music_on">) {
  return person.mic_on || Boolean(person.music_on);
}

/** Open microphones allowed at once, besides the moderator's. */
export const CALL_SPEAKERS = 30;

/** Hands raised since the previous refresh: each one is announced once to the moderator. */
export function newlyRaisedHands(known: ReadonlySet<string>, list: CallParticipant[]) {
  return list.filter((p) => p.hand_raised_at && !known.has(p.user_id));
}

/** One side of every pair starts the audio link, so two phones never call each other at once. */
export function isCallInitiator(me: string, other: string) {
  return me < other;
}

export type ModerationAction = "mute_all" | "open_all" | "grant" | "revoke" | "lower" | "kick" | "end";

/** What the moderator may do to one person; the moderator's own tile and other moderators get nothing. */
export function moderationChoices(person: Pick<CallParticipant, "role" | "mic_on" | "hand_raised_at">, mutedAll: boolean): ModerationAction[] {
  if (person.role === "host") return [];
  const out: ModerationAction[] = [];
  if (person.hand_raised_at || (mutedAll && !person.mic_on)) out.push("grant");
  if (person.hand_raised_at) out.push("lower");
  if (person.mic_on) out.push("revoke");
  out.push("kick");
  return out;
}

export function callShareUrl(code: string) {
  return new URL(`/appels/${encodeURIComponent(code)}`, PROJECTION_PUBLIC_ORIGIN).href;
}

const ICE: RTCConfiguration = { iceServers: [{ urls: ["stun:stun.l.google.com:19302", "stun:stun1.l.google.com:19302"] }] };

function gathered(pc: RTCPeerConnection) {
  if (pc.iceGatheringState === "complete") return Promise.resolve();
  return new Promise<void>((resolve) => {
    const done = () => { if (pc.iceGatheringState === "complete") { pc.removeEventListener("icegatheringstatechange", done); resolve(); } };
    pc.addEventListener("icegatheringstatechange", done);
    setTimeout(resolve, 4000);
  });
}

type Peer = { pc: RTCPeerConnection; session: string; audio: HTMLAudioElement; answered: boolean };
type Meter = { analyser: AnalyserNode; source: MediaStreamAudioSourceNode; data: Uint8Array<ArrayBuffer> };

/** Audio links between every pair of participants; signalling travels with the room refresh. */
export class CallMesh {
  private peers = new Map<string, Peer>();
  private meters = new Map<string, Meter>();
  private track: MediaStreamTrack | null = null;
  private audioContext: AudioContext | null = null;
  private closed = false;

  constructor(private roomId: string, private me: string) {
    try { this.audioContext = new AudioContext(); } catch { this.audioContext = null; }
  }

  private meter(id: string, stream: MediaStream | null) {
    const old = this.meters.get(id);
    if (old) { old.source.disconnect(); this.meters.delete(id); }
    if (!stream || !this.audioContext) return;
    try {
      const source = this.audioContext.createMediaStreamSource(stream);
      const analyser = this.audioContext.createAnalyser();
      analyser.fftSize = 256;
      source.connect(analyser);
      this.meters.set(id, { analyser, source, data: new Uint8Array(new ArrayBuffer(analyser.fftSize)) });
    } catch { /* level display is optional */ }
  }

  /** Ids of the people whose voice is currently heard, for the golden ring. */
  speaking(): string[] {
    const out: string[] = [];
    for (const [id, m] of this.meters) {
      m.analyser.getByteTimeDomainData(m.data);
      let peak = 0;
      for (const v of m.data) peak = Math.max(peak, Math.abs(v - 128));
      if (peak > 10) out.push(id);
    }
    return out;
  }

  /** Swap the microphone on every link without reconnecting anyone. */
  setTrack(track: MediaStreamTrack | null) {
    this.track = track;
    this.meter(this.me, track ? new MediaStream([track]) : null);
    void this.audioContext?.resume().catch(() => {});
    for (const { pc } of this.peers.values()) {
      const sender = pc.getTransceivers()[0]?.sender;
      if (sender) void sender.replaceTrack(track).catch(() => {});
    }
  }

  private drop(id: string) {
    const peer = this.peers.get(id);
    if (!peer) return;
    this.peers.delete(id);
    this.meter(id, null);
    peer.pc.onconnectionstatechange = null;
    peer.pc.ontrack = null;
    peer.pc.close();
    peer.audio.srcObject = null;
  }

  private create(id: string, session: string): Peer {
    const pc = new RTCPeerConnection(ICE);
    const audio = new Audio();
    audio.autoplay = true;
    const peer: Peer = { pc, session, audio, answered: false };
    this.peers.set(id, peer);
    pc.ontrack = (event) => {
      const stream = event.streams[0] ?? new MediaStream([event.track]);
      audio.srcObject = stream;
      void audio.play().catch(() => {});
      this.meter(id, stream);
    };
    pc.onconnectionstatechange = () => {
      if (["failed", "closed"].includes(pc.connectionState) && this.peers.get(id) === peer) this.drop(id);
    };
    return peer;
  }

  private async send(to: string, description: RTCSessionDescription | null) {
    if (!description || this.closed) return;
    await supabase.rpc("send_call_signal", {
      p_room: this.roomId, p_to: to, p_kind: description.type, p_payload: { type: description.type, sdp: description.sdp },
    });
  }

  private async offer(id: string, session: string) {
    const peer = this.create(id, session);
    try {
      const tx = peer.pc.addTransceiver("audio", { direction: "sendrecv" });
      if (this.track) await tx.sender.replaceTrack(this.track);
      await peer.pc.setLocalDescription(await peer.pc.createOffer());
      await gathered(peer.pc);
      if (this.peers.get(id) === peer) await this.send(id, peer.pc.localDescription);
    } catch { if (this.peers.get(id) === peer) this.drop(id); }
  }

  private async answer(id: string, session: string, offer: RTCSessionDescriptionInit) {
    this.drop(id);
    const peer = this.create(id, session);
    try {
      await peer.pc.setRemoteDescription(offer);
      const tx = peer.pc.getTransceivers()[0];
      if (tx) { tx.direction = "sendrecv"; if (this.track) await tx.sender.replaceTrack(this.track); }
      await peer.pc.setLocalDescription(await peer.pc.createAnswer());
      await gathered(peer.pc);
      peer.answered = true;
      if (this.peers.get(id) === peer) await this.send(id, peer.pc.localDescription);
    } catch { if (this.peers.get(id) === peer) this.drop(id); }
  }

  /** Reconcile the links with the latest room state. */
  apply(participants: CallParticipant[], signals: CallSignal[]) {
    if (this.closed) return;
    const others = new Map(participants.filter((p) => p.user_id !== this.me).map((p) => [p.user_id, p]));
    for (const [id, peer] of this.peers) {
      const person = others.get(id);
      if (!person || person.session !== peer.session) this.drop(id);
    }
    for (const signal of signals) {
      const person = others.get(signal.from);
      if (!person) continue;
      if (signal.kind === "offer") void this.answer(signal.from, person.session, signal.payload);
      else {
        const peer = this.peers.get(signal.from);
        if (peer && !peer.answered) { peer.answered = true; void peer.pc.setRemoteDescription(signal.payload).catch(() => this.drop(signal.from)); }
      }
    }
    for (const [id, person] of others) {
      if (!this.peers.has(id) && isCallInitiator(this.me, id)) void this.offer(id, person.session);
      // A closed microphone stays silent here even if the other phone keeps sending.
      const peer = this.peers.get(id);
      if (peer) peer.audio.muted = !isHeard(person);
    }
  }

  close() {
    this.closed = true;
    for (const id of [...this.peers.keys()]) this.drop(id);
    this.meter(this.me, null);
    void this.audioContext?.close().catch(() => {});
  }
}
