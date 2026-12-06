import { describe, expect, it } from "vitest";
import { projectionAppUrl, projectionJoinKey } from "./projection-links";
const id = "e184f0e8-a7a0-4c0d-83d2-dd10d9ed338b";
describe("Integrated projection receiver links", () => {
  it("joins by the short session code", () => {
    expect(projectionJoinKey(" lgt-ab12ef ")).toBe("LGT-AB12EF");
    expect(projectionJoinKey("ab12ef")).toBe("LGT-AB12EF");
  });
  it("joins by the shared HTTPS link without leaving the application", () => {
    expect(projectionJoinKey(`https://bible-light.lovable.app/projection/live?remote=${id}`)).toBe(id);
    expect(projectionJoinKey(`https://bible-light.lovable.app/projection/watch?remote=${id}`)).toBe(id);
  });
  it("receives Android native projection links independently of auth", () => {
    expect(projectionAppUrl(id)).toBe(`app.biblelight.app://projection/live?remote=${id}`);
    expect(projectionJoinKey(projectionAppUrl(id))).toBe(id);
    expect(projectionJoinKey("app.biblelight.app://auth?code=abcdef")).toBeNull();
  });
  it("rejects external destinations and invalid session capabilities", () => {
    expect(projectionJoinKey(`https://evil.example/projection/live?remote=${id}`)).toBeNull();
    expect(projectionJoinKey(`https://bible-light.lovable.app@evil.example/projection/live?remote=${id}`)).toBeNull();
    expect(projectionJoinKey("javascript:alert(1)")).toBeNull();
    expect(projectionJoinKey("https://bible-light.lovable.app/projection/live?remote=bad")).toBeNull();
    expect(() => projectionAppUrl("invalid")).toThrow();
  });
});