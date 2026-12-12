import { describe, expect, it } from "vitest";
import { liveTextLines } from "./live-renderer";

describe("live text layout", () => {
  it("wraps verse text without dropping words", () => {
    const lines = liveTextLines("Car Dieu a tant aimé le monde", 12, (text) => text.length);
    expect(lines.join(" ")).toBe("Car Dieu a tant aimé le monde");
    expect(lines.every((line) => line.length <= 12)).toBe(true);
  });
  it("fits unbroken words and preserves paragraph breaks", () => {
    expect(liveTextLines("abcdefgh\nAmen", 4, (text) => text.length)).toEqual(["abcd", "efgh", "Amen"]);
  });
});