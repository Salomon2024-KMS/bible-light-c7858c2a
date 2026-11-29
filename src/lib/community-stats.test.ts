import { describe, expect, it } from "vitest";
import { COMMUNITY_PERIODS, communitySummarySchema } from "./community-stats.functions";

describe("community-stats schema & periods", () => {
  it("supports all 6 requested periods", () => {
    expect(COMMUNITY_PERIODS).toEqual(["day", "week", "month", "quarter", "semester", "year"]);
  });

  it("accepts a valid Top 100 summary payload and rejects > 100 entries", () => {
    const make100 = () =>
      Array.from({ length: 100 }, (_, i) => ({
        name: `#${i.toString(16).toUpperCase().padStart(6, "0")}`,
        points: 100 - i,
      }));

    const valid = {
      reading: { chapters: 120, verses: 3120, books: 18, otChapters: 50, ntChapters: 70, minutes: 340, readers: 12 },
      meditation: { minutes: 90, listeners: 6, topTracks: [{ id: "peace", minutes: 45 }] },
      highlightsTotal: 85,
      commentariesTotal: 22,
      dictionaryTotal: 14,
      quiz: [],
      top: make100(),
      topReaders: [{ name: "#ABCDEF", chapters: 15, books: 4, verses: 390, minutes: 40 }],
      topOldTestament: [{ name: "#ABCDEF", chapters: 8 }],
      topNewTestament: [{ name: "#ABCDEF", chapters: 7 }],
      topMeditation: [{ name: "#ABCDEF", minutes: 30 }],
      topHighlighters: [{ name: "#ABCDEF", count: 12 }],
      topCommentaries: [{ name: "#ABCDEF", count: 5 }],
      topDictionary: [{ name: "#ABCDEF", count: 3 }],
    };
    expect(communitySummarySchema.safeParse(valid).success).toBe(true);

    const tooMany = { ...valid, top: [...make100(), { name: "#FFFFFF", points: 1 }] };
    expect(communitySummarySchema.safeParse(tooMany).success).toBe(false);
  });
});