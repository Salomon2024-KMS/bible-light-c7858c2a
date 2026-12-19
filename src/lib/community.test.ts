import { describe, expect, it } from "vitest";
import { attachmentKind, canViewOnce, fileExtension, fileTooBig, mediaAccess, previewKey, canEditInfo, canEditMessage, canPost, canStartSession, dayKind, formatDuration, isSpeaking, toPeaks, voiceAccess, voiceFormat, voiceLevel, canModerate, inviteUrl, memberActions, mergeMessages, nextRing, parseVerseRef, type CommunityMessage, type IncomingSession } from "./community";

const incoming = (id: string, code: string): IncomingSession => ({
  community_id: "c", name: "Assemblée", avatar: null,
  session: { id, kind: "voice", code, room_id: "r", started_by: "u", started_by_name: "Paul", started_at: "", people: 1 },
});
const message = (id: string, at: string): CommunityMessage => ({ id, user_id: "u", display_name: "Paul", avatar_url: null, kind: "text", body: id, ref: null, created_at: at });

describe("community rules", () => {
  it("lets every member start a voice call, but only administrators start a live", () => {
    expect(canStartSession("member", "voice")).toBe(true);
    expect(canStartSession("moderator", "voice")).toBe(true);
    expect(canStartSession("owner", "voice")).toBe(true);
    expect(canStartSession(null, "voice")).toBe(false);
    expect(canStartSession("member", "live")).toBe(false);
    expect(canStartSession("moderator", "live")).toBe(true);
    expect(canStartSession("owner", "live")).toBe(true);
  });

  it("keeps moderation with the creator and moderators", () => {
    expect(canModerate("owner")).toBe(true);
    expect(canModerate("moderator")).toBe(true);
    expect(canModerate("member")).toBe(false);
    expect(canModerate(null)).toBe(false);
  });

  it("lets the creator name moderators and moderators remove ordinary members only", () => {
    expect(memberActions("owner", "member", false)).toEqual(["promote", "remove"]);
    expect(memberActions("owner", "moderator", false)).toEqual(["demote", "remove"]);
    expect(memberActions("moderator", "member", false)).toEqual(["remove"]);
    expect(memberActions("moderator", "moderator", false)).toEqual([]);
    expect(memberActions("moderator", "owner", false)).toEqual([]);
    expect(memberActions("member", "member", false)).toEqual([]);
    expect(memberActions("owner", "owner", true)).toEqual([]);
  });

  it("rings once per session and never for the room already open", () => {
    const list = [incoming("s1", "ABC123"), incoming("s2", "LGT-9F")];
    expect(nextRing(list, new Set(), "/communaute")?.session.id).toBe("s1");
    expect(nextRing(list, new Set(["s1"]), "/communaute")?.session.id).toBe("s2");
    expect(nextRing(list, new Set(), "/appels/ABC123")?.session.id).toBe("s2");
    expect(nextRing(list, new Set(["s1"]), "/live/LGT-9F")).toBeNull();
    expect(nextRing([], new Set(), "/")).toBeNull();
  });

  it("builds the invitation link on the address it is given", () => {
    expect(inviteUrl("abc123", "https://example.org")).toBe("https://example.org/communaute/rejoindre/abc123");
  });

  it("keeps the thread ordered and without duplicates", () => {
    const merged = mergeMessages([message("a", "2026-01-01T10:00:00Z")], [message("c", "2026-01-01T10:02:00Z"), message("a", "2026-01-01T10:00:00Z"), message("b", "2026-01-01T10:01:00Z")]);
    expect(merged.map((m) => m.id)).toEqual(["a", "b", "c"]);
    expect(mergeMessages(merged, [message("d", "2026-01-01T10:03:00Z")], 2).map((m) => m.id)).toEqual(["c", "d"]);
  });

  it("reads a shared verse reference", () => {
    expect(parseVerseRef("43.3.16.ls1910")).toEqual({ book: 43, chapter: 3, verse: 16, translation: "ls1910" });
    expect(parseVerseRef("Jean 3:16")).toBeNull();
    expect(parseVerseRef(null)).toBeNull();
  });

  it("keeps a restricted group for its creator and moderators, and lets every member write otherwise", () => {
    expect(canPost("member", false)).toBe(true);
    expect(canPost("member", true)).toBe(false);
    expect(canPost("moderator", true)).toBe(true);
    expect(canPost("owner", true)).toBe(true);
    expect(canPost(null, false)).toBe(false);
  });

  it("lets ordinary members edit the group only when the group allows it", () => {
    expect(canEditInfo("member", false)).toBe(false);
    expect(canEditInfo("member", true)).toBe(true);
    expect(canEditInfo("moderator", false)).toBe(true);
    expect(canEditInfo(null, true)).toBe(false);
  });

  it("lets only the author correct a written message, never a verse or a voice message", () => {
    expect(canEditMessage({ user_id: "u", kind: "text" }, "u")).toBe(true);
    expect(canEditMessage({ user_id: "u", kind: "prayer" }, "u")).toBe(true);
    expect(canEditMessage({ user_id: "u", kind: "text" }, "other")).toBe(false);
    expect(canEditMessage({ user_id: "u", kind: "verse" }, "u")).toBe(false);
    expect(canEditMessage({ user_id: "u", kind: "audio" }, "u")).toBe(false);
  });

  it("plays a listen-once voice message a single time, and never for its author", () => {
    expect(voiceAccess({ view_once: false }, false)).toBe("play");
    expect(voiceAccess({ view_once: true, opened: false }, false)).toBe("play");
    expect(voiceAccess({ view_once: true, opened: true }, false)).toBe("opened");
    expect(voiceAccess({ view_once: true }, true)).toBe("sent-once");
  });

  it("shows nothing but a dot in silence and a bar when someone speaks", () => {
    const silence = voiceLevel(new Uint8Array(512).fill(128));
    const voice = voiceLevel(Uint8Array.from({ length: 512 }, (_, i) => (i % 2 ? 160 : 96)));
    expect(isSpeaking(silence)).toBe(false);
    expect(isSpeaking(voice)).toBe(true);
  });

  it("summarises a recording into a fixed wave and a readable duration", () => {
    const peaks = toPeaks(Array.from({ length: 400 }, (_, i) => (i < 200 ? 0 : 1)), 40);
    expect(peaks).toHaveLength(40);
    expect(peaks[0]).toBe(0);
    expect(peaks[39]).toBe(100);
    expect(toPeaks([0.5, 0.25], 40)).toEqual([50, 25]);
    expect(formatDuration(12)).toBe("0:12");
    expect(formatDuration(125)).toBe("2:05");
  });

  it("picks a recording format the device supports", () => {
    expect(voiceFormat(() => true)).toEqual({ mime: "audio/webm;codecs=opus", ext: "webm", type: "audio/webm" });
    expect(voiceFormat((mime) => mime === "audio/mp4")?.ext).toBe("m4a");
    expect(voiceFormat(() => false)).toBeNull();
  });

  it("labels thread days as today, yesterday or a date", () => {
    const now = new Date(2026, 11, 19, 12, 0);
    expect(dayKind(new Date(2026, 11, 19, 0, 5).toISOString(), now)).toBe("today");
    expect(dayKind(new Date(2026, 11, 18, 23, 55).toISOString(), now)).toBe("yesterday");
    expect(dayKind(new Date(2026, 11, 10, 9, 0).toISOString(), now)).toBe("date");
  });

  it("opens a view-once photo or video a single time, never for its sender, and keeps documents available", () => {
    expect(canViewOnce("image")).toBe(true);
    expect(canViewOnce("video")).toBe(true);
    expect(canViewOnce("document")).toBe(false);
    expect(canViewOnce("text")).toBe(false);
    expect(mediaAccess({ view_once: true, opened: false }, false)).toBe("play");
    expect(mediaAccess({ view_once: true, opened: true }, false)).toBe("opened");
    expect(mediaAccess({ view_once: true }, true)).toBe("sent-once");
  });

  it("sorts attachments into photos, videos and documents, within their size limits", () => {
    expect(attachmentKind("image/jpeg")).toBe("image");
    expect(attachmentKind("video/mp4")).toBe("video");
    expect(attachmentKind("application/pdf")).toBe("document");
    expect(attachmentKind("")).toBe("document");
    expect(fileTooBig("document", 25 * 1024 * 1024)).toBe(false);
    expect(fileTooBig("document", 25 * 1024 * 1024 + 1)).toBe(true);
    expect(fileTooBig("video", 50 * 1024 * 1024 + 1)).toBe(true);
    expect(fileExtension("Programme du culte.PDF")).toBe("pdf");
    expect(fileExtension("sans-extension")).toBe("bin");
    expect(previewKey("document")).toBe("community.documentLabel");
    expect(previewKey("text")).toBeNull();
  });
});
