import { useState } from "react";
import { createFileRoute } from "@tanstack/react-router";
import { useQuery } from "@tanstack/react-query";
import { FileText } from "lucide-react";
import { AppScreen } from "@/components/layout/AppScreen";
import { PageLoader } from "@/components/layout/PageLoader";
import { useI18n } from "@/i18n/I18nProvider";
import { supabase } from "@/integrations/supabase/client";

export const Route = createFileRoute("/documents")({
  staticData: { sitemap: true },
  head: () => ({
    meta: [
      { title: "Documents et ressources — Bible Light" },
      { name: "description", content: "Documents d'étude biblique publiés par l'équipe Bible Light." },
      { property: "og:title", content: "Documents et ressources — Bible Light" },
      { property: "og:description", content: "Ressources d'étude publiées par l'équipe Bible Light." },
      { property: "og:type", content: "website" },
      { name: "twitter:card", content: "summary" },
    ],
  }),
  component: DocsPage,
});

function DocsPage() {
  const { t, locale } = useI18n();
  const [open, setOpen] = useState<string | null>(null);
  const q = useQuery({
    queryKey: ["public-docs"],
    queryFn: async () => {
      const { data, error } = await supabase.from("documents").select("id, title, content, source, license, updated_at").eq("status", "published").eq("kind", "document").order("updated_at", { ascending: false });
      if (error) throw error;
      return data;
    },
  });
  return (
    <AppScreen title={t("docs.title")} subtitle={t("docs.sub")}>
      {q.isLoading ? <PageLoader /> : null}
      {q.data && !q.data.length ? <p className="card-premium p-5 text-sm text-muted-foreground">{t("docs.empty")}</p> : null}
      <div className="space-y-3">
        {(q.data ?? []).map((d) => (
          <article key={d.id} className="card-premium p-4">
            <button className="flex w-full items-start gap-2 text-left" onClick={() => setOpen(open === d.id ? null : d.id)} aria-expanded={open === d.id}>
              <FileText className="mt-0.5 h-4 w-4 shrink-0 text-gold" />
              <span className="min-w-0"><span className="block font-semibold">{d.title}</span><span className="text-[11px] text-muted-foreground">{new Date(d.updated_at).toLocaleDateString(locale)}{d.source ? ` · ${d.source}` : ""}</span></span>
            </button>
            {open === d.id ? (
              <div className="mt-3 space-y-2">
                <p className="whitespace-pre-wrap font-serif text-[15px] leading-relaxed">{d.content}</p>
                {d.license ? <p className="text-[11px] text-muted-foreground">{d.license}</p> : null}
              </div>
            ) : null}
          </article>
        ))}
      </div>
    </AppScreen>
  );
}
