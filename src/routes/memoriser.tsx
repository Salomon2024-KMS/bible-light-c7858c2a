import { useMemo, useState } from "react";
import { createFileRoute } from "@tanstack/react-router";
import { useQuery, useQueryClient } from "@tanstack/react-query";
import { toast } from "sonner";
import { AppScreen } from "@/components/layout/AppScreen";
import { meta } from "@/components/layout/SignInGate";
import { pList, pUpdate } from "@/lib/local-db";
import { useI18n } from "@/i18n/I18nProvider";
import type { TranslationKey } from "@/i18n/locales";
import { booksQuery, parseReference, refLabel, stripTags, verseQuery } from "@/lib/bible";
import { usePreferredTranslation } from "@/lib/preferred-translation";
import { MEMORY_STAGES, addMemoryVerse, normWords, schedule, similarity, type MemoryVerse } from "@/lib/personal";

export const Route = createFileRoute("/memoriser")({
  staticData: { sitemap: false },
  head: () => meta("Mémorisation", "Mémorisez des versets pas à pas : lecture, mots manquants, phrases à compléter, récitation, répétition espacée."),
  component: MemoryPage,
});

const STAGE_KEYS: TranslationKey[] = ["mem.stage.0", "mem.stage.1", "mem.stage.2", "mem.stage.3", "mem.stage.4"];

function MemoryPage() {
  const { t, locale } = useI18n();
  const qc = useQueryClient();
  const tr = usePreferredTranslation();
  const { data: books } = useQuery(booksQuery);
  const { data } = useQuery({
    queryKey: ["memory"],
    queryFn: async () => {
      return pList<MemoryVerse>("memory_verses", { order: "due_at", asc: true });
    },
  });
  const [active, setActive] = useState<MemoryVerse | null>(null);
  const [ref, setRef] = useState("");

  const add = async (e: React.FormEvent) => {
    e.preventDefault();
    const r = books ? parseReference(ref, books) : null;
    if (!r?.verse) { toast.error(t("mem.badref")); return; }
    const v = await qc.fetchQuery(verseQuery(tr, r.book, r.chapter, r.verse));
    if (!v) { toast.error(t("mem.badref")); return; }
    await addMemoryVerse({ book: r.book, chapter: r.chapter, verse: r.verse, translation_id: tr, text: stripTags(v.text) });
    setRef("");
    qc.invalidateQueries({ queryKey: ["memory"] });
  };

  const now = Date.now();
  const due = (data ?? []).filter((m) => new Date(m.due_at).getTime() <= now);

  if (active)
    return (
      <AppScreen title={refLabel(books, active.book, active.chapter, active.verse, locale)} subtitle={t(STAGE_KEYS[Math.min(active.stage, 4)]!)}>
        <Practice
          m={active}
          onDone={async (q) => {
            await pUpdate("memory_verses", active.id, schedule(active, q));
            qc.invalidateQueries({ queryKey: ["memory"] });
            setActive(null);
          }}
          onBack={() => setActive(null)}
        />
      </AppScreen>
    );

  return (
    <AppScreen title={t("mem.title")} subtitle={t("mem.subtitle")}>
      <>
        <form onSubmit={add} className="card-premium flex gap-2 p-3">
          <input value={ref} onChange={(e) => setRef(e.target.value)} placeholder={t("mem.add_ph")} className="min-w-0 flex-1 bg-transparent text-sm outline-none" />
          <button className="rounded-full bg-primary px-4 py-1.5 text-xs text-primary-foreground">{t("mem.add")}</button>
        </form>
        <p className="text-xs font-semibold uppercase tracking-widest text-muted-foreground">{t("mem.due")} · {due.length}</p>
        {(data ?? []).length === 0 ? <p className="text-sm text-muted-foreground">{t("mem.empty")}</p> : null}
        {(data ?? []).map((m) => {
          const isDue = new Date(m.due_at).getTime() <= now;
          return (
            <button key={m.id} type="button" onClick={() => setActive(m)} className={`card-premium block w-full p-4 text-left ${isDue ? "border-gold" : ""}`}>
              <div className="flex items-center justify-between gap-2">
                <span className="font-semibold">{refLabel(books, m.book, m.chapter, m.verse, locale)}</span>
                <span className="text-xs text-muted-foreground">{isDue ? t("mem.now") : new Date(m.due_at).toLocaleDateString()}</span>
              </div>
              <div className="mt-2 flex gap-1">
                {Array.from({ length: MEMORY_STAGES + 1 }, (_, i) => (
                  <span key={i} className={`h-1.5 flex-1 rounded-full ${i <= m.stage ? "bg-gold" : "bg-secondary"}`} />
                ))}
              </div>
              <p className="mt-1 text-xs text-muted-foreground">{t(STAGE_KEYS[Math.min(m.stage, 4)]!)}</p>
            </button>
          );
        })}
      </>
    </AppScreen>
  );
}

