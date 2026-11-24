import { useState } from "react";
import { createFileRoute, Link } from "@tanstack/react-router";
import { useQuery, useQueryClient } from "@tanstack/react-query";
import { Trash2 } from "lucide-react";
import { AppScreen } from "@/components/layout/AppScreen";
import { meta } from "@/components/layout/SignInGate";
import { localStudyRows, pDelete, pInsert, pList, signedIn } from "@/lib/local-db";
import { useI18n } from "@/i18n/I18nProvider";
import type { TranslationKey } from "@/i18n/locales";
import { supabase } from "@/integrations/supabase/client";
import { booksQuery, refLabel } from "@/lib/bible";

export const Route = createFileRoute("/journal")({
  staticData: { sitemap: false },
  head: () => meta("Mon journal", "Mes notes, méditations, études, prières, favoris et versets mémorisés."),
  component: JournalPage,
});

const TABS = ["reflection", "notes", "meditation", "study", "prayers", "favorites", "memory"] as const;
type Tab = (typeof TABS)[number];

function JournalPage() {
  const { t } = useI18n();
  const [tab, setTab] = useState<Tab>("reflection");
  return (
    <AppScreen title={t("journal.title")} subtitle={t("journal.subtitle")}>
      <>
        <div className="-mx-5 flex gap-2 overflow-x-auto px-5 pb-1">
          {TABS.map((x) => (
            <button key={x} type="button" onClick={() => setTab(x)} className={`shrink-0 rounded-full border px-3 py-1.5 text-xs ${tab === x ? "border-gold bg-accent" : "border-border"}`}>
              {t(`journal.tab.${x}` as TranslationKey)}
            </button>
          ))}
        </div>
        {tab === "notes" ? <VerseList table="notes" /> : null}
        {tab === "favorites" ? <VerseList table="bookmarks" /> : null}
        {tab === "memory" ? <VerseList table="memory_verses" /> : null}
        {tab === "meditation" || tab === "study" || tab === "reflection" ? <Entries kind={tab} /> : null}
        {tab === "prayers" ? (
          <Link to="/prieres" className="card-premium block p-4 text-sm font-semibold hover:border-gold">{t("journal.open_prayers")} →</Link>
        ) : null}
      </>
    </AppScreen>
  );
}

function VerseList({ table }: { table: "notes" | "bookmarks" | "memory_verses" }) {
  const { t, locale } = useI18n();
  const { data: books } = useQuery(booksQuery);
  const { data } = useQuery({
    queryKey: ["journal", table],
    queryFn: async () => {
      if (table === "memory_verses") return pList<{ id: string; book: number; chapter: number; verse: number; content?: string; text?: string }>("memory_verses", { order: "created_at" });
      if (!(await signedIn())) return localStudyRows(table);
      const { data, error } = await supabase.from(table).select("*").order("created_at", { ascending: false });
      if (error) throw error;
      return data as { id: string; book: number; chapter: number; verse: number; content?: string; text?: string }[];
    },
  });
  if (!data?.length) return <p className="text-sm text-muted-foreground">{t("journal.empty")}</p>;
  return (
    <>
      {data.map((r) => (
        <Link key={r.id} to="/bible" search={{ b: r.book, c: r.chapter, v: r.verse }} className="card-premium block p-4 hover:border-gold">
          <p className="text-sm font-semibold text-gold">{refLabel(books, r.book, r.chapter, r.verse, locale)}</p>
          {r.content || r.text ? <p className="mt-1 line-clamp-3 text-sm">{r.content ?? r.text}</p> : null}
        </Link>
      ))}
    </>
  );
}

function Entries({ kind }: { kind: "meditation" | "study" | "reflection" }) {
  const { t } = useI18n();
  const qc = useQueryClient();
  const [f, setF] = useState({ title: "", ref: "", content: "" });
  const { data } = useQuery({
    queryKey: ["journal", kind],
    queryFn: async () => {
      return pList<{ id: string; title: string | null; ref: string | null; content: string; created_at: string }>("journal_entries", { eq: { kind }, order: "created_at" });
    },
  });
  const save = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!f.content.trim()) return;
    await pInsert("journal_entries", { kind, title: f.title, ref: f.ref || null, content: f.content });
    setF({ title: "", ref: "", content: "" });
    qc.invalidateQueries({ queryKey: ["journal", kind] });
  };
  const input = "w-full rounded-lg border border-border bg-card px-3 py-2 text-sm";
  return (
    <>
      <form onSubmit={save} className="card-premium space-y-2 p-4">
        <input className={input} placeholder={t("journal.f.title")} value={f.title} onChange={(e) => setF({ ...f, title: e.target.value })} maxLength={160} />
        <input className={input} placeholder={t("journal.f.ref")} value={f.ref} onChange={(e) => setF({ ...f, ref: e.target.value })} maxLength={80} />
        <textarea className={`${input} min-h-28`} placeholder={t(kind === "meditation" ? "journal.f.meditation" : kind === "reflection" ? "journal.f.reflection" : "journal.f.study")} value={f.content} onChange={(e) => setF({ ...f, content: e.target.value })} maxLength={10000} />
        <button className="rounded-full bg-primary px-5 py-2 text-sm text-primary-foreground">{t("journal.save")}</button>
      </form>
      {data?.map((x) => (
        <article key={x.id} className="card-premium space-y-1 p-4">
          <div className="flex items-start gap-2">
            <div className="min-w-0 flex-1">
              <h3 className="font-semibold">{x.title || new Date(x.created_at).toLocaleDateString()}</h3>
              <p className="text-xs text-muted-foreground">{x.ref ? `${x.ref} · ` : ""}{new Date(x.created_at).toLocaleDateString()}</p>
            </div>
            <button type="button" aria-label={t("prayer.delete")} onClick={async () => { await pDelete("journal_entries", x.id); qc.invalidateQueries({ queryKey: ["journal", kind] }); }} className="p-1 text-muted-foreground"><Trash2 className="h-4 w-4" /></button>
          </div>
          <p className="whitespace-pre-wrap text-sm">{x.content}</p>
        </article>
      ))}
    </>
  );
}
