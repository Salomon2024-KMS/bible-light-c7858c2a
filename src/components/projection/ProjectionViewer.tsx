import { Link } from "@tanstack/react-router";
import { useEffect, useState } from "react";
import { LogOut } from "lucide-react";
import { Button } from "@/components/ui/button";
import { ProjectionCanvas } from "@/components/projection/ProjectionCanvas";
import { openProjectionChannel, type ProjectionFrame } from "@/lib/projection-sync";
import { DEFAULT_PROJECTION_SETTINGS } from "@/lib/projection";
import { readRemoteProjection } from "@/lib/projection-remote";
import { useI18n } from "@/i18n/I18nProvider";
import type { TranslationKey } from "@/i18n/locales";

export function ProjectionViewer({ session, remote, receiver = false }: { session?: string | undefined; remote?: string | undefined; receiver?: boolean }) {
  const { t } = useI18n();
  const [status, setStatus] = useState<TranslationKey | null>(null);
  const [frame, setFrame] = useState<ProjectionFrame>({
    text: "", secondText: "", reference: "", translation: "", secondTranslation: "",
    blackout: true, clearText: false, settings: DEFAULT_PROJECTION_SETTINGS,
  });
  useEffect(() => {
    if (!session || remote) return;
    const channel = openProjectionChannel(session, (message) => {
      if (message.type === "frame") setFrame(message.frame);
    });
    channel.send({ type: "ready" });
    const timer = window.setInterval(() => channel.send({ type: "ping" }), 2000);
    return () => { window.clearInterval(timer); channel.close(); };
  }, [session, remote]);
  useEffect(() => {
    if (!remote) return;
    let closed = false;
    let timer: ReturnType<typeof setTimeout> | undefined;
    let revision = -1;
    let controller: AbortController | undefined;
    setStatus("projection.remoteLoading");
    setFrame({ text: "", secondText: "", reference: "", translation: "", secondTranslation: "", blackout: true, clearText: false, settings: DEFAULT_PROJECTION_SETTINGS });
    const poll = async () => {
      controller = new AbortController();
      const timeout = setTimeout(() => controller?.abort(), 8000);
      let delay = 1000;
      let terminal = false;
      try {
        const result = await readRemoteProjection(remote, controller.signal);
        if (closed) return;
        if (!result || result.status === "ended") {
          setStatus(result ? "projection.remoteEnded" : "projection.remoteMissing");
          setFrame((previous) => ({ ...previous, blackout: true }));
          terminal = true;
        } else {
          if (revision !== result.revision) { setFrame(result.frame); revision = result.revision; }
          setStatus(Date.now() - Date.parse(result.updatedAt) > 45000 ? "projection.remoteWaiting" : null);
        }
      } catch { if (!closed) setStatus("projection.remoteRetry"); delay = 5000; }
      finally { clearTimeout(timeout); }
      if (!closed && !terminal) timer = setTimeout(() => { void poll(); }, delay);
    };
    void poll();
    return () => { closed = true; controller?.abort(); clearTimeout(timer); };
  }, [remote]);
  const fullscreen = () => {
    if (!document.fullscreenElement) void document.documentElement.requestFullscreen?.().catch(() => {});
  };
  useEffect(() => {
    const onKey = (event: KeyboardEvent) => {
      if (event.key.toLowerCase() === "f") fullscreen();
    };
    window.addEventListener("keydown", onKey);
    return () => window.removeEventListener("keydown", onKey);
  }, []);
  return <div onDoubleClick={fullscreen} className={`fixed inset-0 ${receiver ? "" : "cursor-none [&_*]:cursor-none"} ${frame.settings.bgId === "transparent" ? "projection-output-transparent" : ""}`}>
    <div className={receiver ? "h-full w-full pt-14" : "h-full w-full"}><ProjectionCanvas frame={frame} /></div>
    {receiver && <header className="absolute inset-x-0 top-0 z-30 flex h-14 items-center justify-between gap-3 bg-background px-4 text-foreground"><span className="truncate text-sm font-semibold">{t("projection.remoteLive")}</span><Button asChild size="sm" variant="ghost"><Link to="/projection"><LogOut />{t("projection.remoteLeave")}</Link></Button></header>}
    {remote && status && <p role="status" className="absolute inset-x-4 bottom-4 z-20 bg-background p-2 text-center text-sm text-foreground">{t(status)}</p>}
  </div>;
}
