import { useEffect, useMemo, useRef, useState } from "react";
import { toast } from "sonner";
import { Trash2, Upload, Columns2, X, Download } from "lucide-react";
import { BG_CATEGORIES, collectionBackgrounds, exclusiveBackgrounds, type BgCategory } from "@/lib/backgrounds";

/** Staged visual kept locally (IndexedDB) until the admin orders integration. */
type Staged = { id: string; name: string; cat: BgCategory | ""; blob: Blob; w: number; h: number; size: number; hash: string; at: number };

const DB = "bl-visual-staging", STORE = "items";
function db(): Promise<IDBDatabase> {
  return new Promise((res, rej) => {
    const r = indexedDB.open(DB, 1);
    r.onupgradeneeded = () => r.result.createObjectStore(STORE, { keyPath: "id" });
    r.onsuccess = () => res(r.result);
    r.onerror = () => rej(r.error);
  });
}
async function tx<T>(mode: IDBTransactionMode, fn: (s: IDBObjectStore) => IDBRequest<T>): Promise<T> {
  const d = await db();
  return new Promise((res, rej) => { const q = fn(d.transaction(STORE, mode).objectStore(STORE)); q.onsuccess = () => res(q.result); q.onerror = () => rej(q.error); });
}

/** 8x8 average hash for perceptual duplicate detection. */
async function analyse(blob: Blob): Promise<{ w: number; h: number; hash: string }> {
  const bmp = await createImageBitmap(blob);
  const c = document.createElement("canvas"); c.width = 8; c.height = 8;
  const x = c.getContext("2d")!; x.drawImage(bmp, 0, 0, 8, 8);
  const p = x.getImageData(0, 0, 8, 8).data; const g: number[] = [];
  for (let i = 0; i < 64; i++) g.push(p[i * 4]! * 0.3 + p[i * 4 + 1]! * 0.59 + p[i * 4 + 2]! * 0.11);
  const avg = g.reduce((a, b) => a + b, 0) / 64;
  return { w: bmp.width, h: bmp.height, hash: g.map((v) => (v > avg ? "1" : "0")).join("") };
}
const dist = (a: string, b: string) => { let d = 0; for (let i = 0; i < a.length; i++) if (a[i] !== b[i]) d++; return d; };
const kb = (n: number) => (n > 1048576 ? `${(n / 1048576).toFixed(1)} Mo` : `${Math.round(n / 1024)} Ko`);

