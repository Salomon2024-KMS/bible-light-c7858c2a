import { useEffect } from "react";
import { toast } from "sonner";
import { useAuth } from "@/hooks/useAuth";
import { useI18n } from "@/i18n/I18nProvider";
import { supabase } from "@/integrations/supabase/client";

const SEEN = "bible-light.prayer-reminded";

/** Checks due prayer reminders every minute while the app is open; notifies once per reminder. */
export function PrayerReminders() {
  const { user } = useAuth();
  const { t } = useI18n();
  useEffect(() => {
    if (!user) return;
    const check = async () => {
      const { data } = await supabase.from("prayers").select("id,title,remind_at").eq("status", "ongoing").lte("remind_at", new Date().toISOString());
      const seen: string[] = JSON.parse(localStorage.getItem(SEEN) ?? "[]");
      for (const p of data ?? []) {
        const key = `${p.id}.${p.remind_at}`;
        if (seen.includes(key)) continue;
        seen.push(key);
        toast(`${t("prayer.reminder")} : ${p.title}`);
        if ("Notification" in window && Notification.permission === "granted") new Notification(t("prayer.reminder"), { body: p.title });
      }
      localStorage.setItem(SEEN, JSON.stringify(seen.slice(-200)));
    };
    void check();
    const i = setInterval(check, 60000);
    return () => clearInterval(i);
  }, [user, t]);
  return null;
}
