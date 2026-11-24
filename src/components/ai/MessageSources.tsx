import { Link } from "@tanstack/react-router";
import { useQuery } from "@tanstack/react-query";
import { isToolUIPart, getToolName, type UIMessage } from "ai";
import { useI18n } from "@/i18n/I18nProvider";
import { booksQuery, refLabel } from "@/lib/bible";

type Ref = { key: string; label: string; to: "bible" | "strong" | null; t?: string; b?: number; c?: number; v?: number; id?: string };

/** Lists every reference and source actually returned by the AI tools for one answer. */
export function MessageSources({ message }: { message: UIMessage }) {
  const { t, locale } = useI18n();
  const { data: books } = useQuery(booksQuery);
  const verses = new Map<string, Ref>();
  const strongs = new Map<string, Ref>();
  const docs = new Set<string>();

  for (const p of message.parts) {
    if (!isToolUIPart(p) || p.state !== "output-available") continue;
    const name = getToolName(p);
    const out = (p.output ?? {}) as Record<string, unknown>;
    const inp = (p.input ?? {}) as Record<string, unknown>;
    if (typeof out["source"] === "string") docs.add(out["source"] as string);
    const addV = (tr: string | undefined, b: number, c: number, v?: number, v2?: number) => {
      const key = `${tr ?? ""}-${b}-${c}-${v ?? ""}-${v2 ?? ""}`;
      const base = refLabel(books, b, c, v, locale);
      verses.set(key, { key, label: `${base}${v2 && v2 !== v ? `-${v2}` : ""}${tr ? ` (${tr.toUpperCase()})` : ""}`, to: "bible", ...(tr ? { t: tr } : {}), b, c, ...(v ? { v } : {}) });
    };
    if (name === "get_passage") {
      const vs = (out["verses"] as { v: number }[] | undefined) ?? [];
      if (vs.length) addV(out["translation"] as string, out["book"] as number, out["chapter"] as number, vs[0]!.v, vs[vs.length - 1]!.v);
    } else if (name === "search_verses") {
      for (const r of ((out["results"] as { ref: number[] }[]) ?? []).slice(0, 8)) addV(inp["translation"] as string, r.ref[0]!, r.ref[1]!, r.ref[2]!);
    } else if (name === "cross_references") {
      for (const r of ((out["refs"] as { to_book: number; to_chapter: number; to_verse: number; to_verse_end: number | null }[]) ?? []).slice(0, 6))
        addV(undefined, r.to_book, r.to_chapter, r.to_verse, r.to_verse_end ?? undefined);
    } else if (name === "original_words") {
      for (const w of (out["words"] as { id: string; lemma: string | null }[]) ?? []) strongs.set(w.id, { key: w.id, label: `${w.id} ${w.lemma ?? ""}`, to: "strong", id: w.id });
    } else if (name === "lookup_strong") {
      const e = out["entry"] as { id: string; lemma: string | null } | null;
      if (e) strongs.set(e.id, { key: e.id, label: `${e.id} ${e.lemma ?? ""}`, to: "strong", id: e.id });
    }
  }

  if (!verses.size && !strongs.size && !docs.size) return null;
  const chip = "inline-flex rounded-full border border-border bg-card px-2.5 py-0.5 text-xs hover:border-gold";
  return (
    <div className="mt-3 space-y-2 rounded-xl border border-border/70 bg-muted/40 p-3">
      <p className="text-[11px] font-semibold uppercase tracking-wider text-gold">{t("ai.sources.refs")}</p>
      {verses.size ? (
        <div className="flex flex-wrap gap-1.5">
          {[...verses.values()].map((r) => (
            <Link key={r.key} to="/bible" search={{ ...(r.t ? { t: r.t } : {}), b: r.b!, c: r.c!, ...(r.v ? { v: r.v } : {}) } as never} className={chip}>
              {r.label}
            </Link>
          ))}
        </div>
      ) : null}
      {strongs.size ? (
        <div className="flex flex-wrap gap-1.5">
          {[...strongs.values()].map((r) => (
            <Link key={r.key} to="/strong/$id" params={{ id: r.id! }} className={chip}>
              {r.label}
            </Link>
          ))}
        </div>
      ) : null}
      {docs.size ? (
        <ul className="list-disc space-y-0.5 pl-4 text-xs text-muted-foreground">
          {[...docs].map((d) => (
            <li key={d}>{d}</li>
          ))}
        </ul>
      ) : null}
    </div>
  );
}
