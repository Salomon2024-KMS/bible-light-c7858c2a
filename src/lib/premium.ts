/** Premium status (5 $/month, no ads). Staff accounts are always exempt from ads. */
import { useQuery } from "@tanstack/react-query";
import { supabase } from "@/integrations/supabase/client";
import { useAuth } from "@/hooks/useAuth";

export const PREMIUM_PRICE_USD = 5;
/** Ad cadence rules (see project memory: monetization). */
export const STUDY_AD_EVERY = 3;
export const HYMN_AD_EVERY = 6;

export function usePremium() {
  const { user, ready: authReady } = useAuth();
  const q = useQuery({
    queryKey: ["premium", user?.id],
    enabled: !!user,
    staleTime: 5 * 60_000,
    queryFn: async () => {
      const [sub, roles] = await Promise.all([
        supabase.from("subscriptions").select("status, current_period_end").eq("user_id", user!.id).maybeSingle(),
        supabase.from("user_roles").select("role").eq("user_id", user!.id),
      ]);
      const s = sub.data;
      const premium = !!s && s.status === "active" && (!s.current_period_end || new Date(s.current_period_end) > new Date());
      const staff = (roles.data ?? []).some((r) => r.role !== "user");
      return { premium, staff };
    },
  });
  const premium = q.data?.premium ?? false;
  const staff = q.data?.staff ?? false;
  // Wait for the session check before deciding: otherwise ads fire for Premium users at launch.
  return { premium, staff, adFree: premium || staff, ready: authReady && (!user || q.isFetched) };
}

/** Counts reads per kind on the device and returns true when an ad break is due. */
export function countRead(kind: "study" | "hymn", every: number) {
  if (typeof localStorage === "undefined") return false;
  const k = `bl-reads-${kind}`;
  const n = Number(localStorage.getItem(k) ?? 0) + 1;
  localStorage.setItem(k, String(n));
  return n % every === 0;
}
