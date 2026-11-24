import { createFileRoute, Link, useNavigate } from "@tanstack/react-router";
import { useQuery, useQueryClient } from "@tanstack/react-query";
import { MessageSquarePlus, Trash2, ScrollText } from "lucide-react";
import { toast } from "sonner";
import { AppScreen } from "@/components/layout/AppScreen";
import { useI18n } from "@/i18n/I18nProvider";
import { SUGGESTIONS, createThread } from "@/lib/ai-threads";
import { useAuth } from "@/hooks/useAuth";
import { supabase } from "@/integrations/supabase/client";

export const Route = createFileRoute("/ia")({
  staticData: { sitemap: true },
  head: () => ({
    meta: [
      { title: "Assistant IA biblique — Bible Light" },
      { name: "description", content: "Posez vos questions : l'assistant cherche dans les textes bibliques, le lexique Strong et les commentaires, puis répond avec ses sources." },
      { property: "og:title", content: "Assistant IA biblique — Bible Light" },
      { property: "og:description", content: "Des réponses sourcées qui distinguent texte biblique, données linguistiques et interprétation." },
      { property: "og:type", content: "website" },
      { name: "twitter:card", content: "summary" },
    ],
  }),
  component: AiPage,
});

function AiPage() {
  const { t } = useI18n();
  const { user, ready } = useAuth();
  const navigate = useNavigate();
  const qc = useQueryClient();
  const threads = useQuery({
    queryKey: ["ai-threads", user?.id],
    enabled: !!user,
    queryFn: async () => {
      const { data, error } = await supabase.from("ai_threads").select("id,title,updated_at").order("updated_at", { ascending: false });
      if (error) throw error;
      return data;
    },
  });

  const start = async (q?: string) => {
    try {
      const id = await createThread();
      navigate({ to: "/ia/$threadId", params: { threadId: id }, search: q ? { q } : {} });
    } catch (e) {
      toast.error((e as Error).message);
    }
  };

  const remove = async (id: string) => {
    const { error } = await supabase.from("ai_threads").delete().eq("id", id);
    if (error) toast.error(error.message);
    qc.invalidateQueries({ queryKey: ["ai-threads"] });
  };

  if (ready && !user) {
    return (
      <AppScreen title={t("ai.title")} subtitle={t("ai.subtitle")}>
        <div className="card-premium p-5 text-sm">
          <p className="mb-4 text-muted-foreground">{t("ai.signin")}</p>
          <Link to="/auth" className="inline-flex rounded-full bg-primary px-4 py-2 text-primary-foreground">{t("auth.signin")}</Link>
        </div>
      </AppScreen>
    );
  }

  return (
    <AppScreen title={t("ai.title")} subtitle={t("ai.subtitle")}>
      <button onClick={() => start()} className="flex w-full items-center justify-center gap-2 rounded-2xl bg-primary px-4 py-3 font-medium text-primary-foreground">
        <MessageSquarePlus className="h-5 w-5" /> {t("ai.new")}
      </button>

      <section>
        <h2 className="mb-2 text-xs font-semibold uppercase tracking-widest text-muted-foreground">{t("ai.suggestions")}</h2>
        <div className="flex flex-wrap gap-2">
          {SUGGESTIONS.map((k) => (
            <button key={k} onClick={() => start(t(k))} className="rounded-full border border-border bg-card px-3 py-1.5 text-sm hover:border-gold">
              {t(k)}
            </button>
          ))}
        </div>
      </section>

      <section>
        <h2 className="mb-2 text-xs font-semibold uppercase tracking-widest text-muted-foreground">{t("ai.threads")}</h2>
        {threads.data?.length ? (
          <ul className="card-premium divide-y divide-border">
            {threads.data.map((th) => (
              <li key={th.id} className="flex items-center gap-2 px-4 py-3">
                <Link to="/ia/$threadId" params={{ threadId: th.id }} className="flex min-w-0 flex-1 items-center gap-3">
                  <ScrollText className="h-4 w-4 shrink-0 text-gold" />
                  <span className="truncate">{th.title || t("ai.untitled")}</span>
                </Link>
                <button onClick={() => remove(th.id)} aria-label={t("ai.delete")} className="rounded-full p-2 text-muted-foreground hover:bg-accent">
                  <Trash2 className="h-4 w-4" />
                </button>
              </li>
            ))}
          </ul>
        ) : (
          <p className="text-sm text-muted-foreground">{threads.isLoading ? t("common.loading") : t("ai.empty_threads")}</p>
        )}
      </section>
    </AppScreen>
  );
}
