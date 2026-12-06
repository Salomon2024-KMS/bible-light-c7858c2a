import { createFileRoute } from "@tanstack/react-router";
import { z } from "zod";
import { ProjectionViewer } from "@/components/projection/ProjectionViewer";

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
  return <ProjectionViewer {...Route.useSearch()} />;
}
