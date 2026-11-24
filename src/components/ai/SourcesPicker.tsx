import { Library } from "lucide-react";
import { useQuery } from "@tanstack/react-query";
import { Sheet, SheetContent, SheetHeader, SheetTitle, SheetTrigger, SheetDescription } from "@/components/ui/sheet";
import { Checkbox } from "@/components/ui/checkbox";
import { Switch } from "@/components/ui/switch";
import { useI18n } from "@/i18n/I18nProvider";
import type { TranslationKey } from "@/i18n/locales";
import { translationsQuery } from "@/lib/bible";
import { AI_COMMENTARIES, AI_TRANSLATIONS, DEFAULT_AI_SOURCES, type AiSources } from "@/lib/ai-sources";

export function SourcesPicker({ sources, onChange }: { sources: AiSources; onChange: (s: AiSources) => void }) {
  const { t } = useI18n();
  const { data: trs } = useQuery(translationsQuery);
  const toggle = (list: string[], id: string) => (list.includes(id) ? list.filter((x) => x !== id) : [...list, id]);
  const count = sources.translations.length + sources.commentaries.length + [sources.strong, sources.crossRefs, sources.encyclopedia].filter(Boolean).length;

  const Row = ({ label, sub, checked, onToggle }: { label: string; sub?: string | undefined; checked: boolean; onToggle: () => void }) => (
    <label className="flex cursor-pointer items-start gap-3 rounded-lg px-2 py-2 hover:bg-muted">
      <Checkbox checked={checked} onCheckedChange={onToggle} className="mt-0.5" />
      <span className="min-w-0">
        <span className="block text-sm font-medium">{label}</span>
        {sub ? <span className="block text-xs text-muted-foreground">{sub}</span> : null}
      </span>
    </label>
  );
  const SwitchRow = ({ k, sub, value, set }: { k: TranslationKey; sub: string; value: boolean; set: (v: boolean) => void }) => (
    <div className="flex items-center justify-between gap-3 px-2 py-2">
      <span>
        <span className="block text-sm font-medium">{t(k)}</span>
        <span className="block text-xs text-muted-foreground">{sub}</span>
      </span>
      <Switch checked={value} onCheckedChange={set} />
    </div>
  );

  return (
    <Sheet>
      <SheetTrigger asChild>
        <button className="inline-flex items-center gap-1.5 rounded-full border border-border bg-card px-3 py-1 text-xs hover:border-gold" aria-label={t("ai.sources.title")}>
          <Library className="h-3.5 w-3.5 text-gold" />
          {t("ai.sources.button")} · {count}
        </button>
      </SheetTrigger>
      <SheetContent side="bottom" className="max-h-[85vh] overflow-y-auto">
        <SheetHeader>
          <SheetTitle className="font-display">{t("ai.sources.title")}</SheetTitle>
          <SheetDescription>{t("ai.sources.desc")}</SheetDescription>
        </SheetHeader>
        <div className="space-y-4 px-4 pb-6">
          <section>
            <h3 className="mb-1 text-xs font-semibold uppercase tracking-wider text-gold">{t("ai.sources.translations")}</h3>
            {AI_TRANSLATIONS.map((id) => {
              const tr = trs?.find((x) => x.id === id);
              return (
                <Row
                  key={id}
                  label={tr?.name ?? id}
                  sub={tr?.license}
                  checked={sources.translations.includes(id)}
                  onToggle={() => {
                    const next = toggle(sources.translations, id);
                    if (next.length) onChange({ ...sources, translations: next });
                  }}
                />
              );
            })}
            <p className="px-2 text-[11px] text-muted-foreground">{t("ai.sources.min_one")}</p>
          </section>
          <section>
            <h3 className="mb-1 text-xs font-semibold uppercase tracking-wider text-gold">{t("ai.sources.tools")}</h3>
            <SwitchRow k="ai.tool.lookup_strong" sub="Strong (1890) — domaine public" value={sources.strong} set={(v) => onChange({ ...sources, strong: v })} />
            <SwitchRow k="ai.tool.cross_references" sub="OpenBible.info — CC BY" value={sources.crossRefs} set={(v) => onChange({ ...sources, crossRefs: v })} />
            <SwitchRow k="ai.tool.find_person" sub="Theographic — CC BY-SA 4.0" value={sources.encyclopedia} set={(v) => onChange({ ...sources, encyclopedia: v })} />
          </section>
          <section>
            <h3 className="mb-1 text-xs font-semibold uppercase tracking-wider text-gold">{t("ai.sources.commentaries")}</h3>
            {AI_COMMENTARIES.map((id) => (
              <Row key={id} label={t(`ai.sources.c.${id}` as TranslationKey)} sub={t("ai.sources.pd")} checked={sources.commentaries.includes(id)} onToggle={() => onChange({ ...sources, commentaries: toggle(sources.commentaries, id) })} />
            ))}
          </section>
          <button onClick={() => onChange(DEFAULT_AI_SOURCES)} className="text-xs text-muted-foreground underline">
            {t("ai.sources.reset")}
          </button>
        </div>
      </SheetContent>
    </Sheet>
  );
}
