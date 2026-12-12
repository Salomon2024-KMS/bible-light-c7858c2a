import { describe, expect, it } from "vitest";
import { liveDisplayName } from "@/lib/live-chat";

describe("liveDisplayName", () => {
  it("prefers the profile name", () => expect(liveDisplayName({ email: "a@b.c", user_metadata: { full_name: "Sœur Marie" } })).toBe("Sœur Marie"));
  it("falls back to the e-mail before @, never the full address", () => expect(liveDisplayName({ email: "jean.k@mail.com", user_metadata: {} })).toBe("jean.k"));
});
