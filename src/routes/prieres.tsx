import { useState } from "react";
import { createFileRoute, Link } from "@tanstack/react-router";
import biblePrayers from "@/data/bible-prayers.json";
import { useMutation, useQuery, useQueryClient } from "@tanstack/react-query";
import { Bell, Trash2 } from "lucide-react";
import { toast } from "sonner";
import { AppScreen } from "@/components/layout/AppScreen";
import { meta } from "@/components/layout/SignInGate";
import { pDelete, pInsert, pList, pUpdate } from "@/lib/local-db";
import { useI18n } from "@/i18n/I18nProvider";
import type { TranslationKey } from "@/i18n/locales";

export const Route = createFileRoute("/prieres")({
  staticData: { sitemap: false },
  head: () => meta("Prières bibliques et journal de prière", "Prières de la Bible classées par thème et journal personnel de prière."),
  component: PrayersPage,
});

export const PRAYER_CATEGORIES = ["personal", "family", "church", "health", "work", "gratitude", "other"] as const;
export const PRAYER_STATUSES = ["ongoing", "answered", "waiting"] as const;

export const prayersQuery = {
  queryKey: ["prayers"],
  queryFn: async () => {
    return pList<{ id: string; title: string; content: string | null; category: string; prayed_on: string; remind_at: string | null; status: string; created_at: string }>("prayers", { order: "prayed_on" });
  },
};

function PrayersPage() {
  const { t } = useI18n();
  const qc = useQueryClient();
  const { data } = useQuery(prayersQuery);
  const [filter, setFilter] = useState<string>("all");
  const empty = { title: "", content: "", category: "personal", prayed_on: new Date().toISOString().slice(0, 10), remind_at: "", status: "ongoing" };
  const [f, setF] = useState(empty);

  const add = useMutation({
    mutationFn: async () => {
      await pInsert("prayers", { ...f, remind_at: f.remind_at ? new Date(f.remind_at).toISOString() : null });
    },
    onSuccess: () => { setF(empty); qc.invalidateQueries({ queryKey: ["prayers"] }); toast.success(t("prayer.saved")); },
    onError: (e) => toast.error(e.message),
  });
  const update = async (id: string, patch: { status?: string }) => {
    await pUpdate("prayers", id, patch);
    qc.invalidateQueries({ queryKey: ["prayers"] });
  };
  const remove = async (id: string) => {
    await pDelete("prayers", id);
    qc.invalidateQueries({ queryKey: ["prayers"] });
  };

  const list = (data ?? []).filter((p) => filter === "all" || p.status === filter);
  const input = "w-full rounded-lg border border-border bg-card px-3 py-2 text-sm";

  return (
    <AppScreen title={t("prayer.title")} subtitle={t("prayer.subtitle")}>
      <>
        <BiblePrayers />
        <h2 className="font-display text-xl font-semibold">{t("prayer.mine")}</h2>
        <form onSubmit={(e) => { e.preventDefault(); if (f.title.trim()) add.mutate(); }} className="card-premium space-y-3 p-4">
          <input className={input} placeholder={t("prayer.f.title")} value={f.title} onChange={(e) => setF({ ...f, title: e.target.value })} required maxLength={160} />
          <textarea className={`${input} min-h-24`} placeholder={t("prayer.f.content")} value={f.content} onChange={(e) => setF({ ...f, content: e.target.value })} maxLength={4000} />
          <div className="grid grid-cols-2 gap-2">
            <label className="text-xs text-muted-foreground">{t("prayer.f.category")}
              <select className={input} value={f.category} onChange={(e) => setF({ ...f, category: e.target.value })}>
                {PRAYER_CATEGORIES.map((c) => <option key={c} value={c}>{t(`prayer.cat.${c}` as TranslationKey)}</option>)}
              </select>
            </label>
            <label className="text-xs text-muted-foreground">{t("prayer.f.status")}
              <select className={input} value={f.status} onChange={(e) => setF({ ...f, status: e.target.value })}>
                {PRAYER_STATUSES.map((c) => <option key={c} value={c}>{t(`prayer.st.${c}` as TranslationKey)}</option>)}
              </select>
            </label>
            <label className="text-xs text-muted-foreground">{t("prayer.f.date")}
              <input type="date" className={input} value={f.prayed_on} onChange={(e) => setF({ ...f, prayed_on: e.target.value })} />
            </label>
            <label className="text-xs text-muted-foreground">{t("prayer.f.remind")}
              <input type="datetime-local" className={input} value={f.remind_at} onChange={(e) => setF({ ...f, remind_at: e.target.value })} />
            </label>
          </div>
          <div className="flex items-center justify-between">
            <button type="button" onClick={() => "Notification" in window && Notification.requestPermission()} className="inline-flex items-center gap-1 text-xs text-muted-foreground underline">
              <Bell className="h-3.5 w-3.5" /> {t("prayer.notif")}
            </button>
            <button type="submit" disabled={add.isPending} className="rounded-full bg-primary px-5 py-2 text-sm text-primary-foreground">{t("prayer.add")}</button>
          </div>
        </form>

        <div className="flex flex-wrap gap-2">
          {(["all", ...PRAYER_STATUSES] as const).map((s) => (
            <button key={s} type="button" onClick={() => setFilter(s)} className={`rounded-full border px-3 py-1 text-xs ${filter === s ? "border-gold bg-accent" : "border-border"}`}>
              {s === "all" ? t("prayer.all") : t(`prayer.st.${s}` as TranslationKey)}
            </button>
          ))}
        </div>

        {list.length === 0 ? <p className="text-sm text-muted-foreground">{t("prayer.empty")}</p> : null}
        {list.map((p) => (
          <article key={p.id} className="card-premium space-y-2 p-4">
            <div className="flex items-start gap-2">
              <div className="min-w-0 flex-1">
                <h3 className="font-semibold">{p.title}</h3>
                <p className="text-xs text-muted-foreground">
                  {t(`prayer.cat.${p.category}` as TranslationKey)} · {new Date(p.prayed_on).toLocaleDateString()}
                  {p.remind_at ? ` · 🔔 ${new Date(p.remind_at).toLocaleString([], { dateStyle: "short", timeStyle: "short" })}` : ""}
                </p>
              </div>
              <button type="button" onClick={() => remove(p.id)} aria-label={t("prayer.delete")} className="p-1 text-muted-foreground hover:text-destructive"><Trash2 className="h-4 w-4" /></button>
            </div>
            {p.content ? <p className="whitespace-pre-wrap text-sm">{p.content}</p> : null}
            <select value={p.status} onChange={(e) => update(p.id, { status: e.target.value })} className="rounded-full border border-border bg-card px-3 py-1 text-xs">
              {PRAYER_STATUSES.map((c) => <option key={c} value={c}>{t(`prayer.st.${c}` as TranslationKey)}</option>)}
            </select>
          </article>
        ))}
      </>
    </AppScreen>
  );
}

