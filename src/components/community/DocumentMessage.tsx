import { useState } from "react";
import { toast } from "sonner";
import { Download, FileText, LoaderCircle } from "lucide-react";
import { useI18n } from "@/i18n/I18nProvider";
import { supabase } from "@/integrations/supabase/client";
import { fileExtension, formatBytes, type CommunityMessage } from "@/lib/community";

/** A shared document: its name, type and size; touching it downloads the file through a one-minute private link. */
export function DocumentMessage({ message }: { message: CommunityMessage }) {
  const { t, locale } = useI18n();
  const [busy, setBusy] = useState(false);
  const name = message.meta?.name || t("community.documentLabel");
  const download = async () => {
    if (busy) return;
    setBusy(true);
    try {
      const { data, error } = await supabase.storage.from("community-media").createSignedUrl(message.ref ?? "", 60, { download: name });
      if (error || !data) throw error ?? new Error("link");
      const anchor = document.createElement("a");
      anchor.href = data.signedUrl;
      anchor.download = name;
      anchor.rel = "noopener";
      document.body.append(anchor);
      anchor.click();
      anchor.remove();
    } catch { toast.error(t("community.mediaLoadError")); }
    finally { setBusy(false); }
  };
  return (
    <button type="button" onClick={() => void download()} data-testid="document-message" aria-label={t("community.docDownload").replace("{name}", name)}
      className="grid w-64 max-w-full grid-cols-[auto_minmax(0,1fr)_auto] items-center gap-3 rounded-xl border border-current/30 p-3 text-left focus-visible:outline-2 focus-visible:outline-primary">
      <FileText className="size-8 shrink-0" />
      <span className="min-w-0">
        <span className="block truncate text-sm font-semibold">{name}</span>
        <span className="block text-xs opacity-80">{fileExtension(name).toUpperCase()}{message.meta?.size ? ` · ${formatBytes(message.meta.size, locale)}` : ""}</span>
      </span>
      {busy ? <LoaderCircle className="size-5 animate-spin" /> : <Download className="size-5" />}
    </button>
  );
}
