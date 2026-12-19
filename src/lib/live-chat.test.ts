import { describe, expect, it } from "vitest";
import { canAirLiveVoice, canEditLiveMessage } from "./live-chat";

describe("live chat rules", () => {
  it("lets only the author correct a written message", () => {
    expect(canEditLiveMessage({ user_id: "me", kind: "text" }, "me")).toBe(true);
    expect(canEditLiveMessage({ user_id: "other", kind: "text" }, "me")).toBe(false);
    expect(canEditLiveMessage({ user_id: "me", kind: "text" }, undefined)).toBe(false);
  });
  it("never rewrites a voice message", () => {
    expect(canEditLiveMessage({ user_id: "me", kind: "audio" }, "me")).toBe(false);
  });
  it("lets only the preacher put a voice message on air", () => {
    expect(canAirLiveVoice({ kind: "audio" }, true)).toBe(true);
    expect(canAirLiveVoice({ kind: "audio" }, false)).toBe(false);
    expect(canAirLiveVoice({ kind: "text" }, true)).toBe(false);
  });
});
