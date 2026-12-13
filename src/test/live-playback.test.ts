import { describe, expect, it } from "vitest";
import { formatLiveDelay, pauseSeconds } from "@/lib/live-playback";

describe("live pause counter", () => {
  it("shows eighteen seconds after an eighteen-second pause", () => {
    expect(formatLiveDelay(pauseSeconds(1000, 19000))).toBe("-0:18");
  });
  it("formats minutes and seconds without wrapping at one minute", () => {
    expect(formatLiveDelay(pauseSeconds(0, 130000))).toBe("-2:10");
  });
  it("clears the counter when playback resumes", () => {
    expect(pauseSeconds(null, 19000)).toBe(0);
    expect(formatLiveDelay(0)).toBe("-0:00");
  });
});