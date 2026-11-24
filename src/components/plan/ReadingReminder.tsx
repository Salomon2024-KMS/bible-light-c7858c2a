import { useEffect, useState } from "react";
import { toast } from "sonner";
import { BellRing } from "lucide-react";
import { useI18n } from "@/i18n/I18nProvider";
import { supabase } from "@/integrations/supabase/client";
import { DEFAULT_TR_BY_LOCALE } from "@/lib/preferred-translation";

const KEY = "bible-light.reading-reminder";
const DONE = "bible-light.reading-reminder.done";
type Settings = { enabled: boolean; time: string };
const read = (): Settings => {
  try {
    return { enabled: false, time: "08:00", ...JSON.parse(localStorage.getItem(KEY) ?? "{}") };
  } catch {
    return { enabled: false, time: "08:00" };
  }
};

/** Short, encouraging verses (book, chapter, verse). */
const VERSES: [number, number, number][] = [[19, 119, 105], [6, 1, 9], [23, 41, 10], [40, 11, 28], [43, 8, 12], [20, 3, 5], [45, 8, 28], [50, 4, 13], [19, 23, 1], [24, 29, 11], [43, 14, 27], [58, 4, 12]];

const today = () => new Date().toISOString().slice(0, 10);

/** Settings card: toggle + time. */
export function ReminderSettings() {
  const { t } = useI18n();
  const [s, setS] = useState<Settings>({ enabled: false, time: "08:00" });
  useEffect(() => setS(read()), []);
  const save = (n: Settings) => {
    setS(n);
    localStorage.setItem(KEY, JSON.stringify(n));
    window.dispatchEvent(new Event("reading-reminder"));
    if (n.enabled && "Notification" in window && Notification.permission === "default") void Notification.requestPermission();
  };
  return (
    <section className="card-premium space-y-3 p-4">
      <div className="flex items-center gap-3">
        <BellRing className="h-5 w-5 shrink-0 text-gold" />
        <p className="min-w-0 flex-1 font-semibold">{t("rem.title")}</p>
        <button type="button" role="switch" aria-checked={s.enabled} aria-label={t("rem.enable")} onClick={() => save({ ...s, enabled: !s.enabled })}
          className={`relative h-6 w-11 shrink-0 rounded-full transition-colors ${s.enabled ? "bg-gold" : "bg-secondary"}`}>
          <span className={`absolute top-0.5 h-5 w-5 rounded-full bg-background shadow transition-all ${s.enabled ? "left-[22px]" : "left-0.5"}`} />
        </button>
      </div>
      <label className="flex flex-wrap items-center justify-between gap-2 text-sm text-muted-foreground">
        {t("rem.time")}
        <input type="time" value={s.time} disabled={!s.enabled} onChange={(e) => save({ ...s, time: e.target.value || "08:00" })}
          className="rounded-xl border border-border bg-background px-3 py-1.5 text-foreground disabled:opacity-50" />
      </label>
      <p className="text-xs text-muted-foreground">{t("rem.hint")}</p>
    </section>
  );
}

/** Global watcher: daily notification at the chosen time, verse banner 15 min later if not read. */
export function ReadingReminder() {
  const { t, locale } = useI18n();
  useEffect(() => {
    const tick = async () => {
      const s = read();
      if (!s.enabled) return;
      const [h, m] = s.time.split(":").map(Number);
      const at = new Date();
      at.setHours(h ?? 8, m ?? 0, 0, 0);
      const now = Date.now();
      const done: Record<string, boolean> = JSON.parse(localStorage.getItem(DONE) ?? "{}");
      const d = today();
      if (now >= at.getTime() && !done[`${d}.n`]) {
        done[`${d}.n`] = true;
        if ("Notification" in window && Notification.permission === "granted") new Notification("Bible Light", { body: t("rem.notify"), icon: "/icon-192.png" });
      }
      if (now >= at.getTime() + 15 * 60000 && !done[`${d}.v`]) {
        done[`${d}.v`] = true;
        localStorage.setItem(DONE, JSON.stringify({ [`${d}.n`]: true, [`${d}.v`]: true }));
        const { data: u } = await supabase.auth.getSession();
        if (u.session) {
          const { count } = await supabase.from("reading_log").select("id", { count: "exact", head: true }).eq("day", d);
          if (count) return;
        }
        const [b, c, v] = VERSES[new Date().getDate() % VERSES.length]!;
        const { data } = await supabase.from("verses").select("text").match({ translation_id: DEFAULT_TR_BY_LOCALE[locale], book: b, chapter: c, verse: v }).maybeSingle();
        const { data: bk } = await supabase.from("books").select("name_fr,name_en").eq("num", b).maybeSingle();
        const ref = `${(locale === "fr" ? bk?.name_fr : bk?.name_en) ?? ""} ${c}:${v}`;
        toast(t("rem.verse"), {
          description: data?.text ? `« ${data.text} » — ${ref}` : ref,
          position: "top-center",
          duration: 15000,
          icon: <BellRing className="h-4 w-4 text-gold" />,
          action: { label: t("rem.read"), onClick: () => { window.location.href = `/bible?b=${b}&c=${c}&v=${v}`; } },
        });
        return;
      }
      localStorage.setItem(DONE, JSON.stringify(Object.fromEntries(Object.entries(done).filter(([k]) => k.startsWith(d)))));
    };
    void tick();
    const i = setInterval(tick, 30000);
    const on = () => void tick();
    window.addEventListener("reading-reminder", on);
    return () => { clearInterval(i); window.removeEventListener("reading-reminder", on); };
  }, [t, locale]);
  return null;
}
