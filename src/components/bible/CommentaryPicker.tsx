import { useEffect, useRef, useState } from "react";
import { BookOpenText, Check, ChevronDown, Globe } from "lucide-react";
import { useI18n } from "@/i18n/I18nProvider";
import {
  OFFLINE_COMMENTARIES,
  ONLINE_COMMENTARIES,
  getCommentaryMeta,
  onOnlineCommentaryCacheChange,
  type CommentarySourceId,
} from "@/lib/online-commentaries";

export function CommentaryPicker({
  value,
  onChange,
  align = "right",
}: {
  value: CommentarySourceId;
  onChange: (id: CommentarySourceId) => void;
  align?: "left" | "right";
}) {
  const { t } = useI18n();
  const [open, setOpen] = useState(false);
  const [cachedIds, setCachedIds] = useState<string[]>([]);
  const ref = useRef<HTMLDivElement>(null);
  const current = getCommentaryMeta(value);

  useEffect(() => onOnlineCommentaryCacheChange(setCachedIds), []);

  useEffect(() => {
    if (!open) return;
    const onDoc = (e: MouseEvent) => {
      if (!ref.current?.contains(e.target as Node)) setOpen(false);
    };
    document.addEventListener("mousedown", onDoc);
    return () => document.removeEventListener("mousedown", onDoc);
  }, [open]);

  return (
    <div ref={ref} className="relative shrink-0">
      <button
        type="button"
        onClick={() => setOpen((o) => !o)}
        aria-label={t("comm.title")}
        aria-expanded={open}
        className="flex max-w-[9.5rem] items-center gap-1.5 rounded-full border border-gold/40 bg-card px-3 py-1.5 text-xs font-semibold shadow-sm transition-colors hover:border-gold sm:max-w-[13rem]"
      >
        <BookOpenText className="h-3.5 w-3.5 shrink-0 text-gold" />
        <span className="truncate">{current?.name ?? value}</span>
        <ChevronDown className={`h-3.5 w-3.5 shrink-0 text-gold transition-transform ${open ? "rotate-180" : ""}`} />
      </button>

      {open ? (
        <div
          className={`fixed inset-x-3 top-14 z-50 max-h-[calc(100dvh-8rem)] overflow-y-auto overscroll-contain rounded-xl border border-gold/25 bg-card shadow-2xl sm:absolute sm:inset-x-auto sm:top-full sm:mt-2 sm:max-h-[70vh] sm:w-80 ${align === "left" ? "sm:left-0" : "sm:right-0"}`}
        >
          <div className="border-b border-gold/25 bg-muted/60 px-3 py-2 text-[11px] font-bold uppercase tracking-wider text-foreground">
            {t("comm.offline_group")}
          </div>
          {OFFLINE_COMMENTARIES.map((c) => (
            <button
              key={c.id}
              type="button"
              onClick={() => { setOpen(false); onChange(c.id); }}
              className={`flex w-full items-center gap-2 px-3 py-2.5 text-left text-sm transition-colors hover:bg-accent/60 ${c.id === value ? "bg-gold/10 font-semibold" : ""}`}
            >
              <span className="min-w-0 flex-1 truncate">{c.name}</span>
              <span className="shrink-0 text-[10px] text-muted-foreground">{t("comm.books_count").replace("{n}", String(c.booksCount))}</span>
              {c.id === value ? <Check className="h-4 w-4 shrink-0 text-gold" /> : null}
            </button>
          ))}

          <div className="border-y border-gold/25 bg-muted/60 px-3 py-2">
            <p className="flex items-center gap-1.5 text-[11px] font-bold uppercase tracking-wider text-foreground">
              <Globe className="h-3.5 w-3.5 text-gold" />
              {t("comm.online_group")}
            </p>
            <p className="mt-0.5 text-[10px] text-muted-foreground">{t("comm.online_hint")}</p>
          </div>
          {ONLINE_COMMENTARIES.map((c) => {
            const isCached = cachedIds.includes(c.id);
            return (
              <button
                key={c.id}
                type="button"
                onClick={() => { setOpen(false); onChange(c.id); }}
                className={`flex w-full items-center gap-2 px-3 py-2.5 text-left text-sm transition-colors hover:bg-accent/60 ${c.id === value ? "bg-gold/10 font-semibold" : ""}`}
              >
                <span className="min-w-0 flex-1 truncate">{c.name}</span>
                {isCached ? (
                  <span className="shrink-0 rounded border border-emerald-600/30 bg-emerald-600/10 px-1.5 py-0.5 text-[9px] font-semibold text-emerald-700 dark:text-emerald-400">
                    {t("reader.cached_offline")}
                  </span>
                ) : (
                  <span className="shrink-0 text-[10px] text-muted-foreground">{t("comm.books_count").replace("{n}", String(c.booksCount))}</span>
                )}
                {c.id === value ? <Check className="h-4 w-4 shrink-0 text-gold" /> : null}
              </button>
            );
          })}
        </div>
      ) : null}
    </div>
  );
}