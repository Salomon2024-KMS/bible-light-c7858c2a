import { useState } from "react";
import { useNavigate } from "@tanstack/react-router";
import { ListChecks } from "lucide-react";
import { toast } from "sonner";
import { useI18n } from "@/i18n/I18nProvider";
import { parsePlanTable, savePlan } from "@/lib/reading-plans";

/** Shown under an AI answer that contains a day-by-day table: turns it into a tracked plan. */
export function SavePlanButton({ text, threadId, title }: { text: string; threadId: string; title: string }) {
  const { t } = useI18n();
  const navigate = useNavigate();
  const [busy, setBusy] = useState(false);
  const days = parsePlanTable(text);
  if (!days.length) return null;
  return (
    <button
      type="button"
      disabled={busy}
      onClick={async () => {
        setBusy(true);
        try {
          const id = await savePlan(title || t("plan.title"), threadId, days);
          toast.success(t("track.saved"));
          await navigate({ to: "/etude/plans/$id", params: { id } });
        } catch (e) {
          toast.error((e as Error).message);
          setBusy(false);
        }
      }}
      className="mt-2 inline-flex items-center gap-2 rounded-full bg-primary px-4 py-2 text-xs text-primary-foreground disabled:opacity-50"
    >
      <ListChecks className="h-4 w-4" /> {t("track.save")} ({days.length})
    </button>
  );
}
