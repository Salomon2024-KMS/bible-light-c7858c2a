import { isMobileApp } from "@/lib/mobile-app";
import { PasswordInput } from "@/components/auth/PasswordInput";
import { useCallback, useEffect, useRef, useState } from "react";
import { createFileRoute, Link, useNavigate } from "@tanstack/react-router";
import { useServerFn } from "@tanstack/react-start";
import { ArrowLeft, ArrowRight, Loader2, MailCheck } from "lucide-react";
import { REGEXP_ONLY_DIGITS } from "input-otp";
import { Button } from "@/components/ui/button";
import { InputOTP, InputOTPGroup, InputOTPSlot } from "@/components/ui/input-otp";
import { useI18n } from "@/i18n/I18nProvider";
import { supabase } from "@/integrations/supabase/client";
import { lovable } from "@/integrations/lovable/index";
import { useAuth } from "@/hooks/useAuth";
import {
  completeOAuthCallback,
  getGoogleRedirectTo,
  openOAuthInSystemBrowser,
  parseOAuthCallbackUrl,
} from "@/lib/google-auth";
import { executeRecaptcha, loadRecaptchaScript } from "@/lib/recaptcha-client";
import type { RecaptchaAction } from "@/lib/recaptcha-policy";
import { getRecaptchaSiteKey, verifyRecaptchaToken } from "@/lib/recaptcha.functions";
import logo from "@/assets/bible-light-logo.png.asset.json";
import { clearAuthReturn, getAuthReturn, rememberAuthReturn, safeAuthReturn } from "@/lib/auth-return";

const isMobile = isMobileApp;

export const Route = createFileRoute("/auth")({
  staticData: { sitemap: false },
  validateSearch: (search: Record<string, unknown>): { redirect?: string } => {
    const redirect = safeAuthReturn(search["redirect"]);
    return redirect ? { redirect } : {};
  },
  head: () => ({
    meta: [
      { title: "Connexion — Bible Light" },
      { name: "description", content: "Connectez-vous pour synchroniser vos notes, favoris, surlignages et votre lecture." },
      { property: "og:title", content: "Connexion — Bible Light" },
      { property: "og:description", content: "Votre étude biblique synchronisée sur tous vos appareils." },
      { property: "og:type", content: "website" },
      { name: "twitter:card", content: "summary" },
    ],
  }),
  component: AuthPage,
});

const NETWORK_TIMEOUT_MS = 25000;

function isNetworkError(message?: string) {
  return !!message && /failed to fetch|network|load failed|fetch/i.test(message);
}

/** Runs an auth call with a timeout so the button never stays stuck on "Loading". */
async function withTimeout<T>(p: Promise<T>): Promise<T> {
  let timer: ReturnType<typeof setTimeout> | undefined;
  const timeout = new Promise<never>((_, reject) => {
    timer = setTimeout(() => reject(new Error("__timeout__")), NETWORK_TIMEOUT_MS);
  });
  try {
    return await Promise.race([p, timeout]);
  } finally {
    if (timer) clearTimeout(timer);
  }
}

