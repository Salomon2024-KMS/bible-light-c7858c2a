import { useEffect, useState } from "react";
import { createFileRoute } from "@tanstack/react-router";
import { useQuery } from "@tanstack/react-query";
import { Download, Trash2 } from "lucide-react";
import { toast } from "sonner";
import { AppScreen } from "@/components/layout/AppScreen";
import { AppInstallCard } from "@/components/layout/AppInstallCard";
import { meta } from "@/components/layout/SignInGate";
import { useI18n } from "@/i18n/I18nProvider";
import { booksQuery, translationsQuery } from "@/lib/bible";
import { usePreferredTranslation } from "@/lib/preferred-translation";
import { canDownload, downloadBook, fullOfflineSync, listOffline, onSyncState, removeBook, type OfflineEntry, type SyncState } from "@/lib/offline";

export const Route = createFileRoute("/hors-ligne")({
  staticData: { sitemap: false },
  head: () => meta("Hors ligne", "Téléchargez les livres de la Bible autorisés pour les lire et les écouter sans connexion."),
  component: OfflinePage,
});

function OfflinePage() {
  const { t, locale } = useI18n();
  const pref = usePreferredTranslation();
  const { data: books } = useQuery(booksQuery);
  const { data: translations } = useQuery(translationsQuery);
  const [tr, setTr] = useState(pref);
  const [items, setItems] = useState<OfflineEntry[]>([]);
  const [busy, setBusy] = useState<number | null>(null);
  const [sync, setSync] = useState<SyncState>({ done: 0, total: 0, running: false });
  useEffect(() => onSyncState((s) => { setSync(s); setItems(listOffline()); }), []);
  useEffect(() => setTr(pref), [pref]);
  const translation = translations?.find((x) => x.id === tr);
  const allowed = translation ? canDownload(translation) : false;
  const has = (b: number) => items.some((e) => e.tr === tr && e.book === b);

  const get = async (b: number) => {
    setBusy(b);
    try {
      await downloadBook(tr, b);
      setItems(listOffline());
    } catch (e) {
      toast.error((e as Error).message);
    }
    setBusy(null);
  };
  const all = async () => {
    for (const b of books ?? []) if (!has(b.num)) await get(b.num);
    toast.success(t("offline.done"));
  };

  return (
    <AppScreen title={t("offline.title")} subtitle={t("offline.subtitle")}>
      <AppInstallCard />
      <div className="card-premium space-y-2 p-4 text-sm">
        <p>{t("offline.auto")}</p>
        {sync.running && sync.total ? (
          <>
            <p className="text-xs text-muted-foreground">{t("offline.progress")} : {Math.round((sync.done / sync.total) * 100)} %</p>
            <div className="h-2 overflow-hidden rounded-full bg-muted"><div className="h-full bg-primary" style={{ width: `${(sync.done / sync.total) * 100}%` }} /></div>
          </>
        ) : (
          <button type="button" onClick={() => void fullOfflineSync(true)} className="rounded-full border border-border px-4 py-1.5 text-xs">{t("offline.restart")}</button>
        )}
      </div>
      <select value={tr} onChange={(e) => setTr(e.target.value)} className="w-full rounded-full border border-border bg-card px-4 py-2 text-sm">
        {translations?.filter((x) => !x.online).map((x) => <option key={x.id} value={x.id}>{x.name}</option>)}
      </select>
      {translation && !allowed ? <p className="card-premium p-4 text-sm">{t("offline.denied")}</p> : null}
      {allowed ? (
        <>
          <p className="text-xs text-muted-foreground">{t("reader.license")} : {translation?.license}</p>
          <button type="button" onClick={all} disabled={busy !== null} className="rounded-full bg-primary px-5 py-2 text-sm text-primary-foreground disabled:opacity-50">{t("offline.all")}</button>
          <div className="grid grid-cols-2 gap-2">
            {books?.map((b) => (
              <div key={b.num} className={`flex items-center justify-between rounded-lg border px-3 py-2 text-sm ${has(b.num) ? "border-gold" : "border-border"}`}>
                <span className="truncate">{locale === "fr" ? b.name_fr : b.name_en}</span>
                {has(b.num) ? (
                  <button type="button" aria-label={t("prayer.delete")} onClick={async () => { await removeBook(tr, b.num, b.chapters); setItems(listOffline()); }}><Trash2 className="h-4 w-4 text-muted-foreground" /></button>
                ) : (
                  <button type="button" aria-label={t("offline.get")} disabled={busy !== null} onClick={() => get(b.num)}>
                    {busy === b.num ? <span className="text-xs">…</span> : <Download className="h-4 w-4" />}
                  </button>
                )}
              </div>
            ))}
          </div>
        </>
      ) : null}
    </AppScreen>
  );
}
