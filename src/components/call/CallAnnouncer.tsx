import { useEffect } from "react";
import { useNavigate, useRouterState } from "@tanstack/react-router";
import { toast } from "sonner";
import { useI18n } from "@/i18n/I18nProvider";
import { useAuth } from "@/hooks/useAuth";
import { supabase } from "@/integrations/supabase/client";

const SEEN_KEY = "bible-light.calls-announced";
const CHECK_MS = 60000;

function seenIds(): string[] {
  try { return JSON.parse(sessionStorage.getItem(SEEN_KEY) ?? "[]") as string[]; } catch { return []; }
}

/** Tells a signed-in person, once per meeting, that a listed meeting has opened while the app is on screen. */
export function CallAnnouncer() {
  const { t } = useI18n();
  const { user } = useAuth();
  const navigate = useNavigate();
  const inCall = useRouterState({ select: (s) => s.location.pathname.startsWith("/appels/") });

  useEffect(() => {
    if (!user || inCall) return;
    let stopped = false;
    const check = async () => {
      if (document.visibilityState !== "visible") return;
      const { data } = await supabase.rpc("list_open_calls");
      if (stopped || !data) return;
      const seen = seenIds();
      for (const call of data) {
        if (call.mine || seen.includes(call.id)) continue;
        seen.push(call.id);
        const text = t("call.notify").replace("{name}", call.host_name).replace("{title}", call.title);
        toast(text, { duration: 15000, action: { label: t("call.join"), onClick: () => void navigate({ to: "/appels/$code", params: { code: call.code } }) } });
      }
      try { sessionStorage.setItem(SEEN_KEY, JSON.stringify(seen.slice(-100))); } catch { /* storage is optional */ }
    };
    void check();
    const timer = setInterval(() => void check(), CHECK_MS);
    const onVisible = () => void check();
    document.addEventListener("visibilitychange", onVisible);
    return () => { stopped = true; clearInterval(timer); document.removeEventListener("visibilitychange", onVisible); };
  }, [user, inCall, t, navigate]);

  return null;
}
