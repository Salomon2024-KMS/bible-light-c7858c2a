import { readFileSync } from "node:fs";
import { describe, expect, it } from "vitest";

describe("security hardening invariants", () => {
  it("trackUnsplash requires auth and an allowlisted served Unsplash photo id", () => {
    const src = readFileSync("src/lib/backgrounds.functions.ts", "utf8");
    expect(src).toContain(".middleware([requireSupabaseAuth])");
    expect(src).toContain("servedUnsplashIds.get(data.id)");
    expect(src).toContain("servedUnsplashIds.delete(data.id)");
  });

  it("MeditationPlayer keeps meditation free and unlimited with no paywall", () => {
    const src = readFileSync("src/components/bible/MeditationPlayer.tsx", "utf8");
    expect(src).not.toContain("setMeditationUnlimited(true)");
    expect(src).not.toContain("PremiumOfferCard");
  });

  it("profile and account settings stay free and uncluttered with modern avatar", () => {
    const profil = readFileSync("src/routes/profil.tsx", "utf8");
    const params = readFileSync("src/routes/parametres.tsx", "utf8");
    const shell = readFileSync("src/components/layout/DashboardShell.tsx", "utf8");
    for (const src of [profil, params]) {
      expect(src).not.toContain("PremiumOfferCard");
      expect(src).not.toContain("AppInstallCard");
      expect(src).not.toContain("ReplayGuideButton");
    }
    expect(profil).not.toContain('role="tablist"');
    expect(shell).not.toContain("userLabel.slice(0, 1)");
    expect(shell).toContain("UserAvatar");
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
    expect(src).toContain('supabaseAdmin.from("ai_messages").insert');
  });

  it("quiz and reading_log writes go through validated server functions", () => {
    const acad = readFileSync("src/routes/academie.tsx", "utf8");
    const pers = readFileSync("src/lib/personal.ts", "utf8");
    const outbox = readFileSync("src/lib/activity-outbox.ts", "utf8");
    const syncFn = readFileSync("src/lib/activity-sync.functions.ts", "utf8");
    expect(acad).not.toContain('from("quiz_progress").upsert');
    expect(acad).toContain("submitQuizAttempt");
    expect(pers).not.toContain('from("reading_log").insert');
    expect(pers).not.toContain('from("reading_log").update');
    expect(pers).toContain("enqueueActivity");
    expect(outbox).toContain("syncActivityEvent");
    expect(syncFn).toContain("requireSupabaseAuth");
    expect(syncFn).toContain('rpc("sync_activity_event"');
  });
});