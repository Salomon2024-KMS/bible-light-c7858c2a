import { createServerFn } from "@tanstack/react-start";
import { z } from "zod";
import { evaluateRecaptchaResponse, type RecaptchaCheckResult, type SiteVerifyPayload } from "./recaptcha-policy";

const verifyInputSchema = z.object({
  token: z.string().min(1).max(4096),
  action: z.enum(["login", "signup", "reset_password"]),
});

/** Exposes only the public reCAPTCHA site key to the browser. */
export const getRecaptchaSiteKey = createServerFn({ method: "GET" }).handler(async () => {
  const siteKey = process.env["RECAPTCHA_SITE_KEY"]?.trim() || null;
  return { siteKey };
});

/** Verifies a Google reCAPTCHA v3 token server-side using the private secret key. */
export const verifyRecaptchaToken = createServerFn({ method: "POST" })
  .inputValidator((input) => verifyInputSchema.parse(input))
  .handler(async ({ data }): Promise<RecaptchaCheckResult> => {
    const secret = process.env["RECAPTCHA_SECRET_KEY"]?.trim();
    if (!secret) {
      return { ok: false, reason: "not_configured" };
    }
    try {
      const res = await fetch("https://www.google.com/recaptcha/api/siteverify", {
        method: "POST",
        headers: { "content-type": "application/x-www-form-urlencoded" },
        body: new URLSearchParams({ secret, response: data.token }).toString(),
      });
      if (!res.ok) {
        return { ok: false, reason: "verification_failed" };
      }
      const json = (await res.json()) as SiteVerifyPayload;
      return evaluateRecaptchaResponse(json, data.action);
    } catch {
      return { ok: false, reason: "verification_failed" };
    }
  });