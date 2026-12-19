import type { User } from "@supabase/supabase-js";
import { supabase } from "@/integrations/supabase/client";
import { isBundledApp } from "./mobile-app";
import { PROJECTION_PUBLIC_ORIGIN } from "./projection-remote";

export type CommunityRole = "owner" | "moderator" | "member";
export type SessionKind = "voice" | "live";
export type CommunitySession = {
  id: string; kind: SessionKind; code: string; room_id: string;
  started_by: string; started_by_name: string; started_at: string; people: number;
};
export type CommunityMessage = {
  id: string; user_id: string; display_name: string; avatar_url: string | null;
  kind: "text" | "prayer" | "verse" | "audio" | FileKind; body: string; ref: string | null; created_at: string;
  edited_at?: string | null; updated_at?: string; view_once?: boolean; opened?: boolean;
  meta?: { seconds?: number; peaks?: number[]; name?: string; size?: number; mime?: string; width?: number; height?: number } | null;
};
export type FileKind = "image" | "video" | "document";
export type FileDraft = { kind: FileKind; blob: Blob; ext: string; name: string; caption: string; viewOnce: boolean; width?: number; height?: number };
export type CommunityInfo = {
  id: string; name: string; description: string; avatar?: string | null; invite_code: string; owner_id: string;
  created_at?: string; only_admins_post?: boolean; members_edit_info?: boolean;
};
export type VoiceClip = { blob: Blob; ext: string; seconds: number; peaks: number[]; viewOnce: boolean };
export type CommunitySummary = {
  id: string; name: string; avatar: string | null; role: CommunityRole; members: number;
  session: CommunitySession | null;
  last: { kind: CommunityMessage["kind"]; body: string; display_name: string; created_at: string } | null;
};
export type IncomingSession = { community_id: string; name: string; avatar: string | null; session: CommunitySession };
export type CommunityMember = { user_id: string; role: CommunityRole; display_name: string; avatar_url: string | null; joined_at: string };
export type CommunitySnapshot = { community: CommunityInfo; role: CommunityRole; members: number; session: CommunitySession | null; messages: CommunityMessage[] };
export type InvitePreview = { name: string; description: string; avatar: string | null; members: number; joined_id: string | null };
export type MemberAction = "promote" | "demote" | "remove";

const UUID = /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i;
export const isCommunityId = (value: string) => UUID.test(value);

export function canModerate(role: CommunityRole | null | undefined) {
  return role === "owner" || role === "moderator";
}

/** Every member may open a voice call; starting a live broadcast remains an administrator action. */
export function canStartSession(role: CommunityRole | null | undefined, kind: SessionKind) {
  return Boolean(role) && (kind === "voice" || canModerate(role));
}

/** A restricted group keeps the thread for its creator and moderators; otherwise every member writes. */
export function canPost(role: CommunityRole | null | undefined, onlyAdmins: boolean | undefined) {
  return Boolean(role) && (!onlyAdmins || canModerate(role));
}

/** Name, picture and description: the creator and moderators, or every member when the group allows it. */
export function canEditInfo(role: CommunityRole | null | undefined, membersEdit: boolean | undefined) {
  return canModerate(role) || Boolean(role && membersEdit);
}

/** Only the author corrects a written message; verses and voice messages are never rewritten. */
export function canEditMessage(message: Pick<CommunityMessage, "user_id" | "kind">, userId: string | undefined) {
  return Boolean(userId) && message.user_id === userId && (message.kind === "text" || message.kind === "prayer");
}

/** A listen-once voice message is never replayed: not by its author, not by someone who already opened it. */
export function voiceAccess(message: Pick<CommunityMessage, "view_once" | "opened">, mine: boolean): "play" | "sent-once" | "opened" {
  if (!message.view_once) return "play";
  if (mine) return "sent-once";
  return message.opened ? "opened" : "play";
}

/** Photos and videos follow the same once-only rule as voice messages. */
export const mediaAccess = voiceAccess;

const MB = 1024 * 1024;
/** Largest file of each kind a member may share. */
export const FILE_LIMITS: Record<FileKind, number> = { image: 8 * MB, video: 50 * MB, document: 25 * MB };

/** Pictures and videos are shown in the thread; every other file is shared as a document. */
export function attachmentKind(mime: string): FileKind {
  if (/^image\/(jpeg|png|webp|gif|heic|heif|bmp)$/i.test(mime)) return "image";
  return /^video\//i.test(mime) ? "video" : "document";
}
/** Only photos, videos and voice messages can be sent to be opened once; documents stay available. */
export const canViewOnce = (kind: CommunityMessage["kind"]) => kind === "image" || kind === "video" || kind === "audio";
export const fileTooBig = (kind: FileKind, bytes: number) => bytes > FILE_LIMITS[kind];

