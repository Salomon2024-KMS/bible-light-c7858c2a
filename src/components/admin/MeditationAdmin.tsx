import { useState } from "react";
import { useMutation, useQuery, useQueryClient } from "@tanstack/react-query";
import { useServerFn } from "@tanstack/react-start";
import { toast } from "sonner";
import { Loader2, Trash2, Upload } from "lucide-react";
import { supabase } from "@/integrations/supabase/client";
import { Button } from "@/components/ui/button";
import { useI18n } from "@/i18n/I18nProvider";
import { builtinTrackList } from "@/lib/meditation-audio";
import { deleteMeditationTrack, saveMeditationTrack } from "@/lib/meditation-admin.functions";

type Row = { id: string; title: string; artist: string; url: string; minutes: number; sort: number; active: boolean; builtin: boolean };
const input = "w-full rounded-xl border border-border bg-background px-3 py-2 text-sm outline-none focus:border-gold";

/** Admin: rename, reorder, hide built-in tracks and add/remove uploaded tracks. */
export function MeditationAdmin() {
  const { t } = useI18n();
  const qc = useQueryClient();
  const save = useServerFn(saveMeditationTrack);
  const del = useServerFn(deleteMeditationTrack);
  const rows = useQuery({ queryKey: ["meditation-tracks"], queryFn: async () => ((await supabase.from("meditation_tracks").select("*")).data ?? []) as Row[] });
  const byId = new Map((rows.data ?? []).map((r) => [r.id, r]));
  const list: Row[] = [
    ...builtinTrackList.map((b, i) => byId.get(b.id) ?? { id: b.id, title: "", artist: b.artist, url: "", minutes: b.minutes, sort: i, active: true, builtin: true }),
    ...(rows.data ?? []).filter((r) => !r.builtin),
  ].sort((a, b) => a.sort - b.sort);
  const refresh = () => void qc.invalidateQueries({ queryKey: ["meditation-tracks"] });
  const m = useMutation({ mutationFn: (r: Row) => save({ data: r }), onSuccess: () => { toast.success(t("ac.saved")); refresh(); }, onError: (e: Error) => toast.error(e.message) });
  const d = useMutation({ mutationFn: (id: string) => del({ data: { id } }), onSuccess: refresh, onError: (e: Error) => toast.error(e.message) });

  const [form, setForm] = useState({ title: "", minutes: 10, url: "" });
  const [file, setFile] = useState<File | null>(null);
  const [busy, setBusy] = useState(false);
  async function add() {
    if (!form.title.trim() || (!file && !form.url.trim())) { toast.error(t("madm.required")); return; }
    setBusy(true);
    try {
      const id = `u-${Date.now().toString(36)}`;
      let url = form.url.trim();
      if (file) {
        const path = `${id}.${file.name.split(".").pop() ?? "mp3"}`;
        const up = await supabase.storage.from("meditation-audio").upload(path, file, { contentType: file.type || "audio/mpeg" });
        if (up.error) throw up.error;
        url = `storage:${path}`;
      }
      await m.mutateAsync({ id, title: form.title.trim(), artist: "BIBLE LIGHT", url, minutes: form.minutes, sort: 1000 + list.length, active: true, builtin: false });
      setForm({ title: "", minutes: 10, url: "" });
      setFile(null);
    } catch (e) { toast.error((e as Error).message); } finally { setBusy(false); }
  }

  return (
    <div className="space-y-5">
      <section className="dashboard-panel space-y-3">
        <h2 className="font-display text-lg font-semibold">{t("madm.add")}</h2>
        <input className={input} placeholder={t("madm.title")} value={form.title} onChange={(e) => setForm({ ...form, title: e.target.value })} />
        <label className="flex cursor-pointer items-center gap-2 rounded-xl border border-dashed border-border p-3 text-sm">
          <Upload className="h-4 w-4 text-gold" />{file ? file.name : t("madm.file")}
          <input type="file" accept="audio/*" className="hidden" onChange={(e) => setFile(e.target.files?.[0] ?? null)} />
        </label>
        <input className={input} placeholder={t("madm.url")} value={form.url} onChange={(e) => setForm({ ...form, url: e.target.value })} />
        <label className="block text-xs text-muted-foreground">{t("madm.minutes")}
          <input type="number" min={0} className={input} value={form.minutes} onChange={(e) => setForm({ ...form, minutes: Number(e.target.value) })} />
        </label>
        <Button onClick={add} disabled={busy} className="w-full">{busy ? <Loader2 className="h-4 w-4 animate-spin" /> : null}{t("madm.add")}</Button>
      </section>
      <section className="dashboard-panel space-y-2">
        <h2 className="font-display text-lg font-semibold">{t("madm.list")} ({list.length})</h2>
        {list.map((r, i) => <TrackRow key={r.id} row={r} index={i} onSave={(x) => m.mutate(x)} onDelete={() => d.mutate(r.id)} />)}
      </section>
    </div>
  );
}

function TrackRow({ row, index, onSave, onDelete }: { row: Row; index: number; onSave: (r: Row) => void; onDelete: () => void }) {
  const { t } = useI18n();
  const builtin = builtinTrackList.find((b) => b.id === row.id);
  const [r, setR] = useState(row);
  const defaultTitle = builtin ? t(builtin.titleKey as never) : "";
  return (
    <div className={`space-y-2 rounded-2xl border border-border p-3 ${r.active ? "" : "opacity-60"}`}>
      <p className="text-xs text-muted-foreground">#{index + 1} · {builtin ? t("madm.builtin") : t("madm.custom")}</p>
      <input className={input} placeholder={defaultTitle} value={r.title} onChange={(e) => setR({ ...r, title: e.target.value })} />
      <div className="grid grid-cols-2 gap-2">
        <label className="text-xs text-muted-foreground">{t("madm.order")}<input type="number" className={input} value={r.sort} onChange={(e) => setR({ ...r, sort: Number(e.target.value) })} /></label>
        <label className="text-xs text-muted-foreground">{t("madm.minutes")}<input type="number" className={input} value={r.minutes} onChange={(e) => setR({ ...r, minutes: Number(e.target.value) })} /></label>
      </div>
      <div className="flex flex-wrap gap-2">
        <Button size="sm" onClick={() => onSave(r)}>{t("madm.save")}</Button>
        <Button size="sm" variant="outline" onClick={() => { const n = { ...r, active: !r.active }; setR(n); onSave(n); }}>{r.active ? t("madm.hide") : t("madm.show")}</Button>
        {!builtin && <Button size="sm" variant="ghost" className="text-destructive" onClick={() => confirm(t("madm.confirm")) && onDelete()}><Trash2 className="h-4 w-4" /></Button>}
      </div>
    </div>
  );
}
