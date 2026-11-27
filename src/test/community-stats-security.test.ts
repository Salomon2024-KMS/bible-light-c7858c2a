import { describe, expect, it, vi } from "vitest";

vi.mock("@tanstack/react-start", () => ({ createServerFn: () => ({
  inputValidator: () => ({ handler: (handler: unknown) => handler }),
}) }));

import { communitySummarySchema } from "@/lib/community-stats.functions";

const summary = {
  reading: { chapters: 3, minutes: 10, readers: 2 },
  meditation: { minutes: 20, listeners: 1, topTracks: [{ id: "track", minutes: 20 }] },
  quiz: [{ name: "#ABC123", score: 6, levels: 1 }],
  top: [{ name: "#ABC123", points: 10 }],
};

describe("public statistics expose only aggregates", () => {
  it("allows anonymous aggregate results without a paid account", () => {
    expect(communitySummarySchema.parse(summary)).toEqual(summary);
  });
  for (const section of ["reading", "meditation", "quiz"] as const) {
    it(`rejects private ${section} rows in public results`, () => {
      expect(communitySummarySchema.safeParse({ ...summary, [section]: [{
        user_id: "d535e285-a9bc-41ae-88c3-9c198e9d1c2a", seconds: 120, data: { "0-0": 6 },
      }] }).success).toBe(false);
    });
  }
  it("rejects full user identifiers and extra personal fields", () => {
    expect(communitySummarySchema.safeParse({ ...summary, top: [{
      name: "d535e285-a9bc-41ae-88c3-9c198e9d1c2a", points: 10,
    }] }).success).toBe(false);
    expect(communitySummarySchema.safeParse({ ...summary, reading: {
      ...summary.reading, user_id: "private",
    } }).success).toBe(false);
  });
});