/** The lower-case extension kept in the stored file name; unknown or odd endings become "bin". */
export function fileExtension(name: string) {
  const ext = /\.([A-Za-z0-9]{1,8})$/.exec(name.trim())?.[1]?.toLowerCase();
  return ext ?? "bin";
}
export function formatBytes(bytes: number, locale = "fr") {
  const unit = bytes >= MB ? "megabyte" : "kilobyte";
  const value = bytes >= MB ? bytes / MB : Math.max(1, bytes / 1024);
  return new Intl.NumberFormat(locale, { style: "unit", unit, maximumFractionDigits: bytes >= MB ? 1 : 0 }).format(value);
}
/** The line shown in lists for a message that is not plain text. */
export function previewKey(kind: CommunityMessage["kind"]) {
  return kind === "audio" ? "community.voiceMessage" : kind === "image" ? "community.photoLabel"
    : kind === "video" ? "community.videoLabel" : kind === "document" ? "community.documentLabel" : null;
}

/** Shrinks a photo before sending: at most 1600 px on its long side, as a JPEG. */
export async function prepareImage(file: Blob, max = 1600): Promise<{ blob: Blob; width: number; height: number }> {
  const bitmap = await createImageBitmap(file);
  const scale = Math.min(1, max / Math.max(bitmap.width, bitmap.height));
  const width = Math.max(1, Math.round(bitmap.width * scale)), height = Math.max(1, Math.round(bitmap.height * scale));
  const canvas = document.createElement("canvas");
  canvas.width = width; canvas.height = height;
  const ctx = canvas.getContext("2d");
  if (!ctx) throw new Error("canvas");
  ctx.drawImage(bitmap, 0, 0, width, height);
  bitmap.close();
  const blob = await new Promise<Blob | null>((resolve) => canvas.toBlob(resolve, "image/jpeg", 0.85));
  if (!blob) throw new Error("canvas");
  return { blob, width, height };
}

export const VOICE_MAX_SECONDS = 300;
export const VOICE_PEAKS = 40;
/** Below this level the recorder shows a quiet dot; above it, a bar that follows the voice. */
export const isSpeaking = (level: number) => level >= 0.08;

/** Microphone samples (-1..1 around silence, as bytes) to a 0..1 loudness. */
export function voiceLevel(samples: ArrayLike<number>) {
  let sum = 0;
  for (let i = 0; i < samples.length; i++) { const x = ((samples[i] ?? 128) - 128) / 128; sum += x * x; }
  return samples.length ? Math.min(1, Math.sqrt(sum / samples.length) * 4) : 0;
}

/** The whole recording squeezed into a fixed number of bars (0..100), stored with the message. */
export function toPeaks(levels: number[], count = VOICE_PEAKS): number[] {
  if (!levels.length) return [];
  const size = Math.max(1, levels.length / count);
  const peaks: number[] = [];
  for (let i = 0; i < Math.min(count, levels.length); i++) {
    let top = 0;
    for (let j = Math.floor(i * size); j < Math.max(Math.floor(i * size) + 1, Math.floor((i + 1) * size)); j++) top = Math.max(top, levels[j] ?? 0);
    peaks.push(Math.round(Math.min(1, top) * 100));
  }
  return peaks;
}

export function formatDuration(seconds: number) {
  const total = Math.max(0, Math.floor(seconds));
  return `${Math.floor(total / 60)}:${String(total % 60).padStart(2, "0")}`;
}

const VOICE_FORMATS = [["audio/webm;codecs=opus", "webm"], ["audio/mp4", "m4a"], ["audio/ogg;codecs=opus", "ogg"]] as const;
/** The first recording format this device can produce. */
export function voiceFormat(supported: (mime: string) => boolean) {
  for (const [mime, ext] of VOICE_FORMATS) if (supported(mime)) return { mime, ext, type: mime.split(";")[0] ?? mime };
  return null;
}

/** Day separators of the thread: today, yesterday, or a full date. */
export function dayKind(iso: string, now = new Date()): "today" | "yesterday" | "date" {
  const day = (d: Date) => new Date(d.getFullYear(), d.getMonth(), d.getDate()).getTime();
  const diff = Math.round((day(now) - day(new Date(iso))) / 86400000);
  return diff === 0 ? "today" : diff === 1 ? "yesterday" : "date";
}
export function sameDay(a: string, b: string) {
  const x = new Date(a), y = new Date(b);
  return x.getFullYear() === y.getFullYear() && x.getMonth() === y.getMonth() && x.getDate() === y.getDate();
}

/** A stable colour per member, so names are told apart in the thread. */
export function nameHue(id: string) {
  let h = 0;
  for (const c of id) h = (h * 31 + c.charCodeAt(0)) % 360;
  return h;
}

