import { useMemo, useState } from "react";
import { useMutation, useQuery, useQueryClient } from "@tanstack/react-query";
import { useServerFn } from "@tanstack/react-start";
import { toast } from "sonner";
import { ArrowLeft, Eye, EyeOff, FileUp, Plus, Save, Trash2 } from "lucide-react";
import { parseCollection, readFile } from "./AdminContent";
import {
  listManualBooksAdmin, getManualBookAdmin, saveManualBook, saveManualChapter, deleteManualChapter, deleteManualBook,
} from "@/lib/manual-admin.functions";

const field = "w-full rounded-xl border border-border bg-background px-3 py-2 text-sm outline-none focus:border-gold";
const btn = "inline-flex items-center gap-1 rounded-full bg-primary px-4 py-1.5 text-xs font-semibold text-primary-foreground disabled:opacity-50";
const btn2 = "inline-flex items-center gap-1 rounded-full bg-secondary px-3 py-1.5 text-xs text-secondary-foreground disabled:opacity-50";
const err = (e: unknown) => toast.error((e as Error).message);
type Cat = "study" | "hymn" | "song" | "generals";
type Book = { id?: string; title: string; author: string | null; description: string | null; category: Cat; sort: number; published: boolean };

/** Découpe un texte : d'abord par en-têtes (« Chapitre 3 », « # 12 »…), sinon par blocs d'environ 12 000 caractères. */
function splitText(raw: string, category: Cat) {
  const byHead = parseCollection(raw, category === "study" ? "study" : "hymn").filter((c) => c.content.trim());
  if (byHead.length > 1) return byHead;
  const paras = raw.split(/\n\s*\n/).map((p) => p.trim()).filter(Boolean);
  const out: { number: number; title: string; content: string }[] = [];
  let cur = "";
  for (const p of paras) {
    cur += (cur ? "\n\n" : "") + p;
    if (cur.length > 12000) { out.push({ number: out.length + 1, title: `Chapitre ${out.length + 1}`, content: cur }); cur = ""; }
  }
  if (cur) out.push({ number: out.length + 1, title: `Chapitre ${out.length + 1}`, content: cur });
  return out;
}

export function ManualAdmin() {
  const qc = useQueryClient();
  const listFn = useServerFn(listManualBooksAdmin);
  const books = useQuery({ queryKey: ["adm-manual"], queryFn: () => listFn() });
  const [cat, setCat] = useState<Cat>("study");
  const [q, setQ] = useState("");
  const [edit, setEdit] = useState<Book | null>(null);
  const refresh = () => ["adm-manual", "manual-books", "manual-book"].forEach((k) => void qc.invalidateQueries({ queryKey: [k] }));

  const shown = useMemo(() => {
    const s = q.trim().toLowerCase();
    return (books.data ?? []).filter((b) => b.category === cat && (!s || b.title.toLowerCase().includes(s) || (b.author ?? "").toLowerCase().includes(s)));
  }, [books.data, cat, q]);

  if (edit) return <BookEditor book={edit} onClose={() => { setEdit(null); refresh(); }} onSaved={(b) => { setEdit(b); refresh(); }} />;

  return (
    <div className="space-y-4">
      <section className="card-premium space-y-3 p-4">
        <div className="flex flex-wrap items-center justify-between gap-2">
          <h2 className="text-xs font-semibold uppercase tracking-[0.16em] text-muted-foreground">Livres du Manuel</h2>
          <button className={btn} onClick={() => setEdit({ title: "", author: "", description: "", category: cat, sort: 100, published: false })}><Plus className="h-3.5 w-3.5" /> Nouveau livre / import</button>
        </div>
        <p className="text-[11px] text-muted-foreground">Les modifications sont visibles tout de suite par les lecteurs connectés, sans nouvelle version de l'app.</p>
        <div className="grid grid-cols-4 gap-1 rounded-full bg-secondary p-1 text-xs">
          {(["study", "hymn", "song", "generals"] as const).map((k) => (
            <button key={k} onClick={() => setCat(k)} className={`rounded-full py-1.5 font-semibold ${cat === k ? "bg-primary text-primary-foreground" : ""}`}>{k === "study" ? "Livres d'études" : k === "hymn" ? "Cantiques" : k === "song" ? "Chants" : "Généraux"}</button>
          ))}
        </div>
        <input className={field} placeholder="Rechercher un titre ou un auteur" value={q} onChange={(e) => setQ(e.target.value)} />
        {books.error ? <p className="text-sm text-destructive">{(books.error as Error).message}</p> : null}
        <ul className="divide-y divide-border">
          {shown.map((b) => (
            <li key={b.id} className="flex items-center justify-between gap-2 py-2 text-sm">
              <button className="min-w-0 text-left" onClick={() => setEdit({ ...b, category: b.category as Cat })}>
                <p className="truncate font-medium">{b.title}</p>
                <p className="truncate text-[11px] text-muted-foreground">{b.author || "Auteur inconnu"} · {b.chapters} chapitres · {b.published ? "Publié" : "Masqué"}</p>
              </button>
              <button className={btn2} onClick={() => setEdit({ ...b, category: b.category as Cat })}>Modifier</button>
            </li>
          ))}
          {!books.isLoading && !shown.length ? <li className="py-3 text-sm text-muted-foreground">Aucun livre.</li> : null}
        </ul>
      </section>
    </div>
  );
}

