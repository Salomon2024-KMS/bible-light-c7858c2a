import { useEffect, useState } from "react";
import { toast } from "sonner";
import { FileText, LoaderCircle, Send } from "lucide-react";
import { Button } from "@/components/ui/button";
import { Dialog, DialogContent, DialogDescription, DialogTitle } from "@/components/ui/dialog";
import { Input } from "@/components/ui/input";
import { useI18n } from "@/i18n/I18nProvider";
import { canViewOnce, fileExtension, formatBytes, prepareImage, type FileDraft, type FileKind } from "@/lib/community";

export type PickedFile = { file: File; kind: FileKind };

/** Preview of the chosen file before it is sent: caption, and "view once" for a photo or a video. */
export function FileComposer({ picked, onClose, onSend }: {
  picked: PickedFile | null;
  onClose: () => void;
  onSend: (draft: FileDraft) => Promise<void>;
}) {
  const { t, locale } = useI18n();
  const [caption, setCaption] = useState("");
  const [once, setOnce] = useState(false);
  const [busy, setBusy] = useState(false);
  const [preview, setPreview] = useState<string | null>(null);
  useEffect(() => {
    setCaption(""); setOnce(false); setBusy(false);
    if (!picked || picked.kind === "document") { setPreview(null); return; }
    const url = URL.createObjectURL(picked.file);
    setPreview(url);
    return () => URL.revokeObjectURL(url);
  }, [picked]);
  if (!picked) return null;
  const { file, kind } = picked;
  const label = t(kind === "image" ? "community.photoLabel" : kind === "video" ? "community.videoLabel" : "community.documentLabel");

  const send = async (event: React.FormEvent) => {
    event.preventDefault();
    if (busy) return;
    setBusy(true);
    try {
      const base = { kind, name: file.name, caption: caption.trim(), viewOnce: once && canViewOnce(kind) };
      if (kind === "image") {
        const image = await prepareImage(file);
        await onSend({ ...base, blob: image.blob, ext: "jpg", width: image.width, height: image.height });
      } else {
        await onSend({ ...base, blob: file, ext: fileExtension(file.name) });
      }
      onClose();
    } catch {
      setBusy(false);
      toast.error(t("community.fileError"));
    }
  };

  return (
    <Dialog open onOpenChange={(open) => { if (!open && !busy) onClose(); }}>
      <DialogContent className="grid max-w-lg gap-4 border-viewer bg-viewer p-4 text-viewer-foreground">
        <DialogTitle className="truncate pr-8">{label}</DialogTitle>
        <DialogDescription className="sr-only">{file.name}</DialogDescription>
        {kind === "image" && preview && <img src={preview} alt={file.name} className="max-h-[50dvh] w-full rounded-lg object-contain" />}
        {kind === "video" && preview && <video src={preview} controls playsInline className="max-h-[50dvh] w-full rounded-lg" />}
        {kind === "document" && (
          <div className="grid grid-cols-[auto_minmax(0,1fr)] items-center gap-3 rounded-xl border border-viewer-foreground/30 p-4">
            <FileText className="size-10" />
            <span className="min-w-0">
              <span className="block truncate font-semibold">{file.name}</span>
              <span className="block text-sm opacity-80">{fileExtension(file.name).toUpperCase()} · {formatBytes(file.size, locale)}</span>
            </span>
          </div>
        )}
        <form onSubmit={send} className="grid grid-cols-[minmax(0,1fr)_auto_auto] items-center gap-2">
          <Input value={caption} maxLength={1000} onChange={(e) => setCaption(e.target.value)} placeholder={t("community.caption")} aria-label={t("community.caption")}
            className="rounded-full border-viewer-foreground/30 bg-transparent text-viewer-foreground placeholder:text-viewer-foreground/60" />
          {canViewOnce(kind) ? (
            <button type="button" aria-pressed={once} aria-label={t("community.onceToggle")}
              onClick={() => { setOnce(!once); if (!once) toast(t("community.onceOn")); }}
              className={`grid size-9 place-items-center rounded-full border-2 text-sm font-bold focus-visible:outline-2 focus-visible:outline-primary ${once ? "border-viewer-foreground bg-viewer-foreground text-viewer" : "border-viewer-foreground/60 text-viewer-foreground/80"}`}>1</button>
          ) : <span />}
          <Button type="submit" size="icon" disabled={busy} aria-label={t(busy ? "community.fileSending" : "community.fileSend")} className="size-11 rounded-full bg-call text-call-foreground hover:bg-call/90">
            {busy ? <LoaderCircle className="animate-spin" /> : <Send />}
          </Button>
        </form>
      </DialogContent>
    </Dialog>
  );
}
