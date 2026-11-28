import { describe, expect, it } from "vitest";
import {
  ALL_COMMENTARIES,
  OFFLINE_COMMENTARIES,
  ONLINE_COMMENTARIES,
  isOnlineCommentary,
  isValidCommentaryId,
  parseHelloAoCommentary,
  translatedCommentaryCacheKey,
} from "@/lib/online-commentaries";

describe("online-commentaries", () => {
  it("separates 3 offline commentaries from 23 online HelloAO commentaries", () => {
    expect(OFFLINE_COMMENTARIES).toHaveLength(3);
    expect(ONLINE_COMMENTARIES).toHaveLength(23);
    expect(ALL_COMMENTARIES).toHaveLength(26);
    expect(isOnlineCommentary("matthew-henry")).toBe(false);
    expect(isOnlineCommentary("jamieson-fausset-brown")).toBe(false);
    expect(isOnlineCommentary("adam-clarke")).toBe(false);
    expect(isOnlineCommentary("tsk")).toBe(true);
    expect(isOnlineCommentary("barnes")).toBe(true);
    expect(isValidCommentaryId("john-gill")).toBe(true);
    expect(isValidCommentaryId("unknown-id")).toBe(false);
  });

  it("parses HelloAO commentary JSON payload cleanly", () => {
    const parsed = parseHelloAoCommentary("barnes", {
      chapter: {
        introduction: "Chapter intro",
        content: [
          { type: "heading", content: ["Ignored"] },
          { type: "verse", number: 1, content: ["Let not your heart ", { text: "be troubled." }] },
          { type: "verse", number: 2, content: ["   "] },
        ],
      },
    });
    expect(parsed.introduction).toBe("Chapter intro");
    expect(parsed.items).toEqual([{ verse: 1, text: "Let not your heart be troubled." }]);
    expect(parsed.translated).toBe(false);
    expect(parsed.source).toContain("Albert Barnes");
  });

  it("builds distinct cache keys for translated commentary chapters", () => {
    expect(translatedCommentaryCacheKey("barnes", 43, 1, "fr")).toBe("comm.barnes.43.1.fr");
    expect(translatedCommentaryCacheKey("matthew-henry", 1, 1, "fr")).toBe("comm.matthew-henry.1.1.fr");
  });
});