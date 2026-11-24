import { HymnEditor } from "./HymnEditor";
import { Fragment, useMemo, useState } from "react";
import { useMutation, useQuery, useQueryClient } from "@tanstack/react-query";
import { useServerFn } from "@tanstack/react-start";
import { toast } from "sonner";
import { Bot, FileUp, History } from "lucide-react";
import { useI18n } from "@/i18n/I18nProvider";
import { Button } from "@/components/ui/button";
import { booksQuery } from "@/lib/bible";
import {
  adminTranslations, setTranslationPublished, createTranslation, getVerseAdmin, updateVerseAdmin,
  listDocumentsAdmin, saveDocument, setDocumentStatus, deleteDocument, listQuestionsAdmin, replyQuestion,
  listAudit, aiPlanCommand, aiExecute, type AdminAction,
} from "@/lib/admin-content.functions";

const field = "w-full rounded-xl border border-border bg-background px-3 py-2 text-sm outline-none focus:border-gold";
const btn = "rounded-full bg-primary px-4 py-1.5 text-xs font-semibold text-primary-foreground disabled:opacity-50";
const btn2 = "rounded-full bg-secondary px-3 py-1.5 text-xs text-secondary-foreground disabled:opacity-50";
const err = (e: unknown) => toast.error((e as Error).message);

function Panel({ title, children }: { title: string; children: React.ReactNode }) {
  return (
    <section className="card-premium space-y-3 p-4">
      <h2 className="text-xs font-semibold uppercase tracking-[0.16em] text-muted-foreground">{title}</h2>
      {children}
    </section>
  );
}

/* ================= Bibles ================= */
export function BiblesPanel() {
  const { t } = useI18n();
  const qc = useQueryClient();
  const list = useServerFn(adminTranslations);
  const pub = useServerFn(setTranslationPublished);
  const create = useServerFn(createTranslation);
  const trs = useQuery({ queryKey: ["adm-trs"], queryFn: () => list() });
  const refresh = () => { void qc.invalidateQueries({ queryKey: ["adm-trs"] }); void qc.invalidateQueries({ queryKey: ["translations-v2"] }); void qc.invalidateQueries({ queryKey: ["translations"] }); };
  const toggle = useMutation({ mutationFn: (d: { id: string; published: boolean }) => pub({ data: d }), onSuccess: refresh, onError: err });
  const [f, setF] = useState({ id: "", name: "", language: "", license: "", source_url: "" });
  const add = useMutation({ mutationFn: () => create({ data: f }), onSuccess: () => { toast.success(t("ac.saved")); setF({ id: "", name: "", language: "", license: "", source_url: "" }); refresh(); }, onError: err });

  return (
    <div className="space-y-4">
      <Panel title={t("ac.tab.bibles")}>
        <ul className="divide-y divide-border">
          {(trs.data ?? []).map((tr) => (
            <li key={tr.id} className="flex items-center justify-between gap-2 py-2 text-sm">
              <div className="min-w-0">
                <p className="truncate font-medium">{tr.name}</p>
                <p className="truncate text-[11px] text-muted-foreground">{tr.id} · {tr.language} · {tr.published ? t("ac.bib.published") : t("ac.bib.hidden")}</p>
              </div>
              <button disabled={toggle.isPending} onClick={() => toggle.mutate({ id: tr.id, published: !tr.published })} className={tr.published ? btn2 : btn}>
                {tr.published ? t("ac.bib.hide") : t("ac.bib.publish")}
              </button>
            </li>
          ))}
        </ul>
      </Panel>
      <Panel title={t("ac.bib.new")}>
        <form className="space-y-2" onSubmit={(e) => { e.preventDefault(); add.mutate(); }}>
          <input className={field} required placeholder={t("ac.bib.id")} value={f.id} onChange={(e) => setF({ ...f, id: e.target.value })} />
          <input className={field} required placeholder={t("ac.bib.name")} value={f.name} onChange={(e) => setF({ ...f, name: e.target.value })} />
          <input className={field} required placeholder={t("ac.bib.lang")} value={f.language} onChange={(e) => setF({ ...f, language: e.target.value })} />
          <textarea className={field} required rows={2} placeholder={t("ac.bib.license")} value={f.license} onChange={(e) => setF({ ...f, license: e.target.value })} />
          <input className={field} placeholder={t("ac.bib.source")} value={f.source_url} onChange={(e) => setF({ ...f, source_url: e.target.value })} />
          <Button type="submit" size="sm" className={btn} disabled={add.isPending}>{t("ac.bib.create")}</Button>
        </form>
      </Panel>
      <VerseEditor trs={(trs.data ?? []).map((x) => ({ id: x.id, name: x.name }))} />
    </div>
  );
}