function AuthPage() {
  const { t } = useI18n();
  const navigate = useNavigate();
  const { user } = useAuth();
  const { redirect } = Route.useSearch();
  const returnTarget = useRef<string | null>(null);
  const returnAfterSignIn = useCallback(async () => {
    // The auth event and the form promise can finish in either order.
    const href = returnTarget.current ?? getAuthReturn(redirect);
    returnTarget.current = href;
    await navigate({ href, replace: true });
    clearAuthReturn();
  }, [navigate, redirect]);
  useEffect(() => { if (redirect) rememberAuthReturn(redirect); }, [redirect]);
  const [mode, setMode] = useState<"in" | "up">("in");
  const [step, setStep] = useState<"form" | "verify" | "reset">("form");
  const [email, setEmail] = useState("");
  const [password, setPassword] = useState("");
  const [otp, setOtp] = useState("");
  const [msg, setMsg] = useState<string | null>(null);
  const [busy, setBusy] = useState(false);
  const [googleBusy, setGoogleBusy] = useState(false);
  const [resendIn, setResendIn] = useState(30);
  const [recaptchaSiteKey, setRecaptchaSiteKey] = useState<string | null>(null);
  const getSiteKeyFn = useServerFn(getRecaptchaSiteKey);
  const verifyRecaptchaFn = useServerFn(verifyRecaptchaToken);

  useEffect(() => {
    if (isMobile) return;
    let cancelled = false;
    void getSiteKeyFn()
      .then(({ siteKey }) => {
        if (cancelled || !siteKey) return;
        setRecaptchaSiteKey(siteKey);
        void loadRecaptchaScript(siteKey).catch(() => {});
      })
      .catch(() => {});
    return () => { cancelled = true; };
  }, [getSiteKeyFn]);

  const checkRecaptcha = async (action: RecaptchaAction): Promise<boolean> => {
    if (isMobile || !recaptchaSiteKey) return true;
    try {
      const token = await withTimeout(executeRecaptcha(recaptchaSiteKey, action));
      const check = await withTimeout(verifyRecaptchaFn({ data: { token, action } }));
      if (!check.ok && check.reason !== "not_configured") {
        setMsg(t("auth.err_captcha"));
        return false;
      }
      return true;
    } catch {
      setMsg(t("auth.err_captcha"));
      return false;
    }
  };

  useEffect(() => {
    if (step === "form" || resendIn <= 0) return;
    const timer = window.setTimeout(() => setResendIn((value) => value - 1), 1000);
    return () => window.clearTimeout(timer);
  }, [resendIn, step]);

  const friendly = (message?: string) => {
    if (message === "__timeout__") return t("auth.timeout");
    if ((typeof navigator !== "undefined" && navigator.onLine === false) || isNetworkError(message)) return t("auth.offline");
    const m = (message ?? "").toLowerCase();
    if (m.includes("invalid login")) return t("auth.err_credentials");
    if (m.includes("already registered") || m.includes("already been registered")) return t("auth.err_exists");
    if (m.includes("not confirmed")) return t("auth.err_unconfirmed");
    if (m.includes("weak") || m.includes("password should")) return t("auth.err_weak");
    if (m.includes("rate limit") || m.includes("too many") || m.includes("security purposes")) return t("auth.err_rate");
    if (m.includes("unsupported provider") || m.includes("missing oauth") || m.includes("provider is not enabled")) {
      return t("auth.err_google_not_configured");
    }
    return message ?? t("auth.timeout");
  };

  const submit = async (e: React.FormEvent) => {
    e.preventDefault();
    setMsg(null);
    if (typeof navigator !== "undefined" && navigator.onLine === false) {
      setMsg(t("auth.offline"));
      return;
    }
    setBusy(true);
    try {
      const humanOk = await checkRecaptcha(mode === "in" ? "login" : "signup");
      if (!humanOk) return;
      if (mode === "in") {
        const { error } = await withTimeout(supabase.auth.signInWithPassword({ email, password }));
        if (error) setMsg(friendly(error.message));
        else void returnAfterSignIn();
      } else {
        const { data, error } = await withTimeout(supabase.auth.signUp({ email, password }));
        if (error) setMsg(friendly(error.message));
        else if (data.session) void returnAfterSignIn();
        else {
          setStep("verify");
          setResendIn(30);
        }
      }
    } catch (err) {
      setMsg(friendly(err instanceof Error ? err.message : undefined));
    } finally {
      setBusy(false);
    }
  };

  const verify = async (e: React.FormEvent) => {
    e.preventDefault();
    if (otp.length !== 6) return;
    setBusy(true);
    setMsg(null);
    try {
      const { error } = await withTimeout(supabase.auth.verifyOtp({ email, token: otp, type: "signup" }));
      if (error) setMsg(isNetworkError(error.message) ? t("auth.offline") : t("auth.code_invalid"));
      else void returnAfterSignIn();
    } catch (err) {
      setMsg(friendly(err instanceof Error ? err.message : undefined));
    } finally {
      setBusy(false);
    }
  };

  const resend = async () => {
    if (resendIn > 0 || busy) return;
    setBusy(true);
    setMsg(null);
    try {
      const { error } = await withTimeout(supabase.auth.resend({ type: "signup", email }));
      if (error) setMsg(friendly(error.message));
      else {
        setMsg(t("auth.code_resent"));
        setResendIn(30);
      }
    } catch (err) {
      setMsg(friendly(err instanceof Error ? err.message : undefined));
    } finally {
      setBusy(false);
    }
  };

  const [newPassword, setNewPassword] = useState("");

  const forgot = async () => {
    setMsg(null);
    if (!email) { setMsg(t("auth.reset_need_email")); return; }
    if (typeof navigator !== "undefined" && navigator.onLine === false) { setMsg(t("auth.offline")); return; }
    setBusy(true);
    try {
      const humanOk = await checkRecaptcha("reset_password");
      if (!humanOk) return;
      const { error } = await withTimeout(supabase.auth.resetPasswordForEmail(email, { redirectTo: `${window.location.origin}/auth` }));
      if (error) setMsg(friendly(error.message));
      else { setOtp(""); setNewPassword(""); setStep("reset"); setResendIn(30); }
    } catch (err) {
      setMsg(friendly(err instanceof Error ? err.message : undefined));
    } finally {
      setBusy(false);
    }
  };

  const reset = async (e: React.FormEvent) => {
    e.preventDefault();
    if (otp.length !== 6 || newPassword.length < 8) return;
    setBusy(true);
    setMsg(null);
    try {
      const v = await withTimeout(supabase.auth.verifyOtp({ email, token: otp, type: "recovery" }));
      if (v.error) { setMsg(isNetworkError(v.error.message) ? t("auth.offline") : t("auth.code_invalid")); return; }
      const u = await withTimeout(supabase.auth.updateUser({ password: newPassword }));
      if (u.error) setMsg(friendly(u.error.message));
      else void returnAfterSignIn();
    } catch (err) {
      setMsg(friendly(err instanceof Error ? err.message : undefined));
    } finally {
      setBusy(false);
    }
  };

  const google = async () => {
    setMsg(null);
    if (typeof navigator !== "undefined" && navigator.onLine === false) {
      setMsg(t("auth.offline"));
      return;
    }
    setGoogleBusy(true);
    try {
      if (isMobile) {
        const redirectTo = getGoogleRedirectTo(true);
        const { data, error } = await withTimeout(
          supabase.auth.signInWithOAuth({
            provider: "google",
            options: { redirectTo, skipBrowserRedirect: true },
          }),
        );
        if (error) {
          setMsg(friendly(error.message));
          setGoogleBusy(false);
          return;
        }
        if (data?.url) {
          await openOAuthInSystemBrowser(data.url);
        } else {
          setMsg(t("auth.err_google"));
        }
        setGoogleBusy(false);
        return;
      }
      const result = await withTimeout(
        lovable.auth.signInWithOAuth("google", {
          redirect_uri: `${window.location.origin}/auth`,
        }),
      );
      if (result.error) {
        setMsg(friendly(result.error instanceof Error ? result.error.message : String(result.error)));
        setGoogleBusy(false);
        return;
      }
      if (result.redirected) return;
      setGoogleBusy(false);
      void returnAfterSignIn();
    } catch (err) {
      setMsg(friendly(err instanceof Error ? err.message : undefined));
      setGoogleBusy(false);
    }
  };

  useEffect(() => {
    if (typeof window === "undefined") return;
    const payload = parseOAuthCallbackUrl(window.location.href);
    if (!payload) return;
    setGoogleBusy(true);
    void completeOAuthCallback(window.location.href).then((res) => {
      if (res.ok) {
        window.history.replaceState({}, "", "/auth");
        void returnAfterSignIn();
      } else if (res.error) {
        setMsg(friendly(res.error));
        window.history.replaceState({}, "", "/auth");
      }
      setGoogleBusy(false);
    });
  }, [returnAfterSignIn]);

  const maskedEmail = email.replace(/^(.)(.*)(@.*)$/, (_, first: string, middle: string, domain: string) =>
    `${first}${"*".repeat(Math.min(Math.max(middle.length, 5), 18))}${domain}`,
  );

  useEffect(() => {
    if (user) void returnAfterSignIn();
  }, [user, returnAfterSignIn]);

  if (user) return <SignedIn email={user.email ?? ""} onContinue={returnAfterSignIn} />;

  if (step === "reset") {
    return (
      <main className="auth-page min-h-dvh px-4 py-8 sm:px-6 sm:py-12">
        <div className="mx-auto flex min-h-[calc(100dvh-6rem)] max-w-3xl flex-col items-center justify-center">
          <img src={logo.url} alt={t("app.name")} className="mb-7 h-20 w-36 object-contain" />
          <section className="auth-verify-card w-full max-w-xl px-6 py-10 text-center sm:px-12 sm:py-12">
            <h1 className="font-sans text-2xl font-bold sm:text-3xl">{t("auth.reset_title")}</h1>
            <p className="mx-auto mt-3 max-w-md text-sm leading-6 text-muted-foreground">
              {t("auth.reset_desc")} <strong className="text-foreground">{maskedEmail}</strong>
            </p>
            <form onSubmit={reset} className="mt-8 space-y-4">
              <InputOTP maxLength={6} pattern={REGEXP_ONLY_DIGITS} value={otp} onChange={setOtp} autoFocus aria-label={t("auth.code_label")} containerClassName="justify-center gap-0">
                <InputOTPGroup>
                  {Array.from({ length: 6 }, (_, index) => (
                    <InputOTPSlot key={index} index={index} className="h-14 w-11 bg-card text-lg sm:w-14" />
                  ))}
                </InputOTPGroup>
              </InputOTP>
              <PasswordInput required minLength={8} autoComplete="new-password" value={newPassword} onChange={(e) => setNewPassword(e.target.value)} placeholder={t("auth.password")} className="h-12 bg-background" />
              <Button type="submit" disabled={busy || otp.length !== 6 || newPassword.length < 8} className="h-12 w-full rounded-md text-base">
                {busy ? t("common.loading") : t("auth.reset_save")}
              </Button>
            </form>
            {msg ? <p role="status" className="mt-4 text-sm text-muted-foreground">{msg}</p> : null}
            <Button type="button" variant="ghost" disabled={resendIn > 0 || busy} onClick={forgot} className="mt-5">
              {resendIn > 0 ? `${t("auth.resend_in")} ${resendIn} ${t("auth.seconds")}` : t("auth.resend")}
            </Button>
            <div className="mt-3">
              <Button type="button" variant="ghost" onClick={() => { setStep("form"); setOtp(""); setMsg(null); }} className="text-muted-foreground">
                <ArrowLeft aria-hidden="true" /> {t("auth.signin")}
              </Button>
            </div>
          </section>
        </div>
      </main>
    );
  }

  if (step === "verify") {
    return (
      <main className="auth-page min-h-dvh px-4 py-8 sm:px-6 sm:py-12">
        <div className="mx-auto flex min-h-[calc(100dvh-6rem)] max-w-3xl flex-col items-center justify-center">
          <img src={logo.url} alt={t("app.name")} className="mb-7 h-20 w-36 object-contain" />
          <section className="auth-verify-card w-full max-w-xl px-6 py-10 text-center sm:px-12 sm:py-12">
            <div className="mx-auto grid h-16 w-16 place-items-center rounded-full bg-accent text-primary">
              <MailCheck className="h-7 w-7" aria-hidden="true" />
            </div>
            <h1 className="mt-7 font-sans text-2xl font-bold sm:text-3xl">{t("auth.verify_title")}</h1>
            <p className="mx-auto mt-3 max-w-md text-sm leading-6 text-muted-foreground sm:text-base">
              {t("auth.verify_sent")} <strong className="text-foreground">{maskedEmail}</strong>. {t("auth.verify_instruction")}
            </p>
            <form onSubmit={verify} className="mt-8">
              <InputOTP
                maxLength={6}
                pattern={REGEXP_ONLY_DIGITS}
                value={otp}
                onChange={setOtp}
                autoFocus
                aria-label={t("auth.code_label")}
                containerClassName="justify-center gap-0"
              >
                <InputOTPGroup>
                  {Array.from({ length: 6 }, (_, index) => (
                    <InputOTPSlot key={index} index={index} className="h-14 w-11 bg-card text-lg sm:w-14" />
                  ))}
                </InputOTPGroup>
              </InputOTP>
              <Button type="submit" disabled={busy || otp.length !== 6} className="mt-8 h-12 w-full rounded-md text-base">
                {busy ? t("common.loading") : t("auth.continue")}
              </Button>
            </form>
            {msg ? <p role="status" className="mt-4 text-sm text-muted-foreground">{msg}</p> : null}
            <Button type="button" variant="ghost" disabled={resendIn > 0 || busy} onClick={resend} className="mt-5">
              {resendIn > 0 ? `${t("auth.resend_in")} ${resendIn} ${t("auth.seconds")}` : t("auth.resend")}
            </Button>
            <div className="mt-5">
              <Button
                type="button"
                variant="ghost"
                onClick={() => { setStep("form"); setOtp(""); setMsg(null); }}
                className="text-muted-foreground"
              >
                <ArrowLeft aria-hidden="true" /> {t("auth.other_account")}
              </Button>
            </div>
          </section>
        </div>
      </main>
    );
  }

  return (
    <main className="auth-page flex min-h-dvh w-full items-center overflow-x-hidden px-3 pb-[max(0.5rem,env(safe-area-inset-bottom))] pt-[max(0.5rem,env(safe-area-inset-top))] sm:px-8 lg:px-12">
      <section className="auth-shell mx-auto grid w-full min-w-0 max-w-6xl overflow-hidden lg:grid-cols-[1.03fr_1fr]">
        <div className="auth-welcome relative hidden min-h-[620px] min-w-0 flex-col p-14 lg:flex">
          <img src={logo.url} alt={t("app.name")} className="h-24 w-44 object-contain object-left" />
          <div className="my-auto max-w-md">
            <p className="font-sans text-5xl font-bold leading-[1.05] text-primary-foreground">{t("auth.welcome")}</p>
            <p className="mt-7 text-lg leading-8 text-primary-foreground/75">{t("auth.welcome_desc")}</p>
          </div>
          <p className="text-sm text-primary-foreground/60">© 2026 BIBLE LIGHT — {t("app.tagline")}</p>
        </div>

        <div className="flex min-w-0 flex-col justify-center bg-card px-4 py-4 sm:px-12 sm:py-8 lg:min-h-[620px] lg:px-16">
          <img src={logo.url} alt={t("app.name")} className="mx-auto mb-1.5 h-[clamp(2.75rem,8vh,4.5rem)] w-auto object-contain lg:hidden" />
          <div className="mx-auto w-full min-w-0 max-w-md">
            <h1 className="text-center font-sans text-2xl font-bold sm:text-3xl">{mode === "in" ? t("auth.signin") : t("auth.signup")}</h1>
            <div className="mx-auto mt-1.5 h-1 w-14 rounded-full bg-gold sm:mt-3" />
            <Button type="button" variant="outline" disabled={googleBusy || busy} onClick={google} className="mt-[clamp(0.75rem,2vh,1.75rem)] h-11 w-full min-w-0 whitespace-normal bg-secondary px-3 text-sm shadow-soft sm:h-12 sm:text-base">
              {googleBusy ? <Loader2 className="h-5 w-5 animate-spin" aria-hidden="true" /> : <GoogleIcon />}
              <span className="min-w-0">{googleBusy ? t("common.loading") : t("auth.google")}</span>
            </Button>
            <p className="mt-1.5 text-center text-xs leading-4 text-muted-foreground">
              {mode === "in" ? t("auth.google_hint") : t("auth.signup_hint")}
            </p>
            <div className="my-[clamp(0.5rem,1.8vh,1.25rem)] flex items-center gap-4 text-xs uppercase text-muted-foreground">
              <span className="h-px min-w-0 flex-1 bg-border" /><span>{t("auth.or")}</span><span className="h-px min-w-0 flex-1 bg-border" />
            </div>
            <form onSubmit={submit} className="space-y-2 sm:space-y-3">
              <input type="email" required value={email} onChange={(e) => setEmail(e.target.value)} placeholder={t("auth.email")} autoComplete="email" className="box-border h-11 w-full min-w-0 rounded-xl border border-input bg-background px-4 text-sm outline-none focus:border-gold sm:h-12" />
              <PasswordInput required minLength={8} autoComplete={mode === "in" ? "current-password" : "new-password"} value={password} onChange={(e) => setPassword(e.target.value)} placeholder={t("auth.password")} className="h-11 min-w-0 bg-background sm:h-12" />
              <Button disabled={busy || googleBusy} className="h-11 w-full rounded-md text-base font-semibold sm:h-12">
                {busy ? t("common.loading") : mode === "in" ? t("auth.signin") : t("auth.signup")}
              </Button>
            </form>
            {mode === "in" ? (
              <Button type="button" variant="link" disabled={busy} onClick={forgot} className="mt-1 h-auto w-full py-1 text-sm text-muted-foreground">
                {t("auth.forgot")}
              </Button>
            ) : null}
            {msg ? <p role="status" className="mt-3 text-center text-sm text-muted-foreground">{msg}</p> : null}
            <Button type="button" variant="link" onClick={() => { setMode(mode === "in" ? "up" : "in"); setMsg(null); }} className="mt-2 h-auto w-full whitespace-normal py-1 text-center text-gold">
              {mode === "in" ? t("auth.switch_signup") : t("auth.switch_signin")}
            </Button>
            <Button type="button" variant="outline" asChild className="mt-1.5 h-10 w-full whitespace-normal border-gold/60 py-1.5 text-gold sm:h-11">
              <Link to="/">{t("auth.without_account")} <ArrowRight aria-hidden="true" /></Link>
            </Button>
            <p className="mt-[clamp(0.4rem,1.5vh,1.25rem)] text-center text-xs leading-4 text-muted-foreground">
              {t("auth.terms_prefix")} <Link to="/confidentialite" className="text-gold hover:underline">{t("auth.terms_link")}</Link>.
            </p>
            {recaptchaSiteKey ? (
              <p className="mt-1 text-center text-[11px] leading-4 text-muted-foreground/80">
                {t("auth.recaptcha_notice")}
              </p>
            ) : null}
          </div>
        </div>
      </section>
    </main>
  );
}

