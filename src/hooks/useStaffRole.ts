import { useQuery } from "@tanstack/react-query";
import { useServerFn } from "@tanstack/react-start";
import { useAuth } from "@/hooks/useAuth";
import { amIAdmin } from "@/lib/admin.functions";

const LABELS: Record<string, string> = {
  super_admin: "Super administrateur",
  admin: "Administrateur",
  content_manager: "Gestionnaire de contenu",
  moderator: "Modérateur",
};

/** Server-verified role of the signed-in account (never trusted from the client). */
export function useStaffRole() {
  const { user, ready } = useAuth();
  const check = useServerFn(amIAdmin);
  const q = useQuery({ queryKey: ["am-admin", user?.id], queryFn: () => check(), enabled: !!user, staleTime: 60_000 });
  const roles = q.data?.roles ?? [];
  const top = ["super_admin", "admin", "content_manager", "moderator"].find((r) => roles.includes(r as never));
  return { user, ready, isStaff: !!q.data?.admin, roles, roleLabel: top ? LABELS[top] : null };
}
