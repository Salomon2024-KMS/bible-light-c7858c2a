import { createFileRoute, Link, useNavigate } from "@tanstack/react-router";
import { useQuery } from "@tanstack/react-query";
import { useEffect, useRef, useState } from "react";
import { LoaderCircle, LogIn } from "lucide-react";
import { UserAvatar } from "@/components/profile/UserAvatar";
import { Button } from "@/components/ui/button";
import { useI18n } from "@/i18n/I18nProvider";
import { useAuth } from "@/hooks/useAuth";
import { supabase } from "@/integrations/supabase/client";
import { userAvatar, type InvitePreview } from "@/lib/community";
import { liveDisplayName } from "@/lib/live-chat";

export const Route = createFileRoute("/communaute/rejoindre/$code")({
  staticData: { sitemap: false },
  head: () => ({ meta: [
    { title: "Invitation à une communauté — Bible Light" },
    { name: "description", content: "Rejoignez une communauté Bible Light en un clic : discussion, appels vocaux et cultes en direct." },
    { name: "robots", content: "noindex" },
    { property: "og:title", content: "Invitation à une communauté — Bible Light" },
    { property: "og:description", content: "Rejoignez une communauté Bible Light en un clic." },
    { property: "og:type", content: "website" },
    { name: "twitter:card", content: "summary" },
  ] }),
  component: JoinCommunity,
});

function JoinCommunity() {
  const { t } = useI18n();
  const { code } = Route.useParams();
  const { user, ready } = useAuth();
  const navigate = useNavigate();
  const [failed, setFailed] = useState(false);
  const joining = useRef(false);
  const preview = useQuery({
    queryKey: ["community-invite", code],
    queryFn: async () => {
      const { data, error } = await supabase.rpc("community_invite", { p_code: code });
      if (error) throw error;
      return data as unknown as InvitePreview | null;
    },
  });
  const found = preview.data;

  // Opening the link is the whole gesture: a signed-in person becomes a member at once.
  useEffect(() => {
    if (!user || !found || joining.current) return;
    joining.current = true;
    void supabase.rpc("join_community", { p_code: code, p_name: liveDisplayName(user), p_avatar: userAvatar(user) }).then(({ data, error }) => {
      if (error || !data) { setFailed(true); return; }
      void navigate({ to: "/communaute/$id", params: { id: data as string }, replace: true });
    });
  }, [user, found, code, navigate]);

  const invalid = failed || preview.isError || (preview.isFetched && !found);
  return (
    <div className="mx-auto max-w-md px-4 pb-28 pt-10 text-center">
      <p className="text-sm font-semibold uppercase tracking-widest text-muted-foreground">{t("community.joinTitle")}</p>
      {invalid ? (
        <div className="mt-6 space-y-4">
          <p role="status">{t("community.joinInvalid")}</p>
          <Button asChild><Link to="/communaute">{t("community.back")}</Link></Button>
        </div>
      ) : !found ? <LoaderCircle className="mx-auto mt-6 animate-spin" /> : (
        <div className="mt-6 flex flex-col items-center gap-3">
          <UserAvatar src={found.avatar} name={found.name} size="lg" />
          <h1 className="font-display text-2xl font-semibold">{found.name}</h1>
          <p className="text-sm text-muted-foreground">{t("community.members").replace("{n}", String(found.members))}</p>
          {found.description && <p className="text-sm">{found.description}</p>}
          {ready && !user ? (
            <>
              <p className="mt-2 text-muted-foreground">{t("community.joinSignIn")}</p>
              <Button asChild><Link to="/auth" search={{ redirect: `/communaute/rejoindre/${code}` }}><LogIn />{t("community.joinButton")}</Link></Button>
            </>
          ) : <LoaderCircle className="mt-2 animate-spin" />}
        </div>
      )}
    </div>
  );
}