function Practice({ m, onDone, onBack }: { m: MemoryVerse; onDone: (q: 1 | 3 | 5) => void; onBack: () => void }) {
  const { t } = useI18n();
  const words = useMemo(() => m.text.split(/\s+/), [m.text]);
  const stage = Math.min(m.stage, 4);
  const hidden = useMemo(() => new Set(words.map((_, i) => i).filter((i) => i % 3 === 1)), [words]);
  const half = Math.ceil(words.length / 2);
  const [answers, setAnswers] = useState<Record<number, string>>({});
  const [typed, setTyped] = useState("");
  const [checked, setChecked] = useState(false);

  let score = 1;
  if (stage === 1) {
    const ok = [...hidden].filter((i) => normWords(answers[i] ?? "")[0] === normWords(words[i]!)[0]).length;
    score = hidden.size ? ok / hidden.size : 1;
  } else if (stage === 2) score = similarity(words.slice(half).join(" "), typed);
  else if (stage >= 3) score = similarity(m.text, typed);

  return (
    <div className="space-y-4">
      {stage === 0 ? <p className="scripture text-lg leading-relaxed">{m.text}</p> : null}
      {stage === 1 ? (
        <p className="scripture text-lg leading-loose">
          {words.map((w, i) =>
            hidden.has(i) ? (
              <input key={i} value={answers[i] ?? ""} onChange={(e) => setAnswers({ ...answers, [i]: e.target.value })} className={`mx-1 w-24 rounded border-b-2 bg-transparent px-1 text-base outline-none ${checked ? (normWords(answers[i] ?? "")[0] === normWords(w)[0] ? "border-gold" : "border-destructive") : "border-border"}`} aria-label={`${t("mem.word")} ${i + 1}`} />
            ) : (
              <span key={i}>{w} </span>
            ),
          )}
        </p>
      ) : null}
      {stage === 2 ? <p className="scripture text-lg">{words.slice(0, half).join(" ")} …</p> : null}
      {stage >= 2 ? (
        <textarea value={typed} onChange={(e) => setTyped(e.target.value)} placeholder={stage === 2 ? t("mem.complete_ph") : t("mem.recite_ph")} className="min-h-28 w-full rounded-lg border border-border bg-card p-3 text-base" />
      ) : null}
      {stage > 0 && !checked ? (
        <button type="button" onClick={() => setChecked(true)} className="rounded-full bg-primary px-5 py-2 text-sm text-primary-foreground">{t("mem.check")}</button>
      ) : null}
      {checked || stage === 0 ? (
        <div className="space-y-3">
          {stage > 0 ? (
            <>
              <p className="text-sm">{t("mem.score")} : <b className="text-gold">{Math.round(score * 100)}%</b></p>
              <p className="scripture rounded-lg bg-secondary p-3 text-sm">{m.text}</p>
            </>
          ) : null}
          <p className="text-xs text-muted-foreground">{t("mem.rate")}</p>
          <div className="grid grid-cols-3 gap-2">
            <button type="button" onClick={() => onDone(1)} className="rounded-lg border border-border py-2 text-sm">{t("mem.hard")}</button>
            <button type="button" onClick={() => onDone(3)} className="rounded-lg border border-border py-2 text-sm">{t("mem.good")}</button>
            <button type="button" onClick={() => onDone(5)} className="rounded-lg border border-gold py-2 text-sm">{t("mem.easy")}</button>
          </div>
        </div>
      ) : null}
      <button type="button" onClick={onBack} className="text-xs text-muted-foreground underline">{t("common.back")}</button>
    </div>
  );
}