function GoogleIcon() {
  return (
    <svg viewBox="0 0 48 48" className="h-5 w-5 shrink-0" aria-hidden="true">
      <path fill="#FFC107" d="M43.6 20.5H42V20H24v8h11.3C33.7 32.7 29.2 36 24 36c-6.6 0-12-5.4-12-12s5.4-12 12-12c3.1 0 5.8 1.2 7.9 3.1l5.7-5.7C34 6.1 29.3 4 24 4 12.9 4 4 12.9 4 24s8.9 20 20 20 20-8.9 20-20c0-1.3-.1-2.4-.4-3.5z"/>
      <path fill="#FF3D00" d="M6.3 14.7l6.6 4.8C14.7 15.1 19 12 24 12c3.1 0 5.8 1.2 7.9 3.1l5.7-5.7C34 6.1 29.3 4 24 4 16.3 4 9.7 8.3 6.3 14.7z"/>
      <path fill="#4CAF50" d="M24 44c5.2 0 9.9-2 13.4-5.2l-6.2-5.2C29.2 35.1 26.7 36 24 36c-5.2 0-9.6-3.3-11.3-7.9l-6.5 5C9.5 39.6 16.2 44 24 44z"/>
      <path fill="#1976D2" d="M43.6 20.5H42V20H24v8h11.3c-.8 2.2-2.2 4.2-4.1 5.6l6.2 5.2C37 39.2 44 34 44 24c0-1.3-.1-2.4-.4-3.5z"/>
    </svg>
  );
}

function SignedIn({ email, onContinue }: { email: string; onContinue: () => Promise<void> }) {
  const { t } = useI18n();
  return (
    <main className="auth-page grid min-h-dvh place-items-center px-4">
      <section className="auth-verify-card w-full max-w-md p-8 text-center">
        <img src={logo.url} alt={t("app.name")} className="mx-auto h-24 w-40 object-contain" />
        <p className="mt-4 text-sm text-muted-foreground">{email}</p>
        <Button onClick={() => void onContinue()} className="mt-6 w-full">{t("auth.continue")}</Button>
        <Button variant="ghost" onClick={() => supabase.auth.signOut()} className="mt-2 w-full">{t("auth.signout")}</Button>
      </section>
    </main>
  );
}
