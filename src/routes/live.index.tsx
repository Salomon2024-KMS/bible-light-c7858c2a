import { createFileRoute, Link, useNavigate } from "@tanstack/react-router";
import { useQuery, useQueryClient } from "@tanstack/react-query";
import { useState } from "react";
import { LoaderCircle, LogIn, Radio } from "lucide-react";
import { Button } from "@/components/ui/button";
import { Input } from "@/components/ui/input";
import { useI18n } from "@/i18n/I18nProvider";
import { useAuth } from "@/hooks/useAuth";
import { supabase } from "@/integrations/supabase/client";
import { liveDisplayName } from "@/lib/live-chat";

export const Route = createFileRoute("/live/")({
  staticData: { sitemap: false },
  head: () => ({ meta: [
    { title: "Trouver un live — Bible Light" },
    { name: "description", content: "Rejoignez un culte en direct avec un code ou demandez l’accès à un live en cours." },
    { name: "robots", content: "noindex" },
    { property: "og:title", content: "Trouver un live — Bible Light" },
    { property: "og:description", content: "Cultes en direct sur Bible Light." },
  ] }),
  component: FindLive,
});

function FindLive() {
  const { t } = useI18n();
  const { user, ready } = useAuth();
  const navigate = useNavigate();
  const qc = useQueryClient();
  const [code, setCode] = useState("");
  const [busyId, setBusyId] = useState("");
  const lives = useQuery({
    queryKey: ["open-lives", user?.id],
    enabled: Boolean(user),
    refetchInterval: 10000,
    queryFn: async () => {
      const { data, error } = await supabase.rpc("list_open_lives");
      if (error) throw error;
      return data ?? [];
    },
  });
  const request = async (id: string) => {
    setBusyId(id);
    await supabase.rpc("request_live_access", { p_room: id, p_name: liveDisplayName(user) });
    setBusyId("");
    void qc.invalidateQueries({ queryKey: ["open-lives"] });
  };
  const enter = async (id: string) => {
    const { data } = await supabase.from("live_rooms").select("code").eq("id", id).maybeSingle();
    if (data?.code) void navigate({ to: "/live/$code", params: { code: data.code } });
  };

  return (
    <div className="mx-auto max-w-md px-4 pb-28 pt-10">
      <h1 className="font-display text-2xl font-semibold">{t("live.find")}</h1>
      {ready && !user ? (
        <div className="mt-6 text-center">
          <p className="text-muted-foreground">{t("live.findSignIn")}</p>
          <Button asChild className="mt-4"><Link to="/auth" search={{ redirect: "/live" }}><LogIn />{t("projection.remoteSignIn")}</Link></Button>
        </div>
      ) : (
        <>
          <form className="mt-6 grid gap-2 rounded-xl border border-border bg-card p-4" onSubmit={(e) => { e.preventDefault(); const c = code.trim().toUpperCase(); if (c) void navigate({ to: "/live/$code", params: { code: c } }); }}>
            <label htmlFor="live-code" className="text-sm font-semibold">{t("live.codeEnter")}</label>
            <div className="grid grid-cols-[minmax(0,1fr)_auto] gap-2">
              <Input id="live-code" value={code} maxLength={20} onChange={(e) => setCode(e.target.value)} placeholder={t("live.codePlaceholder")} />
              <Button type="submit" disabled={!code.trim()}>{t("live.codeJoin")}</Button>
            </div>
          </form>
          <h2 className="mt-8 font-semibold">{t("live.openLives")}</h2>
          {lives.isLoading ? <LoaderCircle className="mx-auto mt-4 animate-spin" /> : !lives.data?.length ? (
            <p className="mt-3 text-sm text-muted-foreground" role="status">{t("live.noOpenLives")}</p>
          ) : (
            <ul className="mt-3 grid gap-2">
              {lives.data.map((live) => (
                <li key={live.id} className="grid grid-cols-[minmax(0,1fr)_auto] items-center gap-3 rounded-xl border border-border bg-card p-3">
                  <span className="flex min-w-0 items-center gap-2"><Radio className="size-4 shrink-0 text-live" /><span className="truncate font-medium">{live.title}</span></span>
                  {live.my_status === "approved" ? <Button size="sm" onClick={() => void enter(live.id)}>{t("live.enter")}</Button>
                    : live.my_status === "pending" ? <span className="max-w-40 text-right text-xs text-muted-foreground">{t("live.pending")}</span>
                    : live.my_status === "denied" ? <span className="text-xs text-destructive">{t("live.denied")}</span>
                    : <Button size="sm" variant="outline" disabled={busyId === live.id} onClick={() => void request(live.id)}>{t("live.requestAccess")}</Button>}
                </li>
              ))}
            </ul>
          )}
        </>
      )}
    </div>
  );
}
