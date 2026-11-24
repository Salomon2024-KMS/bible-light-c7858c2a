import { useState } from "react";
import { useAuth } from "@/hooks/useAuth";
import { useI18n } from "@/i18n/I18nProvider";
import { supabase } from "@/integrations/supabase/client";
import { PasswordInput } from "./PasswordInput";

export function ForcePasswordChange() {
  const { user } = useAuth();
  const { t } = useI18n();
  const [cur, setCur] = useState("");
  const [pw, setPw] = useState("");
  const [pw2, setPw2] = useState("");
  const [msg, setMsg] = useState<string | null>(null);
  const [busy, setBusy] = useState(false);

  const [later, setLater] = useState(false);
  const [open, setOpen] = useState(false);

  if (later || !user?.user_metadata?.['must_change_password']) return null;

  const submit = async (e: React.FormEvent) => {
    e.preventDefault();
    if (pw !== pw2) return setMsg(t("fpc.mismatch"));
    setBusy(true);
    setMsg(null);
    const { error } = await supabase.auth.updateUser({ password: pw, current_password: cur, data: { must_change_password: false } } as Parameters<typeof supabase.auth.updateUser>[0]);
    setBusy(false);
    if (error) {
      const m = error.message.toLowerCase();
      const code = (error as { code?: string }).code;
      if (m.includes("weak") || m.includes("guess") || code === "weak_password") setMsg(t("fpc.weak"));
      else if (m.includes("different") || m.includes("same")) setMsg(t("fpc.same"));
      else if (m.includes("current password") || code === "current_password_required" || code === "invalid_credentials") setMsg(t("fpc.current_bad"));
      else setMsg(error.message);
    }
  };

  if (!open)
    return (
      <div className="fixed inset-x-3 top-3 z-50 mx-auto flex max-w-lg items-center gap-3 rounded-2xl border border-border bg-card p-3 text-sm text-card-foreground shadow-lg">
        <p className="min-w-0 flex-1">{t("fpc.title")}</p>
        <button type="button" onClick={() => setOpen(true)} className="shrink-0 rounded-full bg-primary px-3 py-1.5 text-xs font-semibold text-primary-foreground">
          {t("fpc.open")}
        </button>
        <button type="button" onClick={() => setLater(true)} aria-label={t("fpc.later")} className="shrink-0 px-1 text-lg leading-none text-muted-foreground">
          ×
        </button>
      </div>
    );

  return (
    <div className="fixed inset-0 z-[100] flex items-center justify-center bg-background/95 px-4 backdrop-blur">
      <form onSubmit={submit} className="card-premium w-full max-w-sm space-y-3 p-6">
        <h2 className="font-display text-2xl">{t("fpc.title")}</h2>
        <p className="text-sm text-muted-foreground">{t("fpc.desc")}</p>
        <p className="text-xs text-muted-foreground">{t("fpc.hint")}</p>
        <PasswordInput required minLength={8} autoComplete="new-password" value={pw} onChange={(e) => setPw(e.target.value)} placeholder={t("fpc.new")} />
        <PasswordInput required minLength={8} autoComplete="new-password" value={pw2} onChange={(e) => setPw2(e.target.value)} placeholder={t("fpc.confirm")} />
        <button disabled={busy} className="w-full rounded-full bg-primary py-3 text-sm font-semibold text-primary-foreground disabled:opacity-60">
          {t("fpc.save")}
        </button>
        {msg ? <p className="text-sm text-destructive">{msg}</p> : null}
        <button type="button" onClick={() => setOpen(false)} className="w-full rounded-full border border-border py-2.5 text-sm font-semibold">
          {t("fpc.later")}
        </button>
      </form>
    </div>
  );
}