/** What one member may do to another: the creator names moderators, moderators only remove ordinary members. */
export function memberActions(mine: CommunityRole, theirs: CommunityRole, isSelf: boolean): MemberAction[] {
  if (isSelf || theirs === "owner") return [];
  if (mine === "owner") return [theirs === "moderator" ? "demote" : "promote", "remove"];
  if (mine === "moderator" && theirs === "member") return ["remove"];
  return [];
}

/** The session to ring for: one the person has not answered or ignored yet, and is not already inside. */
export function nextRing(list: IncomingSession[], handled: ReadonlySet<string>, pathname: string): IncomingSession | null {
  for (const item of list) {
    if (handled.has(item.session.id)) continue;
    const code = encodeURIComponent(item.session.code);
    if (pathname === `/appels/${code}` || pathname === `/live/${code}`) continue;
    return item;
  }
  return null;
}

/** Keeps the thread in time order without duplicates, bounded so a long-open screen stays light. */
export function mergeMessages(current: CommunityMessage[], incoming: CommunityMessage[], max = 300): CommunityMessage[] {
  if (!incoming.length) return current;
  const byId = new Map(current.map((m) => [m.id, m]));
  for (const m of incoming) byId.set(m.id, m);
  return [...byId.values()].sort((a, b) => a.created_at.localeCompare(b.created_at) || a.id.localeCompare(b.id)).slice(-max);
}

/** Verse messages carry "book.chapter.verse.translation". */
export function parseVerseRef(ref: string | null) {
  const m = ref?.match(/^(\d+)\.(\d+)\.(\d+)\.(.+)$/);
  if (!m) return null;
  return { book: Number(m[1]), chapter: Number(m[2]), verse: Number(m[3]), translation: m[4] ?? "" };
}

export function inviteUrl(code: string, origin: string) {
  return new URL(`/communaute/rejoindre/${encodeURIComponent(code)}`, origin).href;
}

/** The web shares its own address; installed apps share the hosted site, since their local address opens nowhere else. */
export function communityInviteUrl(code: string) {
  return inviteUrl(code, isBundledApp || typeof window === "undefined" ? PROJECTION_PUBLIC_ORIGIN : window.location.origin);
}

export function userAvatar(user: Pick<User, "user_metadata"> | null | undefined) {
  const meta = user?.user_metadata ?? {};
  const pic = String(meta["avatar_url"] ?? meta["picture"] ?? "");
  return /^https:\/\//.test(pic) && pic.length <= 500 ? pic : "";
}

/** Shrinks a chosen picture to a square: a small one for lists, a larger one for the full-screen view. */
export async function imageToAvatar(file: File, size = 128): Promise<string> {
  const bitmap = await createImageBitmap(file);
  const side = Math.min(bitmap.width, bitmap.height);
  const canvas = document.createElement("canvas");
  canvas.width = size; canvas.height = size;
  const ctx = canvas.getContext("2d");
  if (!ctx) throw new Error("canvas");
  ctx.drawImage(bitmap, (bitmap.width - side) / 2, (bitmap.height - side) / 2, side, side, 0, 0, size, size);
  bitmap.close();
  return canvas.toDataURL("image/jpeg", 0.82);
}

export async function listMyCommunities(): Promise<CommunitySummary[]> {
  const { data, error } = await supabase.rpc("my_communities");
  if (error) throw error;
  return (data ?? []) as unknown as CommunitySummary[];
}

export async function listIncomingSessions(): Promise<IncomingSession[]> {
  const { data, error } = await supabase.rpc("community_incoming");
  if (error) throw error;
  return (data ?? []) as unknown as IncomingSession[];
}

export async function syncCommunity(id: string, after: string | null): Promise<CommunitySnapshot | null> {
  // The first refresh sends no date; the generated argument type does not describe that case.
  const { data, error } = await supabase.rpc("community_sync", { p_community: id, p_after: after as unknown as string });
  if (error) throw error;
  return data as unknown as CommunitySnapshot | null;
}

export async function listCommunityMembers(id: string): Promise<CommunityMember[]> {
  const { data, error } = await supabase.from("community_members").select("user_id, role, display_name, avatar_url, joined_at")
    .eq("community_id", id).order("joined_at").limit(1000);
  if (error) throw error;
  const rank: Record<string, number> = { owner: 0, moderator: 1, member: 2 };
  return (data as CommunityMember[]).sort((a, b) => (rank[a.role] ?? 3) - (rank[b.role] ?? 3));
}

/** The large group picture is fetched only when someone opens it. */
export async function loadCommunityPhoto(id: string): Promise<string | null> {
  const { data, error } = await supabase.from("communities").select("photo, avatar").eq("id", id).maybeSingle();
  if (error) throw error;
  return data?.photo ?? data?.avatar ?? null;
}