function BookEditor({ book, onClose, onSaved }: { book: Book; onClose: () => void; onSaved: (b: Book) => void }) {
  const qc = useQueryClient();
  const [b, setB] = useState<Book>(book);
  const getFn = useServerFn(getManualBookAdmin);
  const saveFn = useServerFn(saveManualBook);
  const chFn = useServerFn(saveManualChapter);
  const delChFn = useServerFn(deleteManualChapter);
  const delFn = useServerFn(deleteManualBook);
  const chs = useQuery({ queryKey: ["adm-manual-ch", book.id], queryFn: () => getFn({ data: { id: book.id! } }), enabled: !!book.id });
  const [imported, setImported] = useState<{ number: number; title: string; content: string }[] | null>(null);
  const [reading, setReading] = useState(false);
  const [open, setOpen] = useState<{ id?: string; number: number; title: string; content: string } | null>(null);
  const [preview, setPreview] = useState(false);
  const reload = () => void qc.invalidateQueries({ queryKey: ["adm-manual-ch", book.id] });

  const save = useMutation({
    mutationFn: () => saveFn({ data: { ...b, author: b.author || null, description: b.description || null, ...(imported ? { chapters: imported } : {}) } }),
    onSuccess: (r) => { toast.success(imported ? `Enregistré · ${imported.length} chapitres` : "Enregistré"); setImported(null); onSaved({ ...b, id: r.id }); },
    onError: err,
  });
  const saveCh = useMutation({
    mutationFn: () => chFn({ data: { id: open!.id, book_id: b.id!, number: open!.number, title: open!.title || null, content: open!.content } }),
    onSuccess: () => { toast.success("Chapitre enregistré"); setOpen(null); reload(); },
    onError: err,
  });
  const delCh = useMutation({ mutationFn: (id: string) => delChFn({ data: { id } }), onSuccess: () => { setOpen(null); reload(); }, onError: err });
  const delBook = useMutation({ mutationFn: () => delFn({ data: { id: b.id! } }), onSuccess: () => { toast.success("Livre supprimé"); onClose(); }, onError: err });

  const onFile = async (file?: File) => {
    if (!file) return;
    setReading(true);
    try {
      const txt = await readFile(file);
      const parts = splitText(txt, b.category);
      setImported(parts);
      setB((p) => ({ ...p, title: p.title || file.name.replace(/\.[^.]+$/, "").replace(/[_-]+/g, " ") }));
      toast.success(`${parts.length} chapitres détectés — cliquez sur Enregistrer`);
    } catch (e) { err(e); } finally { setReading(false); }
  };

  const list = chs.data ?? [];
  return (
    <div className="space-y-4">
      <button className={btn2} onClick={onClose}><ArrowLeft className="h-3.5 w-3.5" /> Retour à la liste</button>
      <section className="card-premium space-y-2 p-4">
        <h2 className="text-xs font-semibold uppercase tracking-[0.16em] text-muted-foreground">{b.id ? "Modifier le livre" : "Nouveau livre"}</h2>
        <input className={field} placeholder="Titre" value={b.title} onChange={(e) => setB({ ...b, title: e.target.value })} />
        <div className="grid grid-cols-2 gap-2">
          <input className={field} placeholder="Auteur" value={b.author ?? ""} onChange={(e) => setB({ ...b, author: e.target.value })} />
          <select className={field} value={b.category} onChange={(e) => setB({ ...b, category: e.target.value as Cat })}>
            <option value="study">Livres d'études</option><option value="hymn">Cantiques</option><option value="song">Chants</option><option value="generals">Généraux de Dieu</option>
          </select>
        </div>
        <textarea className={field} rows={2} placeholder="Description" value={b.description ?? ""} onChange={(e) => setB({ ...b, description: e.target.value })} />
        <div className="grid grid-cols-2 gap-2">
          <label className="text-xs text-muted-foreground">Ordre d'affichage<input type="number" className={field} value={b.sort} onChange={(e) => setB({ ...b, sort: Number(e.target.value) || 0 })} /></label>
          <label className="flex items-end gap-2 pb-2 text-sm"><input type="checkbox" checked={b.published} onChange={(e) => setB({ ...b, published: e.target.checked })} /> Publié (visible des lecteurs)</label>
        </div>
        <label className="flex cursor-pointer items-center gap-2 rounded-xl border border-dashed border-border p-3 text-sm">
          <FileUp className="h-4 w-4 text-gold" /> {reading ? "Lecture du fichier…" : b.id ? "Remplacer tout le contenu par un fichier PDF / TXT" : "Importer un fichier PDF / TXT"}
          <input type="file" accept=".pdf,.txt,.md" className="sr-only" onChange={(e) => void onFile(e.target.files?.[0])} />
        </label>
        {imported ? <p className="text-xs text-gold">{imported.length} chapitres prêts{b.id ? " — ils remplaceront les chapitres actuels" : ""}.</p> : null}
        <div className="flex flex-wrap gap-2">
          <button className={btn} disabled={save.isPending || !b.title.trim()} onClick={() => save.mutate()}><Save className="h-3.5 w-3.5" /> Enregistrer</button>
          {b.id ? <button className={btn2} disabled={delBook.isPending} onClick={() => confirm(`Supprimer définitivement « ${b.title} » et tous ses chapitres ?`) && delBook.mutate()}><Trash2 className="h-3.5 w-3.5" /> Supprimer le livre</button> : null}
        </div>
      </section>

      {b.id ? (
        <section className="card-premium space-y-3 p-4">
          <div className="flex items-center justify-between">
            <h2 className="text-xs font-semibold uppercase tracking-[0.16em] text-muted-foreground">Chapitres ({list.length})</h2>
            <button className={btn2} onClick={() => { setPreview(false); setOpen({ number: (list.at(-1)?.number ?? 0) + 1, title: "", content: "" }); }}><Plus className="h-3.5 w-3.5" /> Chapitre</button>
          </div>
          <div className="flex max-h-48 flex-wrap gap-1.5 overflow-y-auto">
            {list.map((c) => (
              <button key={c.id} onClick={() => { setPreview(false); setOpen({ id: c.id, number: c.number, title: c.title ?? "", content: c.content }); }}
                className={`max-w-full truncate rounded-full px-3 py-1 text-xs font-semibold ${open?.id === c.id ? "bg-primary text-primary-foreground" : "bg-secondary text-secondary-foreground"}`}>
                {c.number}{c.title ? ` · ${c.title.slice(0, 24)}` : ""}
              </button>
            ))}
          </div>
          {open ? (
            <div className="space-y-2 border-t border-border pt-3">
              <div className="grid grid-cols-[5rem_1fr] gap-2">
                <input type="number" min={1} className={field} value={open.number} onChange={(e) => setOpen({ ...open, number: Math.max(1, Number(e.target.value) || 1) })} />
                <input className={field} placeholder="Titre du chapitre" value={open.title} onChange={(e) => setOpen({ ...open, title: e.target.value })} />
              </div>
              {preview
                ? <div className="max-h-[60vh] overflow-y-auto whitespace-pre-wrap rounded-xl border border-border p-4 font-serif text-[15px] leading-relaxed">{open.content}</div>
                : <textarea className={`${field} min-h-[50vh] font-mono text-xs`} value={open.content} onChange={(e) => setOpen({ ...open, content: e.target.value })} />}
              <div className="flex flex-wrap gap-2">
                <button className={btn} disabled={saveCh.isPending || !open.content.trim()} onClick={() => saveCh.mutate()}><Save className="h-3.5 w-3.5" /> Enregistrer le chapitre</button>
                <button className={btn2} onClick={() => setPreview(!preview)}>{preview ? <EyeOff className="h-3.5 w-3.5" /> : <Eye className="h-3.5 w-3.5" />} {preview ? "Éditer" : "Aperçu"}</button>
                {open.id ? <button className={btn2} onClick={() => confirm("Supprimer ce chapitre ?") && delCh.mutate(open.id!)}><Trash2 className="h-3.5 w-3.5" /> Supprimer</button> : null}
                <button className={btn2} onClick={() => setOpen(null)}>Fermer</button>
              </div>
            </div>
          ) : null}
        </section>
      ) : null}
    </div>
  );
}
