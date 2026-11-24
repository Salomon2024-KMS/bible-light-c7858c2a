import { createServerFn } from "@tanstack/react-start";
import { z } from "zod";
import { requireSupabaseAuth } from "@/integrations/supabase/auth-middleware";
import { getStaff, requirePerm, type StaffRole } from "./admin-auth.server";
import { opUpdateUser } from "./admin-ops.server";

export const amIAdmin = createServerFn({ method: "GET" })
  .middleware([requireSupabaseAuth])
  .handler(async ({ context }) => {
    const s = await getStaff(context);
    return { admin: s.perms.length > 0, roles: s.roles, perms: s.perms };
  });

export type AdminUser = {
  id: string;
  email: string;
  name: string;
  createdAt: string;
  lastSignIn: string | null;
  disabled: boolean;
  admin: boolean;
  roles: StaffRole[];
};

export const listUsers = createServerFn({ method: "GET" })
  .middleware([requireSupabaseAuth])
  .handler(async ({ context }): Promise<AdminUser[]> => {
    await requirePerm(context, "users_view");
    const { supabaseAdmin } = await import("@/integrations/supabase/client.server");
    const all: AdminUser[] = [];
    const { data: roles } = await supabaseAdmin.from("user_roles").select("user_id, role");
    const byUser = new Map<string, StaffRole[]>();
    for (const r of roles ?? []) if (r.role !== "user") byUser.set(r.user_id, [...(byUser.get(r.user_id) ?? []), r.role as StaffRole]);
    for (let page = 1; page <= 20; page++) {
      const { data, error } = await supabaseAdmin.auth.admin.listUsers({ page, perPage: 200 });
      if (error) throw new Error(error.message);
      for (const u of data.users) {
        const banned = (u as { banned_until?: string | null }).banned_until;
        const rs = byUser.get(u.id) ?? [];
        all.push({
          id: u.id,
          email: u.email ?? "",
          name: String(u.user_metadata?.["display_name"] ?? u.user_metadata?.["full_name"] ?? ""),
          createdAt: u.created_at,
          lastSignIn: u.last_sign_in_at ?? null,
          disabled: !!banned && new Date(banned) > new Date(),
          admin: rs.includes("admin") || rs.includes("super_admin"),
          roles: rs,
        });
      }
      if (data.users.length < 200) break;
    }
    return all.sort((a, b) => b.createdAt.localeCompare(a.createdAt));
  });

export const updateUser = createServerFn({ method: "POST" })
  .middleware([requireSupabaseAuth])
  .inputValidator((d) =>
    z
      .object({
        id: z.string().uuid(),
        email: z.string().trim().email().max(255).optional(),
        name: z.string().trim().max(100).optional(),
        disabled: z.boolean().optional(),
        roles: z.array(z.enum(["super_admin", "admin", "content_manager", "moderator"])).optional(),
      })
      .parse(d),
  )
  .handler(async ({ data, context }) => opUpdateUser(context, data));
