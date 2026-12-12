import { createServerFn } from "@tanstack/react-start";
import { z } from "zod";
import { requireSupabaseAuth } from "@/integrations/supabase/auth-middleware";
import { audit, requirePerm } from "./admin-auth.server";

type SubRow = { user_id: string; plan: string; provider: string; status: string; current_period_end: string | null; purchase_token: string | null; product_id: string | null; auto_renewing: boolean; note: string | null; updated_at: string };
// Columns added by migration 0015; loosely typed until generated types catch up.
// eslint-disable-next-line @typescript-eslint/no-explicit-any
const subsTable = (c: any) => c.from("subscriptions") as any;

async function applyPlay(userId: string, token: string) {
  const { getPlaySubscription, acknowledgePlay } = await import("./play-billing.server");
  const { supabaseAdmin } = await import("@/integrations/supabase/client.server");
  const s = await getPlaySubscription(token);
  if (s.status === "active" && !s.acknowledged) await acknowledgePlay(token).catch(() => undefined);
  await subsTable(supabaseAdmin).upsert({
    user_id: userId, plan: "premium", provider: "google_play", status: s.status,
    current_period_end: s.expiry, purchase_token: token, product_id: s.productId, auto_renewing: s.autoRenewing, updated_at: new Date().toISOString(),
  });
  return s;
}

/** Called by the Android app after a Google Play purchase; the token is verified with Google before granting Premium. */
export const verifyPlayPurchase = createServerFn({ method: "POST" })
  .middleware([requireSupabaseAuth])
  .inputValidator((d) => z.object({ token: z.string().min(10).max(4000) }).parse(d))
  .handler(async ({ data, context }) => {
    const { supabaseAdmin } = await import("@/integrations/supabase/client.server");
    const { data: other } = await subsTable(supabaseAdmin).select("user_id").eq("purchase_token", data.token).neq("user_id", context.userId).maybeSingle();
    if (other) throw new Error("Cet achat appartient déjà à un autre compte.");
    const { getPlaySubscription } = await import("./play-billing.server");
    const check = await getPlaySubscription(data.token);
    if (!check.accountId || check.accountId !== context.userId) throw new Error("Cet achat n'est pas lié à votre compte.");
    const s = await applyPlay(context.userId, data.token);
    return { status: s.status, expiry: s.expiry };
  });

export const mySubscription = createServerFn({ method: "GET" })
  .middleware([requireSupabaseAuth])
  .handler(async ({ context }) => {
    const { data } = await subsTable(context.supabase).select("status, current_period_end, provider, auto_renewing").eq("user_id", context.userId).maybeSingle();
    return data as Pick<SubRow, "status" | "current_period_end" | "provider" | "auto_renewing"> | null;
  });

export type AdminSub = { userId: string; email: string; status: string; provider: string; periodEnd: string | null; autoRenewing: boolean; hasToken: boolean; note: string | null; updatedAt: string };

export const adminListSubscriptions = createServerFn({ method: "GET" })
  .middleware([requireSupabaseAuth])
  .handler(async ({ context }): Promise<AdminSub[]> => {
    await requirePerm(context, "users_view");
    const { supabaseAdmin } = await import("@/integrations/supabase/client.server");
    const { data } = await subsTable(supabaseAdmin).select("*").order("updated_at", { ascending: false });
    const out: AdminSub[] = [];
    for (const r of (data ?? []) as SubRow[]) {
      const { data: u } = await supabaseAdmin.auth.admin.getUserById(r.user_id);
      out.push({ userId: r.user_id, email: u.user?.email ?? r.user_id, status: r.status, provider: r.provider, periodEnd: r.current_period_end, autoRenewing: r.auto_renewing, hasToken: !!r.purchase_token, note: r.note, updatedAt: r.updated_at });
    }
    return out;
  });

export const adminSubscriptionAction = createServerFn({ method: "POST" })
  .middleware([requireSupabaseAuth])
  .inputValidator((d) =>
    z.object({
      action: z.enum(["grant", "lifetime", "cancel", "revoke", "refresh"]),
      userId: z.string().uuid().optional(),
      email: z.string().trim().email().optional(),
      days: z.number().int().min(1).max(3650).optional(),
      note: z.string().trim().max(200).optional(),
    }).parse(d),
  )
  .handler(async ({ data, context }) => {
    const staff = await requirePerm(context, "users");
    const selfTarget = (id: string | undefined) => id === context.userId;
    const { supabaseAdmin } = await import("@/integrations/supabase/client.server");
    let userId = data.userId;
    if (!userId && data.email) {
      for (let page = 1; page <= 20 && !userId; page++) {
        const { data: l } = await supabaseAdmin.auth.admin.listUsers({ page, perPage: 200 });
        userId = l.users.find((u) => u.email?.toLowerCase() === data.email!.toLowerCase())?.id;
        if (l.users.length < 200) break;
      }
    }
    if (!userId) throw new Error("Utilisateur introuvable.");
    if ((data.action === "grant" || data.action === "lifetime") && selfTarget(userId)) throw new Error("Vous ne pouvez pas vous attribuer Premium vous-même.");
    const { data: row } = (await subsTable(supabaseAdmin).select("*").eq("user_id", userId).maybeSingle()) as { data: SubRow | null };
    const play = await import("./play-billing.server");
    const now = new Date().toISOString();
    if (data.action === "lifetime") {
      if (!staff.roles.includes("super_admin") && !staff.roles.includes("admin")) throw new Error("Réservé aux administrateurs.");
      await subsTable(supabaseAdmin).upsert({ user_id: userId, plan: "premium", provider: "manual", status: "active", current_period_end: null, auto_renewing: false, note: data.note || "Grâce Premium à vie", updated_at: now });
    } else if (data.action === "grant") {
      const end = new Date(Date.now() + (data.days ?? 30) * 86400_000).toISOString();
      await subsTable(supabaseAdmin).upsert({ user_id: userId, plan: "premium", provider: "manual", status: "active", current_period_end: end, auto_renewing: false, note: data.note ?? null, updated_at: now });
    } else if (data.action === "cancel") {
      if (row?.provider === "google_play" && row.purchase_token) { await play.cancelPlay(row.purchase_token); await applyPlay(userId, row.purchase_token); }
      else await subsTable(supabaseAdmin).update({ auto_renewing: false, updated_at: now }).eq("user_id", userId);
    } else if (data.action === "revoke") {
      if (row?.provider === "google_play" && row.purchase_token) await play.revokePlay(row.purchase_token);
      await subsTable(supabaseAdmin).update({ status: "canceled", current_period_end: now, auto_renewing: false, updated_at: now }).eq("user_id", userId);
    } else if (data.action === "refresh") {
      if (row?.provider !== "google_play" || !row.purchase_token) throw new Error("Aucun achat Google Play à vérifier.");
      await applyPlay(userId, row.purchase_token);
    }
    await audit(context, staff.email, `subscription.${data.action}`, userId, { days: data.days, note: data.note });
    return { ok: true };
  });
