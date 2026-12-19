import { describe, expect, it } from "vitest";
import { appLinkPath } from "./app-links";
describe("public mobile links", () => {
  it("opens a live code inside the app", () => expect(appLinkPath("https://bible-light.lovable.app/live/ABC123")).toBe("/live/ABC123"));
  it("opens community invitations", () => expect(appLinkPath("https://bible-light.lovable.app/communaute/rejoindre/ABC123")).toBe("/communaute/rejoindre/ABC123"));
  it("opens a valid community page", () => expect(appLinkPath("https://bible-light.lovable.app/communaute/00000000-0000-4000-8000-000000000001")).toBe("/communaute/00000000-0000-4000-8000-000000000001"));
  it("rejects invalid community ids", () => expect(appLinkPath("https://bible-light.lovable.app/communaute/------------------------------------")).toBeNull());
  it("opens both directories", () => { for (const p of ["/live", "/communaute"]) expect(appLinkPath(`https://bible-light.lovable.app${p}`)).toBe(p); });
  it("rejects external hosts, credentials and unrelated paths", () => {
    for (const raw of ["https://evil.test/live/ABC", "https://bible-light.lovable.app@evil.test/live/ABC", "https://x@bible-light.lovable.app/live/ABC", "https://bible-light.lovable.app/auth", "https://bible-light.lovable.app/live/a/extra"]) expect(appLinkPath(raw)).toBeNull();
  });
});
