import { useState } from "react";
import { useQuery } from "@tanstack/react-query";
import { Check, BookOpen } from "lucide-react";
import { Sheet, SheetContent, SheetDescription, SheetHeader, SheetTitle } from "@/components/ui/sheet";
import { useI18n } from "@/i18n/I18nProvider";
import { locales, type LocaleCode } from "@/i18n/locales";
import { translationsQuery } from "@/lib/bible";
import { useTranslationPrefs } from "@/lib/preferred-translation";

export function TranslationPrefs() {
  const { t } = useI18n();
  const { get, set } = useTranslationPrefs();
  const { data: trs } = useQuery(translationsQuery);
  const [open, setOpen] = useState<LocaleCode | null>(null);
  const name = (id: string) => trs?.find((x) => x.id === id)?.name ?? id;

  return (
    <section className="card-premium p-5">
      <p className="text-xs font-semibold uppercase tracking-[0.18em] text-muted-foreground">{t("profile.translations")}</p>
      <p className="mt-1 text-xs text-muted-foreground">{t("profile.translations.hint")}</p>
      <ul className="mt-3 divide-y divide-border">
        {locales.map((l) => (
          <li key={l.code}>
            <button onClick={() => setOpen(l.code)} className="flex w-full items-center justify-between gap-3 py-2.5 text-left">
              <span className="text-sm font-medium">{l.label}</span>
              <span className="inline-flex items-center gap-1.5 rounded-full border border-border bg-card px-3 py-1 text-xs hover:border-gold">
                <BookOpen className="h-3.5 w-3.5 text-gold" />
                {name(get(l.code))}
              </span>
            </button>
          </li>
        ))}
      </ul>
      <Sheet open={open !== null} onOpenChange={(o) => !o && setOpen(null)}>
        <SheetContent side="bottom" className="max-h-[85vh] overflow-y-auto">
          <SheetHeader>
            <SheetTitle className="font-display">
              {t("profile.translations")} — {locales.find((l) => l.code === open)?.label}
            </SheetTitle>
            <SheetDescription>{t("profile.translations.pick")}</SheetDescription>
          </SheetHeader>
          <div className="space-y-4 px-4 pb-6">
            {[
              { title: t("reader.versions_offline"), list: (trs ?? []).filter((x) => !x.online) },
              { title: t("reader.versions_online"), list: (trs ?? []).filter((x) => x.online) },
            ].map(({ title, list }) =>
              list.length ? (
                <div key={title}>
                  <p className="mb-1 px-2 text-xs font-semibold uppercase tracking-wider text-gold">{title}</p>
                  {list.map((tr) => {
                    const active = open ? get(open) === tr.id : false;
                    return (
                      <button
                        key={tr.id}
                        onClick={() => {
                          if (open) set(open, tr.id);
                          setOpen(null);
                        }}
                        className="flex w-full items-start gap-3 rounded-lg px-2 py-2 text-left hover:bg-muted"
                      >
                        <span className={`mt-0.5 grid h-4 w-4 shrink-0 place-items-center rounded-sm border ${active ? "border-primary bg-primary text-primary-foreground" : "border-border"}`}>
                          {active ? <Check className="h-3 w-3" /> : null}
                        </span>
                        <span className="min-w-0">
                          <span className="block text-sm font-medium">{tr.name}</span>
                          <span className="block text-xs text-muted-foreground">{tr.language.toUpperCase()} · {tr.license}</span>
                        </span>
                      </button>
                    );
                  })}
                </div>
              ) : null,
            )}
          </div>
        </SheetContent>
      </Sheet>
    </section>
  );
}