type BP = { theme: string; title: string; ref: string; b: number; c: number; v: number; text: string };
const BIBLE_PRAYERS = biblePrayers as BP[];
const THEMES = [...new Set(BIBLE_PRAYERS.map((p) => p.theme))];

function BiblePrayers() {
  const { t } = useI18n();
  const [theme, setTheme] = useState(THEMES[0]!);
  const [open, setOpen] = useState<string | null>(null);
  return (
    <section className="space-y-3">
      <h2 className="font-display text-xl font-semibold">{t("prayer.bible.title")}</h2>
      <div className="-mx-5 flex gap-2 overflow-x-auto px-5 pb-1">
        {THEMES.map((th) => (
          <button key={th} type="button" onClick={() => setTheme(th)} className={`shrink-0 rounded-full border px-3 py-1.5 text-xs ${theme === th ? "border-gold bg-accent" : "border-border"}`}>
            {t(`prayer.th.${th}` as TranslationKey)}
          </button>
        ))}
      </div>
      {BIBLE_PRAYERS.filter((p) => p.theme === theme).map((p) => (
        <article key={p.ref} className="card-premium p-4">
          <button type="button" onClick={() => setOpen(open === p.ref ? null : p.ref)} className="w-full text-left">
            <h3 className="font-semibold">{p.title}</h3>
            <p className="text-xs text-gold">{p.ref}</p>
            <p className={`mt-2 font-serif text-sm leading-relaxed ${open === p.ref ? "" : "line-clamp-3"}`}>{p.text}</p>
          </button>
          <Link to="/bible" search={{ b: p.b, c: p.c, v: p.v }} className="mt-2 inline-block text-xs underline">{t("prayer.bible.read")} →</Link>
        </article>
      ))}
    </section>
  );
}
