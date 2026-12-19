import { describe, expect, it } from "vitest";
import { CALL_SPEAKERS, callExit, isHeard, canOpenMic, moderationChoices, isCallInitiator, newlyRaisedHands, orderParticipants, type CallParticipant } from "./group-call";

const person = (id: string, extra: Partial<CallParticipant> = {}): CallParticipant => ({
  user_id: id, session: id, display_name: id, avatar_url: null, role: "member", mic_on: false, can_speak: false,
  hand_raised_at: null, joined_at: `2026-01-01T10:0${id.length}:00Z`, ...extra,
});

describe("group call rules", () => {
  it("moves a raised hand above everyone, oldest request first", () => {
    const list = [
      person("host", { role: "host", joined_at: "2026-01-01T10:00:00Z" }),
      person("a", { joined_at: "2026-01-01T10:01:00Z" }),
      person("b", { joined_at: "2026-01-01T10:02:00Z", hand_raised_at: "2026-01-01T10:09:00Z" }),
      person("c", { joined_at: "2026-01-01T10:03:00Z", hand_raised_at: "2026-01-01T10:08:00Z" }),
    ];
    expect(orderParticipants(list).map((p) => p.user_id)).toEqual(["c", "b", "host", "a"]);
  });

  it("returns a person to their place once the hand is lowered", () => {
    const list = [person("host", { role: "host", joined_at: "2026-01-01T10:00:00Z" }), person("a", { joined_at: "2026-01-01T10:01:00Z" }), person("b", { joined_at: "2026-01-01T10:02:00Z" })];
    expect(orderParticipants(list).map((p) => p.user_id)).toEqual(["host", "a", "b"]);
  });

  it("lets only the moderator and the person given the floor speak when all microphones are closed", () => {
    expect(canOpenMic({ role: "member", can_speak: false }, true)).toBe(false);
    expect(canOpenMic({ role: "member", can_speak: true }, true)).toBe(true);
    expect(canOpenMic({ role: "host", can_speak: false }, true)).toBe(true);
    expect(canOpenMic({ role: "member", can_speak: false }, false)).toBe(true);
  });

  it("announces each raised hand to the moderator only once", () => {
    const list = [person("a", { hand_raised_at: "2026-01-01T10:08:00Z" }), person("b")];
    expect(newlyRaisedHands(new Set(), list).map((p) => p.user_id)).toEqual(["a"]);
    expect(newlyRaisedHands(new Set(["a"]), list)).toEqual([]);
  });

  it("gives exactly one side of a pair the job of starting the audio link", () => {
    expect(isCallInitiator("a", "b")).toBe(true);
    expect(isCallInitiator("b", "a")).toBe(false);
  });

  it("lets the moderator remove or silence a member, never the moderator", () => {
    expect(moderationChoices({ role: "host", mic_on: true, hand_raised_at: null }, false)).toEqual([]);
    expect(moderationChoices({ role: "member", mic_on: true, hand_raised_at: null }, false)).toEqual(["revoke", "kick"]);
    expect(moderationChoices({ role: "member", mic_on: false, hand_raised_at: "2026-01-01T10:08:00Z" }, true)).toEqual(["grant", "lower", "kick"]);
  });

  it("keeps the moderator free to speak when every microphone is closed", () => {
    expect(canOpenMic({ role: "host", can_speak: false }, true)).toBe(true);
    expect(moderationChoices({ role: "host", mic_on: true, hand_raised_at: null }, true)).toEqual([]);
  });

  it("allows at least thirty open microphones besides the moderator", () => {
    expect(CALL_SPEAKERS).toBeGreaterThanOrEqual(30);
  });

  it("silences a closed microphone unless that person plays the background music", () => {
    expect(isHeard({ mic_on: false })).toBe(false);
    expect(isHeard({ mic_on: true })).toBe(true);
    expect(isHeard({ mic_on: false, music_on: true })).toBe(true);
  });
});

describe("hanging up", () => {
  it("returns a community member to that community's discussion", () => {
    expect(callExit("c1")).toEqual({ to: "/communaute/$id", params: { id: "c1" } });
  });
  it("returns to the meetings list when the meeting belongs to no community", () => {
    expect(callExit(null)).toEqual({ to: "/appels" });
  });
});
