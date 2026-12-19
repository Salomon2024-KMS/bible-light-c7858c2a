import { describe, expect, it } from "vitest";
import { PASSAGE_IMAGE_MAX, passageForImage, passageQuote, passageSource } from "./passage";

describe("book passages shared like verses", () => {
  it("keeps a short paragraph whole", () => {
    expect(passageForImage("Dieu  est\namour.")).toBe("Dieu est amour.");
  });
  it("cuts a long paragraph on a word, within the studio limit", () => {
    const out = passageForImage("parole ".repeat(400));
    expect(out.length).toBeLessThanOrEqual(PASSAGE_IMAGE_MAX);
    expect(out.endsWith("parole…")).toBe(true);
  });
  it("signs the quote with book, place and author", () => {
    const src = passageSource({ title: "Les Généraux de Dieu", place: "Chapitre 2", author: "Roberts Liardon" });
    expect(src).toBe("Les Généraux de Dieu · Chapitre 2 — Roberts Liardon");
    expect(passageQuote(" Ils sont allés. ", src)).toBe("« Ils sont allés. » — Les Généraux de Dieu · Chapitre 2 — Roberts Liardon");
  });
  it("never exceeds the 200 characters the studio accepts for a source", () => {
    expect(passageSource({ title: "x".repeat(300), author: "A" }).length).toBeLessThanOrEqual(200);
  });
});
