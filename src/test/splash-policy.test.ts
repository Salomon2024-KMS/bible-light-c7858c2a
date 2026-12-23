import { describe, expect, it } from "vitest";
import { EARLY_OPENING_CHECK, openingCaption, openingCompleted, openingProgress, SPLASH_DURATION, SPLASH_KEY } from "../components/layout/splash-policy";

describe("opening on every cold start", () => {
  it("fills only at the end of the soundtrack", () => {
    expect(openingProgress(0)).toBe(0);
    expect(openingProgress(SPLASH_DURATION / 2)).toBe(50);
    expect(openingProgress(11.5)).toBeLessThan(100);
    expect(openingProgress(SPLASH_DURATION)).toBe(100);
    expect(openingProgress(99)).toBe(100);
    expect(openingProgress(-1)).toBe(0);
  });
  it("changes the four captions at the agreed times", () => {
    expect(openingCaption(0)).toBe("splash.initializing");
    expect(openingCaption(3.5)).toBe("splash.light");
    expect(openingCaption(8.5)).toBe("splash.creation");
    expect(openingCaption(11.5)).toBe("splash.welcome");
  });
  it("replays on a cold start and stays silent inside the same session", () => {
    expect(SPLASH_KEY).not.toBe("bible-light.opening-completed");
    expect(EARLY_OPENING_CHECK).toContain("sessionStorage");
    expect(EARLY_OPENING_CHECK).toContain(SPLASH_KEY);
    expect(EARLY_OPENING_CHECK).not.toContain("localStorage");
    expect(openingCompleted({ getItem: () => null })).toBe(false);
    expect(openingCompleted({ getItem: key => key === SPLASH_KEY ? "1" : null })).toBe(true);
    expect(openingCompleted({ getItem: () => "0" })).toBe(false);
  });
});