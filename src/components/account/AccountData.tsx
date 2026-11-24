import { useServerFn } from "@tanstack/react-start";
import { toast } from "sonner";
import { Download, Trash2, ShieldCheck } from "lucide-react";
import { Link } from "@tanstack/react-router";
import { useI18n } from "@/i18n/I18nProvider";
import { useAuth } from "@/hooks/useAuth";
import { supabase } from "@/integrations/supabase/client";
import { deleteMyAccount } from "@/lib/account.functions";

const TABLES = [
  "notes", "bookmarks", "highlights", "reading_progress", "reading_plans", "reading_log",
  "journal_entries", "prayers", "memory_verses", "ai_threads", "ai_messages",
] as const;

export function AccountData() {
  const { t } = useI18n();
  const { user } = useAuth();
  const del = useServerFn(deleteMyAccount);
  if (!user) return null;

  const exportData = async () => {
    const out: Record<string, unknown> = { account: { id: user.id, email: user.email } };
    for (const tb of TABLES) out[tb] = (await supabase.from(tb).select("*")).data ?? [];
    const url = URL.createObjectURL(new Blob([JSON.stringify(out, null, 2)], { type: "application/json" }));
    const a = document.createElement("a");
    a.href = url;
    a.download = "bible-light-mes-donnees.json";
    a.click();
    URL.revokeObjectURL(url);
    toast.success(t("acc.exported"));
  };

  const remove = async () => {
    if (!confirm(t("acc.deleteConfirm"))) return;
    try {
      await del();
      await supabase.auth.signOut();
      toast.success(t("acc.deleted"));
    } catch {
      toast.error("Erreur");
    }
  };

  return (
    <section className="card-premium space-y-2 p-5">
      <p className="text-xs font-semibold uppercase tracking-[0.18em] text-muted-foreground">{t("acc.title")}</p>
      <p className="text-sm text-muted-foreground">{t("acc.premium")}</p>
      <Link to="/confidentialite" className="flex w-full items-center gap-2 rounded-xl bg-secondary px-3 py-2.5 text-sm">
        <ShieldCheck className="h-4 w-4" /> {t("acc.privacy")}
      </Link>
      <button onClick={exportData} className="flex w-full items-center gap-2 rounded-xl bg-secondary px-3 py-2.5 text-sm">
        <Download className="h-4 w-4" /> {t("acc.export")}
      </button>
      <button onClick={remove} className="flex w-full items-center gap-2 rounded-xl bg-destructive px-3 py-2.5 text-sm text-destructive-foreground">
        <Trash2 className="h-4 w-4" /> {t("acc.delete")}
      </button>
    </section>
  );
}
