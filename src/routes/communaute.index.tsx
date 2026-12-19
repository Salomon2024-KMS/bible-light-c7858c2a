import { createFileRoute, Link, useNavigate } from "@tanstack/react-router";
import { useQuery, useQueryClient } from "@tanstack/react-query";
import { useState } from "react";
import { LoaderCircle, LogIn, Mic, Plus, Radio, Trophy } from "lucide-react";
import { AppScreen } from "@/components/layout/AppScreen";
import { CommunityForm, type CommunityFormValues } from "@/components/community/CommunityForm";
import { UserAvatar } from "@/components/profile/UserAvatar";
import { Button } from "@/components/ui/button";
import { useI18n } from "@/i18n/I18nProvider";
import { useAuth } from "@/hooks/useAuth";
import { supabase } from "@/integrations/supabase/client";
import { listMyCommunities, previewKey, userAvatar, type CommunitySummary } from "@/lib/community";
import { liveDisplayName } from "@/lib/live-chat";

const TITLE = "Communauté — Bible Light";
const DESC = "Créez votre communauté, invitez par lien, discutez, lancez une discussion vocale ou un culte en direct.";

export const Route = createFileRoute("/communaute/")({
  staticData: { sitemap: true },
  head: () => ({ meta: [
    { title: TITLE },
    { name: "description", content: DESC },
    { property: "og:title", content: TITLE },
    { property: "og:description", content: DESC },
    { property: "og:type", content: "website" },
    { name: "twitter:card", content: "summary" },
  ] }),
  component: CommunityHub,
});

function CommunityHub() {
  const { t } = useI18n();
  const previewText = (last: NonNullable<CommunitySummary["last"]>) => {
    const key = previewKey(last.kind);
    return key ? [t(key), last.body].filter(Boolean).join(" · ") : last.body;
  };
  const { user, ready } = useAuth();
  const navigate = useNavigate();
  const qc = useQueryClient();
  const [creating, setCreating] = useState(false);
  const list = useQuery({ queryKey: ["my-communities", user?.id], enabled: Boolean(user), refetchInterval: 10000, queryFn: listMyCommunities });

  const create = async (values: CommunityFormValues) => {
    const { data, error } = await supabase.rpc("create_community", {
      p_name: values.name, p_description: values.description, p_avatar: values.avatar ?? "",
      p_user_name: liveDisplayName(user), p_user_avatar: userAvatar(user),
      ...(values.photo ? { p_photo: values.photo } : {}),
    });
    const made = data as { id?: string } | null;
    if (error || !made?.id) throw error ?? new Error("create");
    void qc.invalidateQueries({ queryKey: ["my-communities"] });
    void navigate({ to: "/communaute/$id", params: { id: made.id } });
  };

  return (
    <AppScreen title={t("community.title")} subtitle={t("community.subtitle")}
      action={user ? <Button size="sm" onClick={() => setCreating(true)}><Plus />{t("community.createShort")}</Button> : undefined}>
      {!ready ? <LoaderCircle className="mx-auto animate-spin" /> : !user ? (
        <div className="text-center">
          <p className="text-muted-foreground">{t("community.signIn")}</p>
          <Button asChild className="mt-4"><Link to="/auth" search={{ redirect: "/communaute" }}><LogIn />{t("common.signin")}</Link></Button>
        </div>
      ) : list.isLoading ? <LoaderCircle className="mx-auto animate-spin" /> : !list.data?.length ? (
        <div className="rounded-xl border border-border bg-card p-5 text-center">
          <p className="text-sm text-muted-foreground" role="status">{t("community.none")}</p>
          <Button className="mt-4" onClick={() => setCreating(true)}><Plus />{t("community.create")}</Button>
        </div>
      ) : (
        <ul className="grid gap-2">
          {list.data.map((c) => (
            <li key={c.id}>
              <Link to="/communaute/$id" params={{ id: c.id }}
                className="grid grid-cols-[auto_minmax(0,1fr)_auto] items-center gap-3 rounded-xl border border-border bg-card p-3 transition-colors hover:border-primary focus-visible:outline-2 focus-visible:outline-primary">
                <UserAvatar src={c.avatar} name={c.name} size="md" />
                <span className="min-w-0">
                  <span className="block truncate font-semibold">{c.name}</span>
                  <span className="block truncate text-sm text-muted-foreground">
                    {c.last ? `${c.last.display_name} : ${previewText(c.last)}` : t("community.members").replace("{n}", String(c.members))}
                  </span>
                </span>
                {c.session && (
                  <span className="flex shrink-0 items-center gap-1 rounded-full bg-live px-2 py-1 text-xs font-bold text-live-foreground">
                    {c.session.kind === "voice" ? <Mic className="size-3.5" /> : <Radio className="size-3.5" />}{c.session.people}
                  </span>
                )}
              </Link>
            </li>
          ))}
        </ul>
      )}
      <Link to="/classement" className="grid grid-cols-[auto_minmax(0,1fr)] items-center gap-3 rounded-xl border border-border bg-card p-3 text-sm font-medium transition-colors hover:border-primary focus-visible:outline-2 focus-visible:outline-primary">
        <Trophy className="size-5 text-gold" /><span className="min-w-0 truncate">{t("community.ranking")}</span>
      </Link>
      <CommunityForm open={creating} onOpenChange={setCreating} title={t("community.create")} onSubmit={create} />
    </AppScreen>
  );
}
