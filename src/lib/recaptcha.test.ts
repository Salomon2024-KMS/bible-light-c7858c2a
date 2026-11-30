import { describe, expect, it } from "vitest";
import { evaluateRecaptchaResponse, RECAPTCHA_MIN_SCORE } from "./recaptcha-policy";

describe("evaluateRecaptchaResponse", () => {
  it("accepts a valid token meeting the minimum score and expected action", () => {
    const res = evaluateRecaptchaResponse({ success: true, score: RECAPTCHA_MIN_SCORE, action: "login" }, "login");
    expect(res).toEqual({ ok: true, score: 0.5 });
  });

  it("rejects when Google verification fails", () => {
    const res = evaluateRecaptchaResponse({ success: false, score: 0.9, action: "login" }, "login");
    expect(res).toEqual({ ok: false, reason: "verification_failed" });
  });

  it("rejects bot-like scores below the threshold", () => {
    const res = evaluateRecaptchaResponse({ success: true, score: 0.2, action: "signup" }, "signup");
    expect(res).toEqual({ ok: false, reason: "low_score" });
  });

  it("rejects tokens issued for a different action", () => {
    const res = evaluateRecaptchaResponse({ success: true, score: 0.9, action: "login" }, "reset_password");
    expect(res).toEqual({ ok: false, reason: "action_mismatch" });
  });
});