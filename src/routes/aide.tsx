import { useState } from "react";
import { createFileRoute, Link } from "@tanstack/react-router";
import { useMutation, useQuery, useQueryClient } from "@tanstack/react-query";
import { toast } from "sonner";
import { AppScreen } from "@/components/layout/AppScreen";
import { useAuth } from "@/hooks/useAuth";
import { useI18n } from "@/i18n/I18nProvider";
import { supabase } from "@/integrations/supabase/client";

export const Route = createFileRoute("/aide")({
  staticData: { sitemap: false },
  ssr: false,
  head: () => ({
    meta: [
      { title: "Poser une question — Bible Light" },
      { name: "description", content: "Écrivez à l'équipe Bible Light et suivez ses réponses." },
      { property: "og:title", content: "Poser une question — Bible Light" },
      { property: "og:description", content: "Contactez l'équipe Bible Light." },
      { property: "og:type", content: "website" },
      { name: "twitter:card", content: "summary" },
    ],
  }),
  component: HelpPage,
});

const field = "w-full rounded-xl border border-border bg-background px-3 py-2 text-sm outline-none focus:border-gold";

function HelpPage() {
  const { t, locale } = useI18n();
  const { user, ready } = useAuth();
  const qc = useQueryClient();
  const [subject, setSubject] = useState("");
  const [message, setMessage] = useState("");
  const mine = useQuery({
    queryKey: ["my-questions", user?.id],
    enabled: !!user,
    queryFn: async () => {
      const { data, error } = await supabase.from("support_questions").select("*").eq("user_id", user!.id).order("created_at", { ascending: false });
      if (error) throw error;
      return data;
    },
  });
  const send = useMutation({
    mutationFn: async () => {
      const { error } = await supabase.from("support_questions").insert({ subject: subject.trim().slice(0, 200), message: message.trim().slice(0, 4000), email: user?.email ?? "" });
      if (error) throw error;
    },
    onSuccess: () => { toast.success(t("help.sent")); setSubject(""); setMessage(""); void qc.invalidateQueries({ queryKey: ["my-questions"] }); },
    onError: (e) => toast.error((e as Error).message),
  });

  return (
    <AppScreen title={t("help.title")} subtitle={t("help.sub")}>
      {!ready ? null : !user ? (
        <Link to="/auth" className="card-premium block p-5 text-sm font-semibold">{t("help.signin")} →</Link>
      ) : (
        <div className="space-y-4">
          <form className="card-premium space-y-2 p-4" onSubmit={(e) => { e.preventDefault(); send.mutate(); }}>
            <input className={field} required maxLength={200} placeholder={t("help.subject")} value={subject} onChange={(e) => setSubject(e.target.value)} />
            <textarea className={field} required rows={4} maxLength={4000} placeholder={t("help.message")} value={message} onChange={(e) => setMessage(e.target.value)} />
            <button disabled={send.isPending} className="rounded-full bg-primary px-4 py-2 text-sm font-semibold text-primary-foreground disabled:opacity-50">{t("help.send")}</button>
          </form>
          <h2 className="text-xs font-semibold uppercase tracking-[0.16em] text-muted-foreground">{t("help.mine")}</h2>
          {!mine.data?.length ? <p className="text-sm text-muted-foreground">{t("adm.empty")}</p> : null}
          {(mine.data ?? []).map((q) => (
            <div key={q.id} className="card-premium space-y-2 p-4">
              <p className="font-semibold">{q.subject}</p>
              <p className="text-[11px] text-muted-foreground">{new Date(q.created_at).toLocaleString(locale)}</p>
              <p className="whitespace-pre-wrap text-sm">{q.message}</p>
              {q.reply ? (
                <div className="rounded-xl bg-secondary p-3 text-sm"><p className="mb-1 text-xs font-semibold text-gold">{t("help.reply")}</p><p className="whitespace-pre-wrap">{q.reply}</p></div>
              ) : <p className="text-xs text-muted-foreground">{t("help.waiting")}</p>}
            </div>
          ))}
        </div>
      )}
    </AppScreen>
  );
}