function VerseEditor({ trs }: { trs: { id: string; name: string }[] }) {
  const { t, locale } = useI18n();
  const books = useQuery(booksQuery);
  const get = useServerFn(getVerseAdmin);
  const save = useServerFn(updateVerseAdmin);
  const [ref, setRef] = useState({ translation: "ls1910", book: 43, chapter: 3, verse: 16 });
  const [text, setText] = useState("");
  const [reason, setReason] = useState("");
  const cur = useQuery({ queryKey: ["adm-verse", ref], queryFn: () => get({ data: ref }), enabled: false });
  const load = async () => { const r = await cur.refetch(); setText(r.data?.text ?? ""); };
  const m = useMutation({ mutationFn: (txt: string) => save({ data: { ...ref, text: txt, reason } }), onSuccess: () => { toast.success(t("ac.saved")); setReason(""); void load(); }, onError: err });
  const num = (k: "chapter" | "verse") => (e: React.ChangeEvent<HTMLInputElement>) => setRef({ ...ref, [k]: Math.max(1, Number(e.target.value) || 1) });

  return (
    <Panel title={t("ac.verse.title")}>
      <div className="grid grid-cols-2 gap-2">
        <label className="text-xs text-muted-foreground">{t("ac.verse.version")}
          <select className={field} value={ref.translation} onChange={(e) => setRef({ ...ref, translation: e.target.value })}>{trs.map((x) => <option key={x.id} value={x.id}>{x.name}</option>)}</select>
        </label>
        <label className="text-xs text-muted-foreground">{t("ac.verse.book")}
          <select className={field} value={ref.book} onChange={(e) => setRef({ ...ref, book: Number(e.target.value) })}>{(books.data ?? []).map((b) => <option key={b.num} value={b.num}>{locale === "fr" ? b.name_fr : b.name_en}</option>)}</select>
        </label>
        <label className="text-xs text-muted-foreground">{t("ac.verse.chapter")}<input type="number" min={1} className={field} value={ref.chapter} onChange={num("chapter")} /></label>
        <label className="text-xs text-muted-foreground">{t("ac.verse.verse")}<input type="number" min={1} className={field} value={ref.verse} onChange={num("verse")} /></label>
      </div>
      <button className={btn2} onClick={() => void load()} disabled={cur.isFetching}>{t("ac.verse.load")}</button>
      {cur.data ? (
        <div className="space-y-2">
          {cur.data.text === null ? <p className="text-xs text-gold">{t("ac.verse.none")}</p> : null}
          <textarea className={field} rows={4} value={text} onChange={(e) => setText(e.target.value)} />
          <input className={field} placeholder={t("ac.verse.reason")} value={reason} onChange={(e) => setReason(e.target.value)} />
          <button className={btn} disabled={m.isPending || !text.trim() || text === cur.data.text} onClick={() => m.mutate(text)}>{t("ac.verse.save")}</button>
          {cur.data.revisions.length ? (
            <div className="space-y-2 pt-2">
              <p className="flex items-center gap-1 text-xs font-semibold"><History className="h-3.5 w-3.5" /> {t("ac.verse.history")}</p>
              {cur.data.revisions.map((r) => {
                const oldText = r.old_text;
                return (
                  <div key={r.id} className="rounded-xl bg-secondary p-2 text-xs">
                    <p className="text-muted-foreground">{new Date(r.created_at).toLocaleString(locale)} {r.reason ? `· ${r.reason}` : ""}</p>
                    <p className="line-through opacity-70">{oldText ?? "—"}</p>
                    <p>{r.new_text}</p>
                    {oldText ? <Button type="button" variant="link" size="sm" className="mt-1 h-auto p-0" onClick={() => m.mutate(oldText)}>{t("ac.verse.restore")}</Button> : null}
                  </div>
                );
              })}
            </div>
          ) : null}
        </div>
      ) : null}
    </Panel>
  );
}

