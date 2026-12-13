import { describe, expect, it } from "vitest";
import { readAllActivity, summarizeReadings } from "./personal-stats";

describe("personal activity details", () => {
  it("sums actual durations for each day and passage without duplicating chapters", () => {
    const summary = summarizeReadings([
      { day: "2026-12-12", book: 43, chapter: 3, seconds: 90 },
      { day: "2026-12-12", book: 43, chapter: 3, seconds: 30 },
      { day: "2026-12-13", book: 43, chapter: 3, seconds: 60 },
    ], "2026-12-13");
    expect(summary.readings).toHaveLength(2);
    expect(summary.readings[1]?.seconds).toBe(120);
    expect(summary.chapters).toBe(1);
    expect(summary.seconds).toBe(180);
    expect(summary.averageSeconds).toBe(90);
  });
  it("provides seven chronological days, including days with no activity", () => {
    const summary = summarizeReadings([{ day: "2026-12-13", book: 1, chapter: 1, seconds: 45 }], "2026-12-13");
    expect(summary.week.map((d) => d.day)).toEqual(["2026-12-07", "2026-12-08", "2026-12-09", "2026-12-10", "2026-12-11", "2026-12-12", "2026-12-13"]);
    expect(summary.week.map((d) => d.seconds)).toEqual([0, 0, 0, 0, 0, 0, 45]);
  });
  it("computes the longest consecutive run and handles empty activity", () => {
    const rows = ["2026-12-01", "2026-12-02", "2026-12-04", "2026-12-05", "2026-12-06"].map((day) => ({ day, book: 1, chapter: 1, seconds: 60 }));
    expect(summarizeReadings(rows).record).toBe(3);
    expect(summarizeReadings([]).averageSeconds).toBe(0);
    expect(summarizeReadings([]).record).toBe(0);
  });
  it("loads beyond a full page and surfaces failed reads", async () => {
    const rows = await readAllActivity<number>((from) => Promise.resolve({ data: from === 0 ? Array.from({ length: 1000 }, (_, i) => i) : [1000], error: null }));
    expect(rows).toHaveLength(1001);
    await expect(readAllActivity(() => Promise.resolve({ data: null, error: new Error("unavailable") }))).rejects.toThrow("unavailable");
  });
});