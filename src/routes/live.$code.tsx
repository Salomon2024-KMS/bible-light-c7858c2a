import { createFileRoute, Link } from "@tanstack/react-router";
import { useEffect, useState } from "react";
import { LoaderCircle, LogIn } from "lucide-react";
import { Button } from "@/components/ui/button";
import { useI18n } from "@/i18n/I18nProvider";
import { useAuth } from "@/hooks/useAuth";
import { supabase } from "@/integrations/supabase/client";

export const Route = createFileRoute("/live/$code")({
  staticData: { sitemap: false },
  head: () => ({ meta: [
    { title: "Rejoindre un live — Bible Light" },
    { name: "description", content: "Rejoignez un culte diffusé en direct sur Bible Light." },
    { name: "robots", content: "noindex" },
    { property: "og:title", content: "Rejoindre un live — Bible Light" },
    { property: "og:description", content: "Culte en direct sur Bible Light." },
    { property: "og:type", content: "website" },
    { name: "twitter:card", content: "summary" },
  ] }),
  component: JoinLive,
});

function JoinLive() {
  const { t } = useI18n();
  const { code } = Route.useParams();
  const { user, ready } = useAuth();
  const [state, setState] = useState<"joining" | "joined" | "missing">("joining");
  useEffect(() => {
    if (!user) return;
    void supabase.rpc("join_live_by_code", { p_code: code, p_name: user.email ?? "" })
      .then(({ data, error }) => setState(!error && data ? "joined" : "missing"));
  }, [user, code]);
  return (
    <div className="mx-auto max-w-md px-4 pb-28 pt-10 text-center">
      <h1 className="font-display text-2xl font-semibold">{t("live.join")}</h1>
      <p className="mt-2 font-semibold tracking-wider">{code.toUpperCase()}</p>
      {ready && !user ? (
        <Button asChild className="mt-6">
          <Link to="/auth" search={{ redirect: `/live/${code}` }}><LogIn />{t("projection.remoteSignIn")}</Link>
        </Button>
      ) : state === "joining" ? (
        <LoaderCircle className="mx-auto mt-6 animate-spin" />
      ) : (
        <p className="mt-6" role="status">{t(state === "joined" ? "live.joined" : "live.notFound")}</p>
      )}
    </div>
  );
}
