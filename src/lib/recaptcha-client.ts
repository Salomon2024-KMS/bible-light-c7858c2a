import type { RecaptchaAction } from "./recaptcha-policy";

type GrecaptchaApi = {
  ready: (cb: () => void) => void;
  execute: (siteKey: string, opts: { action: string }) => Promise<string>;
};

declare global {
  interface Window {
    grecaptcha?: GrecaptchaApi;
  }
}

const SCRIPT_ID = "biblelight-recaptcha-v3";
let scriptPromise: Promise<GrecaptchaApi> | null = null;

export function loadRecaptchaScript(siteKey: string): Promise<GrecaptchaApi> {
  if (typeof window === "undefined" || typeof document === "undefined") {
    return Promise.reject(new Error("recaptcha_browser_only"));
  }
  if (window.grecaptcha?.execute) {
    return Promise.resolve(window.grecaptcha);
  }
  if (scriptPromise) return scriptPromise;

  scriptPromise = new Promise<GrecaptchaApi>((resolve, reject) => {
    const existing = document.getElementById(SCRIPT_ID) as HTMLScriptElement | null;
    const finish = () => {
      if (window.grecaptcha?.ready) {
        window.grecaptcha.ready(() => {
          if (window.grecaptcha) resolve(window.grecaptcha);
          else reject(new Error("recaptcha_unavailable"));
        });
      } else {
        scriptPromise = null;
        reject(new Error("recaptcha_unavailable"));
      }
    };
    if (existing) {
      existing.addEventListener("load", finish, { once: true });
      existing.addEventListener("error", () => {
        scriptPromise = null;
        reject(new Error("recaptcha_load_failed"));
      }, { once: true });
      return;
    }
    const script = document.createElement("script");
    script.id = SCRIPT_ID;
    script.src = `https://www.google.com/recaptcha/api.js?render=${encodeURIComponent(siteKey)}`;
    script.async = true;
    script.defer = true;
    script.onload = finish;
    script.onerror = () => {
      scriptPromise = null;
      reject(new Error("recaptcha_load_failed"));
    };
    document.head.appendChild(script);
  });
  return scriptPromise;
}

export async function executeRecaptcha(siteKey: string, action: RecaptchaAction): Promise<string> {
  const api = await loadRecaptchaScript(siteKey);
  return new Promise<string>((resolve, reject) => {
    api.ready(() => {
      api.execute(siteKey, { action }).then(resolve, reject);
    });
  });
}