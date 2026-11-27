import { readFileSync } from "node:fs";
import { describe, expect, it } from "vitest";

describe("security hardening invariants", () => {
  it("trackUnsplash requires auth and an allowlisted served Unsplash photo id", () => {
    const src = readFileSync("src/lib/backgrounds.functions.ts", "utf8");
    expect(src).toContain(".middleware([requireSupabaseAuth])");
    expect(src).toContain("servedUnsplashIds.get(data.id)");
    expect(src).toContain("servedUnsplashIds.delete(data.id)");
  });

  it("MeditationPlayer ties unlimited listening to usePremium().adFree", () => {
    const src = readFileSync("src/components/bible/MeditationPlayer.tsx", "utf8");
    expect(src).not.toContain("setMeditationUnlimited(true)");
    expect(src).toContain("const { adFree } = usePremium()");
    expect(src).toContain("setMeditationUnlimited(adFree)");
  });

  it("translateStrong restricts shared strongs table updates to content staff", () => {
    const src = readFileSync("src/lib/translate.functions.ts", "utf8");
    expect(src).toContain('.in("role", ["super_admin", "admin", "content_manager"])');
    expect(src).toContain("if (!staffRoles?.length) return out;");
  });

  it("getMeditationAudioUrl issues short 5-minute signed URLs", () => {
    const src = readFileSync("src/lib/meditation-admin.functions.ts", "utf8");
    expect(src).not.toContain("60 * 60 * 4");
    expect(src).toContain("createSignedUrl(data.path, 60 * 5)");
  });

  it("chat rate limiting uses the server-only ai_rate_events table", () => {
    const src = readFileSync("src/routes/api/chat.ts", "utf8");
    expect(src).toContain('supabaseAdmin.from("ai_rate_events")');
    expect(src).toContain('supabaseAdmin.from("ai_messages").upsert');
  });

  it("quiz and reading_log writes go through validated server functions", () => {
    const acad = readFileSync("src/routes/academie.tsx", "utf8");
    const pers = readFileSync("src/lib/personal.ts", "utf8");
    expect(acad).not.toContain('from("quiz_progress").upsert');
    expect(acad).toContain("submitQuizAttempt");
    expect(pers).not.toContain('from("reading_log").insert');
    expect(pers).not.toContain('from("reading_log").update');
    expect(pers).toContain("recordReading");
  });
});