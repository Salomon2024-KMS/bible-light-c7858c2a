export type RecaptchaAction = "login" | "signup" | "reset_password";

export const RECAPTCHA_MIN_SCORE = 0.5;

export type SiteVerifyPayload = {
  success?: boolean;
  score?: number;
  action?: string;
  "error-codes"?: string[];
};

export type RecaptchaCheckResult =
  | { ok: true; score: number }
  | { ok: false; reason: "verification_failed" | "low_score" | "action_mismatch" | "not_configured" };

export function evaluateRecaptchaResponse(
  payload: SiteVerifyPayload,
  expectedAction: RecaptchaAction,
): RecaptchaCheckResult {
  if (!payload.success) {
    return { ok: false, reason: "verification_failed" };
  }
  if (payload.action && payload.action !== expectedAction) {
    return { ok: false, reason: "action_mismatch" };
  }
  const score = typeof payload.score === "number" ? payload.score : 0;
  if (score < RECAPTCHA_MIN_SCORE) {
    return { ok: false, reason: "low_score" };
  }
  return { ok: true, score };
}