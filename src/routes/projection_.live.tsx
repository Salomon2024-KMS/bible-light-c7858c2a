import { createFileRoute } from "@tanstack/react-router";
import { useEffect, useState } from "react";
import { z } from "zod";
import { ProjectionCanvas } from "@/components/projection/ProjectionCanvas";
import { openProjectionChannel, type ProjectionFrame } from "@/lib/projection-sync";
import { DEFAULT_PROJECTION_SETTINGS } from "@/lib/projection";

export const Route = createFileRoute("/projection_/live")({
  staticData: { sitemap: false },
  validateSearch: z.object({ session: z.string().uuid().optional() }),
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
  const { session } = Route.useSearch();
  const [frame, setFrame] = useState<ProjectionFrame>({
    text: "", secondText: "", reference: "", translation: "", secondTranslation: "",
    blackout: true, clearText: false, settings: DEFAULT_PROJECTION_SETTINGS,
  });
  useEffect(() => {
    if (!session) return;
    const channel = openProjectionChannel(session, (message) => {
      if (message.type === "frame") setFrame(message.frame);
    });
    channel.send({ type: "ready" });
    const timer = window.setInterval(() => channel.send({ type: "ping" }), 2000);
    return () => { window.clearInterval(timer); channel.close(); };
  }, [session]);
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
  return <div onDoubleClick={fullscreen} className={`fixed inset-0 cursor-none [&_*]:cursor-none ${frame.settings.bgId === "transparent" ? "projection-output-transparent" : ""}`}><ProjectionCanvas frame={frame} /></div>;
}
