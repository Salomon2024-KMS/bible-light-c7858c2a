import { useMemo, useState } from "react";
import { ArrowDown, ArrowUp, Eye, Plus, Trash2 } from "lucide-react";

/* Éditeur chant par chant : chaque chant (numéro, titre, paroles) est sérialisé en « # numéro Titre » + paroles,
   le même format texte que le flux brouillon → relecture → publication existant. */
export type Song = { label: string; title: string; content: string };

export function rawToSongs(raw: string): Song[] {
  const out: Song[] = [];
  let body: string[] = [];
  const flush = () => { const l = out.at(-1); if (l) l.content = body.join("\n").replace(/\n{3,}/g, "\n\n").trim(); body = []; };
  for (const line of raw.split(/\r?\n/)) {
    const m = line.trim().match(/^(?:#|chant|cantique|chapitre|le[çc]on)\s*(\d+[a-z]?)\s*[.:·\-–—)]?\s*(.*)$/i);
    if (m) { flush(); out.push({ label: m[1]!, title: m[2]!.trim(), content: "" }); } else body.push(line.trimEnd());
  }
  flush();
  return out;
}

export function songsToRaw(songs: Song[]): string {
  return songs.map((s) => `# ${s.label.trim() || "?"} ${s.title.trim()}\n${s.content.trim()}`).join("\n\n");
}

const field = "w-full rounded-xl border border-input bg-background px-3 py-2 text-sm text-foreground outline-none focus:ring-2 focus:ring-ring";

export function HymnEditor({ raw, onChange, isHymn }: { raw: string; onChange: (raw: string) => void; isHymn: boolean }) {
  const songs = useMemo(() => rawToSongs(raw), [raw]);
  const [open, setOpen] = useState(0);
  const [preview, setPreview] = useState(false);
  const word = isHymn ? "Chant" : "Chapitre";
  const set = (next: Song[]) => onChange(songsToRaw(next));
  const upd = (i: number, p: Partial<Song>) => set(songs.map((s, k) => (k === i ? { ...s, ...p } : s)));
  const add = () => {
    const last = songs.at(-1);
    const n = last ? (parseInt(last.label, 10) || songs.length) + 1 : 1;
    set([...songs, { label: String(n), title: "", content: "" }]);
    setOpen(songs.length); setPreview(false);
  };
  const move = (i: number, d: -1 | 1) => {
    const j = i + d; if (j < 0 || j >= songs.length) return;
    const next = [...songs]; [next[i], next[j]] = [next[j]!, next[i]!]; set(next); setOpen(j);
  };
  const del = (i: number) => { if (!confirm(`Supprimer ce ${word.toLowerCase()} ?`)) return; set(songs.filter((_, k) => k !== i)); setOpen(Math.max(0, i - 1)); };
  const cur = songs[open];

  return (
    <div className="space-y-3">
      <div className="flex max-h-48 flex-wrap gap-1.5 overflow-y-auto">
        {songs.map((s, i) => (
          <button key={i} type="button" onClick={() => { setOpen(i); setPreview(false); }}
            className={`max-w-full truncate rounded-full px-3 py-1 text-xs font-semibold ${i === open ? "bg-primary text-primary-foreground" : "bg-secondary text-secondary-foreground"}`}>
            {s.label} {s.title ? `· ${s.title.slice(0, 24)}` : ""}
          </button>
        ))}
        <button type="button" onClick={add} className="inline-flex items-center gap-1 rounded-full border border-dashed border-gold px-3 py-1 text-xs font-semibold text-gold">
          <Plus className="h-3.5 w-3.5" /> {word}
        </button>
      </div>

      {!cur ? (
        <p className="rounded-xl border border-dashed border-border p-4 text-center text-sm text-muted-foreground">Aucun {word.toLowerCase()} pour l'instant. Touchez « + {word} » pour commencer.</p>
      ) : preview ? (
        <div className="rounded-xl border border-border bg-card p-4">
          <p className="text-[11px] font-semibold uppercase tracking-widest text-gold">{word} {cur.label}</p>
          <h4 className="mt-1 font-display text-xl">{cur.title || "—"}</h4>
          <p className="mt-3 whitespace-pre-line text-sm leading-7">{cur.content || "—"}</p>
        </div>
      ) : (
        <div className="space-y-2 rounded-xl border border-border p-3">
          <div className="grid grid-cols-[5rem_1fr] gap-2">
            <label className="text-xs text-muted-foreground">Numéro<input className={field} value={cur.label} onChange={(e) => upd(open, { label: e.target.value.replace(/\s/g, "") })} placeholder="12a" /></label>
            <label className="text-xs text-muted-foreground">Titre<input className={field} value={cur.title} onChange={(e) => upd(open, { title: e.target.value })} /></label>
          </div>
          <label className="block text-xs text-muted-foreground">Paroles
            <textarea className={field} rows={10} value={cur.content} onChange={(e) => upd(open, { content: e.target.value })}
              placeholder={"1. Premier couplet…\n\n2. Deuxième couplet…\n\nRefrain\n…  (bis)"} />
          </label>
          <p className="text-[11px] text-muted-foreground">Une ligne vide sépare les couplets. Écrivez « (bis) » après une reprise.</p>
        </div>
      )}

      {cur ? (
        <div className="flex flex-wrap gap-2">
          <button type="button" onClick={() => setPreview((v) => !v)} className="inline-flex items-center gap-1 rounded-full bg-secondary px-3 py-1.5 text-xs font-semibold"><Eye className="h-3.5 w-3.5" /> {preview ? "Modifier" : "Aperçu"}</button>
          <button type="button" aria-label="Monter" onClick={() => move(open, -1)} disabled={open === 0} className="rounded-full bg-secondary px-3 py-1.5 text-xs disabled:opacity-40"><ArrowUp className="h-3.5 w-3.5" /></button>
          <button type="button" aria-label="Descendre" onClick={() => move(open, 1)} disabled={open === songs.length - 1} className="rounded-full bg-secondary px-3 py-1.5 text-xs disabled:opacity-40"><ArrowDown className="h-3.5 w-3.5" /></button>
          <button type="button" onClick={() => del(open)} className="inline-flex items-center gap-1 rounded-full px-3 py-1.5 text-xs text-destructive"><Trash2 className="h-3.5 w-3.5" /> Supprimer</button>
        </div>
      ) : null}
    </div>
  );
}
