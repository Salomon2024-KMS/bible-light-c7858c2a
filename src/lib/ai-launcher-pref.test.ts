import { describe, expect, it } from "vitest";
import { aiLauncherEnabled } from "./ai-launcher-pref";

describe("assistant bubble", () => {
  it("is hidden until it is turned on in Settings", () => {
    expect(aiLauncherEnabled(null)).toBe(false);
    expect(aiLauncherEnabled(undefined)).toBe(false);
    expect(aiLauncherEnabled("0")).toBe(false);
    expect(aiLauncherEnabled("1")).toBe(true);
  });
});
