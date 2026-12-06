import { createFileRoute } from "@tanstack/react-router";
import { z } from "zod";
import { ProjectionViewer } from "@/components/projection/ProjectionViewer";

export const Route = createFileRoute("/projection_/watch")({
  staticData: { sitemap: false },
  validateSearch: z.object({ remote: z.string().optional() }),
  head: () => ({ meta: [
    { title: "Suivre un direct — Projection Bible Light" },
    { name: "description", content: "Suivez les versets d’un direct dans Bible Light, sans compte et sans quitter l’application." },
    { property: "og:title", content: "Suivre un direct — Projection Bible Light" },
    { property: "og:description", content: "Réception des versets bibliques en direct dans l’application Bible Light." },
    { property: "og:type", content: "website" },
    { name: "twitter:card", content: "summary_large_image" },
    { name: "robots", content: "noindex,nofollow" },
  ] }),
  component: () => <ProjectionViewer {...Route.useSearch()} receiver />,
});