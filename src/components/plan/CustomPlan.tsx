import { useMemo, useState } from "react";
import { useNavigate } from "@tanstack/react-router";
import { SlidersHorizontal } from "lucide-react";
import { toast } from "sonner";
import { useI18n } from "@/i18n/I18nProvider";
import type { Book } from "@/lib/bible";
import { savePlan } from "@/lib/reading-plans";
import { buildCustom } from "@/lib/plan-templates";

const field = "w-full min-w-0 rounded-xl border border-border bg-background px-3 py-2 text-sm outline-none focus:border-gold";

/** Build a plan from chosen books / chapter range over a chosen number of days. */
export function CustomPlan({ books }: { books: Book[] }) {
  const { t, locale } = useI18n();
  const navigate = useNavigate();
  const fr = locale === "fr";
  const [sel, setSel] = useState<number[]>([43]);
  const [days, setDays] = useState(30);
  const [from, setFrom] = useState(1);
  const [to, setTo] = useState(21);
  const [title, setTitle] = useState("");
  const [busy, setBusy] = useState(false);
  const single = sel.length === 1 ? books.find((b) => b.num === sel[0]) : undefined;
  const total = useMemo(
    () => (single ? Math.max(0, Math.min(to, single.chapters) - from + 1) : books.filter((b) => sel.includes(b.num)).reduce((a, b) => a + b.chapters, 0)),
    [sel, books, single, from, to],
  );
  const name = (b: Book) => (fr ? b.name_fr : b.name_en);
  const toggle = (n: number) => {
    const next = sel.includes(n) ? sel.filter((x) => x !== n) : [...sel, n].sort((a, b) => a - b);
    setSel(next);
    const one = next.length === 1 ? books.find((b) => b.num === next[0]) : undefined;
    if (one) { setFrom(1); setTo(one.chapters); }
  };
  const create = async () => {
    const plan = buildCustom(books, sel, days, fr, single ? from : undefined, single ? to : undefined);
    if (!plan.length) return;
    setBusy(true);
    try {
      const auto = sel.length === 1 ? name(single!) : `${sel.length} ${fr ? "livres" : "books"}`;
      const id = await savePlan(title.trim() || `${auto} — ${plan.length} j`, null, plan);
      toast.success(t("track.saved"));
      await navigate({ to: "/etude/plans/$id", params: { id } });
    } catch (e) {
      toast.error((e as Error).message);
      setBusy(false);
    }
  };
  return (
    <section className="card-premium space-y-4 p-4">
      <div className="flex items-center gap-3">
        <SlidersHorizontal className="h-5 w-5 shrink-0 text-gold" />
        <p className="font-semibold">{t("tpl.custom")}</p>
      </div>
      <div className="space-y-1">
        <p className="text-xs text-muted-foreground">{t("tpl.custom.books")}</p>
        <div className="flex max-h-48 flex-wrap gap-1.5 overflow-y-auto rounded-xl border border-border p-2">
          {books.map((b) => (
            <button key={b.num} type="button" onClick={() => toggle(b.num)}
              className={`rounded-full px-2.5 py-1 text-xs ${sel.includes(b.num) ? "bg-gold text-primary-foreground" : "bg-secondary text-secondary-foreground"}`}>
              {name(b)}
            </button>
          ))}
        </div>
      </div>
      {single ? (
        <div className="grid grid-cols-2 gap-3">
          <label className="space-y-1 text-xs text-muted-foreground">{t("tpl.custom.from")}
            <input type="number" min={1} max={single.chapters} value={from} onChange={(e) => setFrom(Math.max(1, Math.min(+e.target.value || 1, single.chapters)))} className={field} />
          </label>
          <label className="space-y-1 text-xs text-muted-foreground">{t("tpl.custom.to")}
            <input type="number" min={from} max={single.chapters} value={to} onChange={(e) => setTo(Math.max(from, Math.min(+e.target.value || from, single.chapters)))} className={field} />
          </label>
        </div>
      ) : null}
      <div className="grid grid-cols-2 gap-3">
        <label className="space-y-1 text-xs text-muted-foreground">{t("tpl.custom.days")}
          <input type="number" min={1} max={730} value={days} onChange={(e) => setDays(Math.max(1, Math.min(+e.target.value || 1, 730)))} className={field} />
        </label>
        <label className="space-y-1 text-xs text-muted-foreground">{t("tpl.custom.title")}
          <input value={title} maxLength={120} onChange={(e) => setTitle(e.target.value)} className={field} />
        </label>
      </div>
      <p className="text-xs text-muted-foreground">
        {total} {t("tpl.custom.chapters")} · {total ? Math.max(1, Math.round((total / Math.min(days, total)) * 10) / 10) : 0} {t("tpl.custom.perday")}
      </p>
      <button type="button" disabled={busy || !total} onClick={create} className="rounded-full bg-primary px-5 py-2 text-sm text-primary-foreground disabled:opacity-50">
        {busy ? t("common.loading") : t("tpl.custom.create")}
      </button>
    </section>
  );
}
