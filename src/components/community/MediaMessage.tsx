import { useEffect, useRef, useState } from "react";
import { useQuery } from "@tanstack/react-query";
import { toast } from "sonner";
import { Image as ImageIcon, LoaderCircle, Video } from "lucide-react";
import { Dialog, DialogContent, DialogDescription, DialogTitle } from "@/components/ui/dialog";
import { useI18n } from "@/i18n/I18nProvider";
import { supabase } from "@/integrations/supabase/client";
import { mediaAccess, type CommunityMessage } from "@/lib/community";
import { silenceMusic } from "@/lib/music-channel";

const LINK_SECONDS = 3600;

/** A photo or a video in the thread. Sent as "view once", it opens a single time and never for its author. */
export function MediaMessage({ message, mine, onOpened }: { message: CommunityMessage; mine: boolean; onOpened?: ((id: string) => void) | undefined }) {
  const { t } = useI18n();
  const video = message.kind === "video";
  const once = Boolean(message.view_once);
  const access = mediaAccess(message, mine);
  const label = t(video ? "community.videoLabel" : "community.photoLabel");
  const [open, setOpen] = useState(false);
  const [busy, setBusy] = useState(false);
  const [secret, setSecret] = useState<string | null>(null);
  const held = useRef<string | null>(null);
  useEffect(() => () => { if (held.current) URL.revokeObjectURL(held.current); }, []);

  // Ordinary media use a short-lived private link, renewed before it expires.
  const link = useQuery({
    queryKey: ["community-media", message.ref],
    enabled: !once && Boolean(message.ref),
    staleTime: (LINK_SECONDS - 600) * 1000,
    queryFn: async () => {
      const { data, error } = await supabase.storage.from("community-media").createSignedUrl(message.ref ?? "", LINK_SECONDS);
      if (error || !data) throw error ?? new Error("link");
      return data.signedUrl;
    },
  });

  const close = () => {
    setOpen(false);
    if (!once) return;
    // A view-once file is dropped from memory as soon as it is closed.
    if (held.current) URL.revokeObjectURL(held.current);
    held.current = null;
    setSecret(null);
    onOpened?.(message.id);
  };
  const openOnce = async () => {
    if (busy) return;
    setBusy(true);
    try {
      const granted = await supabase.rpc("open_community_voice", { p_message: message.id });
      if (granted.error) throw granted.error;
      if (!granted.data) { onOpened?.(message.id); return; }
      const { data: blob, error } = await supabase.storage.from("community-media").download(message.ref ?? "");
      if (error || !blob) throw error ?? new Error("download");
      held.current = URL.createObjectURL(blob);
      setSecret(held.current);
      setOpen(true);
    } catch { toast.error(t("community.mediaLoadError")); }
    finally { setBusy(false); }
  };

  const src = once ? secret : link.data ?? null;
  const ratio = message.meta?.width && message.meta.height ? `${message.meta.width} / ${message.meta.height}` : video ? "16 / 9" : "4 / 3";
  const badge = <span className="grid size-5 shrink-0 place-items-center rounded-full border border-current text-[11px] font-bold" aria-hidden="true">1</span>;

  return (
    <div data-testid="media-message">
      {once ? (
        <button type="button" disabled={access !== "play" || busy} onClick={() => void openOnce()}
          aria-label={`${label} · ${t(access === "opened" ? "community.voiceOpened" : "community.onceToggle")}`}
          className="flex items-center gap-2 rounded-full border border-current px-3 py-1.5 text-sm font-medium focus-visible:outline-2 focus-visible:outline-primary disabled:opacity-70">
          {busy ? <LoaderCircle className="size-5 animate-spin" /> : badge}
          {video ? <Video className="size-4" /> : <ImageIcon className="size-4" />}
          {access === "opened" ? t("community.voiceOpened") : label}
        </button>
      ) : video ? (
        <div className="w-64 max-w-full overflow-hidden rounded-xl bg-viewer" style={{ aspectRatio: ratio }}>
          {src && <video src={src} controls playsInline preload="metadata" onPlay={silenceMusic} className="size-full" aria-label={label} />}
        </div>
      ) : (
        <button type="button" onClick={() => setOpen(true)} disabled={!src} aria-label={`${t("community.mediaOpen")} : ${label}`}
          className="block w-64 max-w-full overflow-hidden rounded-xl bg-muted focus-visible:outline-2 focus-visible:outline-primary" style={{ aspectRatio: ratio }}>
          {src ? <img src={src} alt={message.body || label} loading="lazy" className="size-full object-cover" /> : link.isError ? null : <LoaderCircle className="mx-auto animate-spin" />}
        </button>
      )}
      <Dialog open={open} onOpenChange={(next) => { if (!next) close(); }}>
        <DialogContent className="grid max-w-3xl justify-items-center gap-3 border-viewer bg-viewer p-4 text-viewer-foreground">
          <DialogTitle className="flex w-full items-center gap-2 truncate pr-8 text-left text-base">{once && badge}{message.display_name}</DialogTitle>
          <DialogDescription className="sr-only">{label}</DialogDescription>
          {src && (video
            ? <video src={src} controls autoPlay playsInline controlsList="nodownload" onPlay={silenceMusic} onContextMenu={(e) => e.preventDefault()} className="max-h-[75dvh] w-full rounded-lg" />
            : <img src={src} alt={message.body || label} draggable={false} onContextMenu={(e) => { if (once) e.preventDefault(); }} className="max-h-[75dvh] w-full rounded-lg object-contain" />)}
          {message.body && <p className="w-full whitespace-pre-wrap break-words text-sm">{message.body}</p>}
        </DialogContent>
      </Dialog>
    </div>
  );
}