export function VisualsAdmin() {
  const [items, setItems] = useState<Staged[]>([]);
  const [urls, setUrls] = useState<Record<string, string>>({});
  const [filter, setFilter] = useState<BgCategory | "all" | "none">("all");
  const [sel, setSel] = useState<string[]>([]);
  const [compare, setCompare] = useState(false);
  const [showLib, setShowLib] = useState(false);
  const input = useRef<HTMLInputElement>(null);

  const reload = async () => {
    const all = (await tx("readonly", (s) => s.getAll())) as Staged[];
    all.sort((a, b) => a.at - b.at);
    setItems(all);
  };
  useEffect(() => { void reload(); }, []);
  useEffect(() => {
    const m: Record<string, string> = {};
    for (const i of items) m[i.id] = URL.createObjectURL(i.blob);
    setUrls(m);
    return () => Object.values(m).forEach(URL.revokeObjectURL);
  }, [items]);

  const dupes = useMemo(() => {
    const d: Record<string, string> = {};
    items.forEach((a, i) => items.slice(0, i).forEach((b) => { if (!d[a.id] && dist(a.hash, b.hash) <= 5) d[a.id] = b.name; }));
    return d;
  }, [items]);

  const add = async (files: FileList | null) => {
    if (!files?.length) return;
    let n = 0;
    for (const f of Array.from(files)) {
      if (!f.type.startsWith("image/")) continue;
      try {
        const a = await analyse(f);
        await tx("readwrite", (s) => s.put({ id: crypto.randomUUID(), name: f.name, cat: "", blob: f, size: f.size, at: Date.now() + n, ...a } satisfies Staged));
        n++;
      } catch { toast.error(`Image illisible : ${f.name}`); }
    }
    toast.success(`${n} visuel(s) ajouté(s)`);
    await reload();
  };
  const setCat = async (it: Staged, cat: BgCategory | "") => { await tx("readwrite", (s) => s.put({ ...it, cat })); await reload(); };
  const remove = async (ids: string[]) => {
    if (!confirm(`Supprimer ${ids.length} visuel(s) ?`)) return;
    for (const id of ids) await tx("readwrite", (s) => s.delete(id));
    setSel((x) => x.filter((i) => !ids.includes(i)));
    await reload();
  };
  const toggle = (id: string) => setSel((x) => (x.includes(id) ? x.filter((i) => i !== id) : [...x, id]));
  const exportManifest = () => {
    const m = items.map(({ name, cat, w, h, size }) => ({ name, cat: cat || null, w, h, size, doublonDe: dupes[items.find((i) => i.name === name)!.id] ?? null }));
    const u = URL.createObjectURL(new Blob([JSON.stringify(m, null, 2)], { type: "application/json" }));
    const a = document.createElement("a"); a.href = u; a.download = "visuels-classement.json"; a.click(); URL.revokeObjectURL(u);
  };

  const shown = items.filter((i) => filter === "all" || (filter === "none" ? !i.cat : i.cat === filter));
  const lib = useMemo(() => [...exclusiveBackgrounds(), ...collectionBackgrounds()], []);
  const unclassified = items.filter((i) => !i.cat).length;

  return (
    <div className="space-y-5">
      <div className="card-premium space-y-3 p-5">
        <h2 className="text-lg font-semibold">Gestion des visuels</h2>
        <p className="text-sm text-muted-foreground">Ajoutez, classez, comparez et supprimez vos images ici. Elles restent sur cet appareil jusqu'à l'ordre « INTEGRES ».</p>
        <div
          onDragOver={(e) => e.preventDefault()}
          onDrop={(e) => { e.preventDefault(); void add(e.dataTransfer.files); }}
          onClick={() => input.current?.click()}
          className="flex cursor-pointer flex-col items-center gap-2 rounded-xl border-2 border-dashed border-border p-6 text-sm text-muted-foreground hover:border-primary"
        >
          <Upload className="h-6 w-6" /> Glissez vos images ici ou touchez pour choisir
          <input ref={input} type="file" accept="image/*" multiple hidden onChange={(e) => { void add(e.target.files); e.target.value = ""; }} />
        </div>
        <div className="flex flex-wrap gap-2 text-xs">
          <span className="rounded-full bg-muted px-3 py-1">{items.length} en attente</span>
          <span className="rounded-full bg-muted px-3 py-1">{unclassified} non classé(s)</span>
          <span className="rounded-full bg-muted px-3 py-1">{Object.keys(dupes).length} doublon(s) probable(s)</span>
          <span className="rounded-full bg-muted px-3 py-1">{lib.length} déjà dans l'app</span>
        </div>
      </div>

      <div className="flex flex-wrap items-center gap-2">
        <select value={filter} onChange={(e) => setFilter(e.target.value as typeof filter)} className="rounded-lg border border-border bg-background px-3 py-2 text-sm">
          <option value="all">Toutes</option>
          <option value="none">Non classées</option>
          {BG_CATEGORIES.map((c) => <option key={c.id} value={c.id}>{c.emoji} {c.id}</option>)}
        </select>
        <button disabled={sel.length < 2} onClick={() => setCompare(true)} className="inline-flex items-center gap-1 rounded-lg bg-primary px-3 py-2 text-sm text-primary-foreground disabled:opacity-40"><Columns2 className="h-4 w-4" /> Comparer ({sel.length})</button>
        <button disabled={!sel.length} onClick={() => void remove(sel)} className="inline-flex items-center gap-1 rounded-lg bg-destructive px-3 py-2 text-sm text-destructive-foreground disabled:opacity-40"><Trash2 className="h-4 w-4" /> Supprimer la sélection</button>
        <button disabled={!items.length} onClick={exportManifest} className="inline-flex items-center gap-1 rounded-lg border border-border px-3 py-2 text-sm disabled:opacity-40"><Download className="h-4 w-4" /> Exporter le classement</button>
        <button onClick={() => setShowLib((v) => !v)} className="rounded-lg border border-border px-3 py-2 text-sm">{showLib ? "Masquer" : "Voir"} les visuels de l'app</button>
      </div>

      {shown.length === 0 ? <p className="card-premium p-5 text-sm text-muted-foreground">Aucun visuel dans ce filtre.</p> : (
        <div className="grid grid-cols-2 gap-3 sm:grid-cols-3 lg:grid-cols-4">
          {shown.map((it) => (
            <div key={it.id} className={`card-premium overflow-hidden ${sel.includes(it.id) ? "ring-2 ring-primary" : ""}`}>
              <button onClick={() => toggle(it.id)} className="block aspect-[4/5] w-full bg-muted">
                {urls[it.id] ? <img src={urls[it.id]} alt={it.name} className="h-full w-full object-cover" /> : null}
              </button>
              <div className="space-y-1.5 p-2 text-xs">
                <p className="truncate font-medium" title={it.name}>{it.name}</p>
                <p className="text-muted-foreground">{it.w}×{it.h} · {kb(it.size)}{Math.max(it.w, it.h) < 1000 ? " · basse résolution" : ""}</p>
                {dupes[it.id] ? <p className="text-destructive">Doublon probable de {dupes[it.id]}</p> : null}
                <div className="flex gap-1">
                  <select value={it.cat} onChange={(e) => void setCat(it, e.target.value as BgCategory | "")} className="min-w-0 flex-1 rounded border border-border bg-background px-1 py-1">
                    <option value="">— Catégorie —</option>
                    {BG_CATEGORIES.map((c) => <option key={c.id} value={c.id}>{c.emoji} {c.id}</option>)}
                  </select>
                  <button aria-label="Supprimer" onClick={() => void remove([it.id])} className="rounded border border-border px-2 text-destructive"><Trash2 className="h-3.5 w-3.5" /></button>
                </div>
              </div>
            </div>
          ))}
        </div>
      )}

      {showLib ? (
        <div className="card-premium p-4">
          <h3 className="mb-3 text-sm font-semibold">Visuels déjà intégrés ({lib.length})</h3>
          <div className="grid grid-cols-4 gap-2 sm:grid-cols-6 lg:grid-cols-8">
            {lib.map((b) => <img key={b.id} src={b.thumb} alt={b.id} loading="lazy" className="aspect-[4/5] w-full rounded object-cover" />)}
          </div>
        </div>
      ) : null}

      {compare ? (
        <div className="fixed inset-0 z-50 flex flex-col bg-background/95 p-4">
          <div className="mb-3 flex items-center justify-between">
            <h3 className="font-semibold">Comparaison ({sel.length})</h3>
            <button aria-label="Fermer" onClick={() => setCompare(false)} className="rounded-full border border-border p-2"><X className="h-4 w-4" /></button>
          </div>
          <div className="grid flex-1 auto-cols-fr grid-flow-col gap-3 overflow-auto">
            {items.filter((i) => sel.includes(i.id)).map((it) => (
              <div key={it.id} className="flex min-w-[45vw] flex-col gap-2 sm:min-w-0">
                <div className="relative flex-1 overflow-hidden rounded-lg bg-muted">
                  <img src={urls[it.id]} alt={it.name} className="absolute inset-0 h-full w-full object-contain" />
                </div>
                <div className="flex items-center justify-between text-xs">
                  <span className="truncate">{it.name} · {it.w}×{it.h} · {kb(it.size)}</span>
                  <button onClick={() => void remove([it.id])} className="rounded border border-border px-2 py-1 text-destructive">Supprimer</button>
                </div>
              </div>
            ))}
          </div>
        </div>
      ) : null}
    </div>
  );
}
