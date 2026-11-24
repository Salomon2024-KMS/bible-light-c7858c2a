export type StaffRole = "super_admin" | "admin" | "content_manager" | "moderator";
export type Perm = "users" | "users_view" | "content" | "questions" | "audit" | "ai";

export const ROLE_PERMS: Record<StaffRole, Perm[]> = {
  super_admin: ["users", "users_view", "content", "questions", "audit", "ai"],
  admin: ["users", "users_view", "content", "questions", "audit", "ai"],
  content_manager: ["content"],
  moderator: ["users_view", "questions"],
};

type Ctx = { supabase: unknown; userId: string; claims?: unknown };

export async function getStaff(context: Ctx) {
  const sb = context.supabase as {
    from: (t: "user_roles") => { select: (c: string) => { eq: (k: string, v: string) => PromiseLike<{ data: { role: string }[] | null }> } };
  };
  const { data } = await sb.from("user_roles").select("role").eq("user_id", context.userId);
  const roles = (data ?? []).map((r) => r.role).filter((r): r is StaffRole => r in ROLE_PERMS);
  const perms = [...new Set(roles.flatMap((r) => ROLE_PERMS[r]))];
  const email = String((context.claims as { email?: string } | undefined)?.email ?? "");
  return { roles, perms, email };
}

export async function requirePerm(context: Ctx, perm: Perm) {
  const s = await getStaff(context);
  if (!s.perms.includes(perm)) throw new Error("Forbidden");
  return s;
}

export async function audit(context: Ctx, email: string, action: string, target: string, details: Record<string, unknown> = {}, viaAi = false) {
  const { supabaseAdmin } = await import("@/integrations/supabase/client.server");
  await supabaseAdmin.from("admin_audit_log").insert({ actor_id: context.userId, actor_email: email, action, target, details: details as never, via_ai: viaAi });
}