/* ================= Documents ================= */
type V = { b: number; c: number; v: number; t: string };
export function parseBibleText(raw: string, book: number): V[] {
  const out: V[] = [];
  let chapter = 1;
  for (const line0 of raw.split(/\r?\n/)) {
    const line = line0.trim();
    if (!line) continue;
    let m = line.match(/^(\d{1,3})[:.](\d{1,3})\s+(.+)$/);
    if (m) { chapter = Number(m[1]); out.push({ b: book, c: chapter, v: Number(m[2]), t: m[3]! }); continue; }
    m = line.match(/^(?:chapitre|chapter|chap\.?)?\s*(\d{1,3})$/i);
    if (m) { chapter = Number(m[1]); continue; }
    m = line.match(/^(\d{1,3})\s+(.+)$/);
    if (m) { out.push({ b: book, c: chapter, v: Number(m[1]), t: m[2]! }); continue; }
    const last = out.at(-1);
    if (last) last.t += " " + line;
  }
  return out;
}

/* Recueils (cantiques / livres d'études) : une ligne « # 12 Titre », « Chant 12 – Titre » ou « Chapitre 3 : Titre » ouvre une nouvelle entrée. */
type HymnEntry = { number: number; title: string; content: string };
export function parseCollection(raw: string, category: "study" | "hymn"): HymnEntry[] {
  const out: HymnEntry[] = [];
  let body: string[] = [];
  const flush = () => { const last = out.at(-1); if (last) last.content = body.join("\n").replace(/\n{3,}/g, "\n\n").trim(); body = []; };
  for (const line of raw.split(/\r?\n/)) {
    const m = line.trim().match(/^(?:#|chant|cantique|chapitre|le[çc]on)\s*(\d+[a-z]?)\s*[.:·\-–—)]?\s*(.*)$/i);
    if (m) {
      flush();
      const title = m[2]!.trim();
      out.push({ number: out.length + 1, title: category === "hymn" ? `${m[1]} · ${title || `Chant ${m[1]}`}` : title || `Chapitre ${m[1]}`, content: "" });
    } else body.push(line.trimEnd());
  }
  flush();
  return out;
}

export async function readFile(file: File): Promise<string> {
  if (!file.name.toLowerCase().endsWith(".pdf")) return file.text();
  const pdfjs = await import("pdfjs-dist");
  const worker = (await import("pdfjs-dist/build/pdf.worker.min.mjs?url")).default;
  pdfjs.GlobalWorkerOptions.workerSrc = worker;
  const pdf = await pdfjs.getDocument({ data: await file.arrayBuffer() }).promise;
  const pages: string[] = [];
  for (let i = 1; i <= pdf.numPages; i++) {
    const c = await (await pdf.getPage(i)).getTextContent();
    let s = "";
    for (const it of c.items) if ("str" in it) s += it.str + (it.hasEOL ? "\n" : " ");
    pages.push(s);
  }
  return pages.join("\n");
}

export function DocsPanel() {
  const { t, locale } = useI18n();
  const qc = useQueryClient();
  const books = useQuery(booksQuery);
  const trsFn = useServerFn(adminTranslations);
  const trs = useQuery({ queryKey: ["adm-trs"], queryFn: () => trsFn() });
  const listFn = useServerFn(listDocumentsAdmin);
  const docs = useQuery({ queryKey: ["adm-docs"], queryFn: () => listFn() });
  const saveFn = useServerFn(saveDocument);
  const statusFn = useServerFn(setDocumentStatus);
  const delFn = useServerFn(deleteDocument);
  const [kind, setKind] = useState<"document" | "bible_import" | "hymnal">("document");
  const [f, setF] = useState({ id: undefined as string | undefined, title: "", content: "", source: "", license: "" });
  const [target, setTarget] = useState("");
  const [book, setBook] = useState(1);
  const [reading, setReading] = useState(false);
  const [coll, setColl] = useState({ category: "hymn" as "study" | "hymn", author: "", description: "" });
  const [mode, setMode] = useState<"editor" | "text">("editor");
  const entries = useMemo(() => (kind === "hymnal" ? parseCollection(f.content, coll.category) : []), [kind, f.content, coll.category]);
  const parsed = useMemo(() => (kind === "bible_import" ? parseBibleText(f.content, book) : []), [kind, f.content, book]);
  const refresh = () => { void qc.invalidateQueries({ queryKey: ["adm-docs"] }); void qc.invalidateQueries({ queryKey: ["manual-books"] }); void qc.invalidateQueries({ queryKey: ["manual-book"] }); };

  const save = useMutation({
    mutationFn: () => saveFn({ data: { id: f.id, title: f.title, kind, source: f.source, license: f.license, content: kind === "bible_import" ? JSON.stringify({ translation: target, verses: parsed }) : kind === "hymnal" ? JSON.stringify({ ...coll, raw: f.content, chapters: entries }) : f.content } }),
    onSuccess: () => { toast.success(t("ac.saved")); setF({ id: undefined, title: "", content: "", source: "", license: "" }); refresh(); },
    onError: err,
  });
  const status = useMutation({ mutationFn: (d: { id: string; status: "draft" | "review" | "published" }) => statusFn({ data: d }), onSuccess: (r) => { toast.success(r.inserted ? `${t("ac.saved")} · ${r.inserted}` : t("ac.saved")); refresh(); }, onError: err });
  const del = useMutation({ mutationFn: (id: string) => delFn({ data: { id } }), onSuccess: refresh, onError: err });

  const onFile = async (file?: File) => {
    if (!file) return;
    setReading(true);
    try { setF((p) => ({ ...p, title: p.title || file.name.replace(/\.[^.]+$/, ""), content: "" })); const txt = await readFile(file); setF((p) => ({ ...p, content: txt })); }
    catch (e) { err(e); } finally { setReading(false); }
  };
  const lbl: Record<string, string> = { draft: t("ac.doc.draft"), review: t("ac.doc.review"), published: t("ac.doc.published") };

  return (
    <div className="space-y-4">
      <Panel title={t("ac.doc.import")}>
        <div className="grid grid-cols-3 gap-1 rounded-full bg-secondary p-1 text-xs">
          {(["document", "bible_import", "hymnal"] as const).map((k) => (
            <button key={k} type="button" disabled={!!f.id} onClick={() => setKind(k)} className={`truncate rounded-full px-1 py-1.5 font-semibold ${kind === k ? "bg-primary text-primary-foreground" : ""}`}>{k === "document" ? t("ac.doc.kind_doc") : k === "bible_import" ? t("ac.doc.kind_bible") : "Recueil"}</button>
          ))}
        </div>
        {kind === "hymnal" && mode === "editor" ? null : <label className="flex cursor-pointer items-center gap-2 rounded-xl border border-dashed border-border p-3 text-sm">
          <FileUp className="h-4 w-4 text-gold" /> {reading ? t("ac.doc.reading") : t("ac.doc.file")}
          <input type="file" accept=".pdf,.txt,.md" className="sr-only" onChange={(e) => void onFile(e.target.files?.[0])} />
        </label>}
        <input className={field} placeholder={t("ac.doc.title")} value={f.title} onChange={(e) => setF({ ...f, title: e.target.value })} />
        {kind === "bible_import" ? (
          <div className="grid grid-cols-2 gap-2">
            <label className="text-xs text-muted-foreground">{t("ac.doc.target")}
              <select className={field} value={target} onChange={(e) => setTarget(e.target.value)}><option value="">—</option>{(trs.data ?? []).map((x) => <option key={x.id} value={x.id}>{x.name}</option>)}</select>
            </label>
            <label className="text-xs text-muted-foreground">{t("ac.verse.book")}
              <select className={field} value={book} onChange={(e) => setBook(Number(e.target.value))}>{(books.data ?? []).map((b) => <option key={b.num} value={b.num}>{locale === "fr" ? b.name_fr : b.name_en}</option>)}</select>
            </label>
            <p className="col-span-2 text-[11px] text-muted-foreground">{t("ac.doc.help")}</p>
          </div>
        ) : null}
        {kind === "hymnal" ? (
          <div className="space-y-2">
            <div className="grid grid-cols-2 gap-2">
              <label className="text-xs text-muted-foreground">Onglet du Manuel
                <select className={field} value={coll.category} onChange={(e) => setColl({ ...coll, category: e.target.value as "study" | "hymn" })}>
                  <option value="hymn">Cantiques</option><option value="study">Livres d'études</option>
                </select>
              </label>
              <label className="text-xs text-muted-foreground">Auteur<input className={field} value={coll.author} onChange={(e) => setColl({ ...coll, author: e.target.value })} /></label>
            </div>
            <input className={field} placeholder="Description (ex. Recueil de 200 cantiques)" value={coll.description} onChange={(e) => setColl({ ...coll, description: e.target.value })} />
            <div className="grid grid-cols-2 gap-1 rounded-full bg-secondary p-1 text-xs">
              {(["editor", "text"] as const).map((m) => (
                <button key={m} type="button" onClick={() => setMode(m)} className={`rounded-full py-1.5 font-semibold ${mode === m ? "bg-primary text-primary-foreground" : ""}`}>{m === "editor" ? (coll.category === "hymn" ? "Chant par chant" : "Chapitre par chapitre") : "Texte collé"}</button>
              ))}
            </div>
            {mode === "text" ? <p className="text-[11px] text-muted-foreground">Commencez chaque chant par une ligne « # 12 Titre » (ou « Chant 12 – Titre », « Chapitre 3 : Titre »), puis les couplets en dessous.</p> : null}
          </div>
        ) : null}
        {kind === "hymnal" && mode === "editor"
          ? <HymnEditor raw={f.content} onChange={(content) => setF((p) => ({ ...p, content }))} isHymn={coll.category === "hymn"} />
          : <textarea className={field} rows={8} placeholder={t("ac.doc.content")} value={f.content} onChange={(e) => setF({ ...f, content: e.target.value })} />}
        {kind === "bible_import" ? (
          <p className="text-xs"><b>{parsed.length}</b> {t("ac.doc.parsed")}{parsed[0] ? ` · ${parsed[0].c}:${parsed[0].v} ${parsed[0].t.slice(0, 60)}…` : ""}</p>
        ) : null}
        {kind === "hymnal" ? (
          <p className="text-xs"><b>{entries.length}</b> {coll.category === "hymn" ? "chants détectés" : "chapitres détectés"}{entries[0] ? ` · ${entries[0].title.slice(0, 60)}` : ""}</p>
        ) : null}
        <div className="grid grid-cols-2 gap-2">
          <input className={field} placeholder={t("ac.doc.source")} value={f.source} onChange={(e) => setF({ ...f, source: e.target.value })} />
          <input className={field} placeholder={t("ac.doc.license")} value={f.license} onChange={(e) => setF({ ...f, license: e.target.value })} />
        </div>
        <div className="flex gap-2">
          <Button type="button" size="sm" className={btn} disabled={save.isPending || !f.title.trim() || (kind === "bible_import" ? !target || !parsed.length : kind === "hymnal" ? !entries.length : !f.content.trim())} onClick={() => save.mutate()}>{t("ac.doc.save")}</Button>
          {f.id ? <button className={btn2} onClick={() => setF({ id: undefined, title: "", content: "", source: "", license: "" })}>{t("admin.cancel")}</button> : null}
        </div>
      </Panel>
      <Panel title={t("ac.tab.docs")}>
        {!docs.data?.length ? <p className="text-sm text-muted-foreground">{t("adm.empty")}</p> : null}
        {(docs.data ?? []).map((d) => (
          <div key={d.id} className="space-y-2 border-b border-border pb-3 last:border-0">
            <div className="flex items-start justify-between gap-2">
              <div className="min-w-0">
                <p className="truncate text-sm font-semibold">{d.title}</p>
                <p className="text-[11px] text-muted-foreground">{d.kind === "bible_import" ? t("ac.doc.kind_bible") : d.kind === "hymnal" ? "Recueil" : t("ac.doc.kind_doc")} · {d.size.toLocaleString(locale)} {t("ac.doc.chars")} · {new Date(d.updated_at).toLocaleDateString(locale)}</p>
              </div>
              <span className={`shrink-0 rounded-full px-2 py-0.5 text-[11px] ${d.status === "published" ? "bg-primary text-primary-foreground" : "bg-secondary"}`}>{lbl[d.status] ?? d.status}</span>
            </div>
            <div className="flex flex-wrap gap-2">
              {d.status === "draft" ? <button className={btn2} onClick={() => status.mutate({ id: d.id, status: "review" })}>{t("ac.doc.to_review")}</button> : null}
              {d.status !== "published" ? <button className={btn} disabled={status.isPending} onClick={() => { if (d.kind === "document" || confirm(t("ac.doc.confirm_pub"))) status.mutate({ id: d.id, status: "published" }); }}>{t("ac.doc.publish")}</button> : <button className={btn2} onClick={() => status.mutate({ id: d.id, status: "draft" })}>{t("ac.doc.unpublish")}</button>}
              {d.kind !== "bible_import" ? <button className={btn2} onClick={() => {
                let content = d.content;
                if (d.kind === "hymnal") { try { const h = JSON.parse(d.content) as { raw: string; category: "study" | "hymn"; author: string; description: string }; content = h.raw; setColl({ category: h.category, author: h.author, description: h.description }); } catch { /* garde le texte brut */ } }
                setKind(d.kind as "document" | "hymnal"); setF({ id: d.id, title: d.title, content, source: d.source, license: d.license }); window.scrollTo({ top: 0, behavior: "smooth" });
              }}>{t("ac.doc.edit")}</button> : null}
              <button className="rounded-full px-3 py-1.5 text-xs text-destructive" onClick={() => confirm(t("ac.doc.confirm_del")) && del.mutate(d.id)}>{t("ac.doc.delete")}</button>
            </div>
          </div>
        ))}
      </Panel>
    </div>
  );
}

/* ================= Questions ================= */
export function QuestionsPanel() {
  const { t, locale } = useI18n();
  const qc = useQueryClient();
  const listFn = useServerFn(listQuestionsAdmin);
  const replyFn = useServerFn(replyQuestion);
  const qs = useQuery({ queryKey: ["adm-qs"], queryFn: () => listFn() });
  const [drafts, setDrafts] = useState<Record<string, string>>({});
  const m = useMutation({ mutationFn: (d: { id: string; reply: string }) => replyFn({ data: d }), onSuccess: () => { toast.success(t("ac.saved")); void qc.invalidateQueries({ queryKey: ["adm-qs"] }); }, onError: err });
  return (
    <Panel title={t("ac.tab.questions")}>
      {!qs.data?.length ? <p className="text-sm text-muted-foreground">{t("adm.empty")}</p> : null}
      {(qs.data ?? []).map((q) => (
        <div key={q.id} className="space-y-2 border-b border-border pb-3 last:border-0">
          <div className="flex items-start justify-between gap-2">
            <div className="min-w-0"><p className="text-sm font-semibold">{q.subject}</p><p className="truncate text-[11px] text-muted-foreground">{q.email} · {new Date(q.created_at).toLocaleString(locale)}</p></div>
            <span className={`shrink-0 rounded-full px-2 py-0.5 text-[11px] ${q.status === "open" ? "bg-gold/20" : "bg-secondary"}`}>{q.status === "open" ? t("ac.q.open") : t("ac.q.answered")}</span>
          </div>
          <p className="whitespace-pre-wrap text-sm">{q.message}</p>
          {q.reply ? <p className="rounded-xl bg-secondary p-2 text-sm">{q.reply}</p> : null}
          <textarea className={field} rows={2} placeholder={t("ac.q.reply")} value={drafts[q.id] ?? ""} onChange={(e) => setDrafts({ ...drafts, [q.id]: e.target.value })} />
          <button className={btn} disabled={m.isPending || !(drafts[q.id] ?? "").trim()} onClick={() => m.mutate({ id: q.id, reply: drafts[q.id]! })}>{t("ac.q.send")}</button>
        </div>
      ))}
    </Panel>
  );
}

/* ================= Audit ================= */
export function AuditPanel() {
  const { t, locale } = useI18n();
  const fn = useServerFn(listAudit);
  const q = useQuery({ queryKey: ["adm-audit"], queryFn: () => fn() });
  return (
    <Panel title={t("ac.tab.audit")}>
      {!q.data?.length ? <p className="text-sm text-muted-foreground">{t("adm.empty")}</p> : null}
      <ul className="divide-y divide-border">
        {(q.data ?? []).map((a) => (
          <li key={a.id} className="py-2 text-xs">
            <p><b>{a.action}</b> · {a.target} {a.via_ai ? <span className="ml-1 rounded-full bg-gold/20 px-1.5">{t("ac.audit.ai")}</span> : null}</p>
            <p className="text-muted-foreground">{a.actor_email} · {new Date(a.created_at).toLocaleString(locale)}</p>
          </li>
        ))}
      </ul>
    </Panel>
  );
}

/* ================= AI assistant ================= */
export function AiAdminPanel() {
  const { t } = useI18n();
  const qc = useQueryClient();
  const planFn = useServerFn(aiPlanCommand);
  const execFn = useServerFn(aiExecute);
  const [cmd, setCmd] = useState("");
  const [action, setAction] = useState<AdminAction | null>(null);
  const plan = useMutation({ mutationFn: () => planFn({ data: { command: cmd } }), onSuccess: (r) => { if ("error" in r && r.error) { toast.error(r.error); setAction(null); } else if ("action" in r && r.action) setAction(r.action); }, onError: err });
  const exec = useMutation({ mutationFn: (a: AdminAction) => execFn({ data: { action: a } }), onSuccess: () => { toast.success(t("ac.ai.done")); setAction(null); setCmd(""); void qc.invalidateQueries(); }, onError: err });
  return (
    <Panel title={t("ac.tab.ai")}>
      <p className="flex items-center gap-2 text-xs text-muted-foreground"><Bot className="h-4 w-4 text-gold" /> {t("ac.ai.help")}</p>
      <textarea className={field} rows={3} placeholder={t("ac.ai.placeholder")} value={cmd} onChange={(e) => setCmd(e.target.value)} />
      <button className={btn} disabled={plan.isPending || cmd.trim().length < 3} onClick={() => plan.mutate()}>{plan.isPending ? "…" : t("ac.ai.plan")}</button>
      {action ? (
        <div className="space-y-2 rounded-xl border border-gold p-3">
          <p className="text-xs font-semibold">{t("ac.ai.preview")}</p>
          <dl className="grid grid-cols-[auto_1fr] gap-x-3 gap-y-1 text-xs">
            {Object.entries(action).map(([k, v]) => (<Fragment key={k}><dt className="text-muted-foreground">{k}</dt><dd className="break-words">{Array.isArray(v) ? v.join(", ") : String(v)}</dd></Fragment>))}
          </dl>
          <div className="flex gap-2">
            <button className={btn} disabled={exec.isPending} onClick={() => exec.mutate(action)}>{t("ac.ai.confirm")}</button>
            <button className={btn2} onClick={() => setAction(null)}>{t("ac.ai.cancel")}</button>
          </div>
        </div>
      ) : null}
    </Panel>
  );
}
