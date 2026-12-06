import { createFileRoute } from "@tanstack/react-router";
import { useEffect, useState } from "react";
import { z } from "zod";
import { ProjectionCanvas } from "@/components/projection/ProjectionCanvas";
import { openProjectionChannel, type ProjectionFrame } from "@/lib/projection-sync";
import { DEFAULT_PROJECTION_SETTINGS } from "@/lib/projection";
import { readRemoteProjection } from "@/lib/projection-remote";
import { useI18n } from "@/i18n/I18nProvider";
import type { TranslationKey } from "@/i18n/locales";

export const Route = createFileRoute("/projection_/live")({
  staticData: { sitemap: false },
  validateSearch: z.object({ session: z.string().optional(), remote: z.string().optional() }),
  head: () => ({ meta: [
    { title: "Diffusion — Projection Bible Light" },
    { name: "description", content: "Écran public de Projection Bible Light : versets bibliques et arrière-plan, sans commandes." },
    { property: "og:title", content: "Diffusion — Projection Bible Light" },
    { property: "og:description", content: "Affichage biblique dédié au vidéoprojecteur, piloté depuis la régie Bible Light." },
    { property: "og:type", content: "website" },
    { name: "twitter:card", content: "summary_large_image" },
    { name: "robots", content: "noindex,nofollow" },
  ] }),
  component: ProjectionOutput,
});
function ProjectionOutput() {
  const { session, remote } = Route.useSearch();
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
  return <div onDoubleClick={fullscreen} className={`fixed inset-0 cursor-none [&_*]:cursor-none ${frame.settings.bgId === "transparent" ? "projection-output-transparent" : ""}`}>
    <ProjectionCanvas frame={frame} />
    {remote && status && <p role="status" className="absolute inset-x-4 bottom-4 z-20 bg-background p-2 text-center text-sm text-foreground">{t(status)}</p>}
  </div>;
}
