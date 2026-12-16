import { createFileRoute, Link, useNavigate } from "@tanstack/react-router";
import { useQuery } from "@tanstack/react-query";
import { useState } from "react";
import { LoaderCircle, LogIn, Phone, Users } from "lucide-react";
import { Button } from "@/components/ui/button";
import { Input } from "@/components/ui/input";
import { Switch } from "@/components/ui/switch";
import { useI18n } from "@/i18n/I18nProvider";
import { useAuth } from "@/hooks/useAuth";
import { supabase } from "@/integrations/supabase/client";

export const Route = createFileRoute("/appels/")({
  staticData: { sitemap: false },
  head: () => ({ meta: [
    { title: "Appels & Réunions — Bible Light" },
    { name: "description", content: "Créez ou rejoignez une réunion vocale de groupe : prière, partage et prise de parole ordonnée." },
    { name: "robots", content: "noindex" },
    { property: "og:title", content: "Appels & Réunions — Bible Light" },
    { property: "og:description", content: "Réunions vocales de groupe sur Bible Light." },
    { property: "og:type", content: "website" },
    { name: "twitter:card", content: "summary" },
  ] }),
  component: CallsHome,
});

function CallsHome() {
  const { t } = useI18n();
  const { user, ready } = useAuth();
  const navigate = useNavigate();
  const [title, setTitle] = useState("");
  const [listed, setListed] = useState(true);
  const [code, setCode] = useState("");
  const [busy, setBusy] = useState(false);
  const calls = useQuery({
    queryKey: ["open-calls", user?.id],
    enabled: Boolean(user),
    refetchInterval: 10000,
    queryFn: async () => {
      const { data, error } = await supabase.rpc("list_open_calls");
      if (error) throw error;
      return data ?? [];
    },
  });
  const create = async () => {
    setBusy(true);
    const { data } = await supabase.rpc("create_call_room", { p_title: title.trim(), p_listed: listed });
    setBusy(false);
    const made = data as { code?: string } | null;
    if (made?.code) void navigate({ to: "/appels/$code", params: { code: made.code } });
  };

  return (
    <div className="mx-auto max-w-md px-4 pb-28 pt-10">
      <h1 className="font-display text-2xl font-semibold">{t("call.title")}</h1>
      <p className="mt-1 text-sm text-muted-foreground">{t("call.subtitle")}</p>
      {!ready ? <LoaderCircle className="mx-auto mt-8 animate-spin" /> : !user ? (
        <div className="mt-6 text-center">
          <p className="text-muted-foreground">{t("call.signIn")}</p>
          <Button asChild className="mt-4"><Link to="/auth" search={{ redirect: "/appels" }}><LogIn />{t("projection.remoteSignIn")}</Link></Button>
        </div>
      ) : (
        <>
          <form className="mt-6 grid gap-3 rounded-xl border border-border bg-card p-4" onSubmit={(e) => { e.preventDefault(); if (title.trim() && !busy) void create(); }}>
            <label htmlFor="call-name" className="text-sm font-semibold">{t("call.create")}</label>
            <Input id="call-name" value={title} maxLength={80} onChange={(e) => setTitle(e.target.value)} placeholder={t("call.namePlaceholder")} aria-label={t("call.name")} />
            <label className="flex items-center justify-between gap-3 text-sm">
              <span className="min-w-0">{t("call.listed")}</span>
              <Switch checked={listed} onCheckedChange={setListed} />
            </label>
            <Button type="submit" disabled={!title.trim() || busy}><Phone />{t("call.start")}</Button>
          </form>
          <form className="mt-4 grid gap-2 rounded-xl border border-border bg-card p-4" onSubmit={(e) => { e.preventDefault(); const c = code.trim().toUpperCase(); if (c) void navigate({ to: "/appels/$code", params: { code: c } }); }}>
            <label htmlFor="call-code" className="text-sm font-semibold">{t("call.codeEnter")}</label>
            <div className="grid grid-cols-[minmax(0,1fr)_auto] gap-2">
              <Input id="call-code" value={code} maxLength={12} onChange={(e) => setCode(e.target.value)} placeholder={t("call.codePlaceholder")} />
              <Button type="submit" variant="outline" disabled={!code.trim()}>{t("call.join")}</Button>
            </div>
          </form>
          <h2 className="mt-8 font-semibold">{t("call.open")}</h2>
          {calls.isLoading ? <LoaderCircle className="mx-auto mt-4 animate-spin" /> : !calls.data?.length ? (
            <p className="mt-3 text-sm text-muted-foreground" role="status">{t("call.none")}</p>
          ) : (
            <ul className="mt-3 grid gap-2">
              {calls.data.map((call) => (
                <li key={call.id} className="grid grid-cols-[minmax(0,1fr)_auto] items-center gap-3 rounded-xl border border-border bg-card p-3">
                  <span className="min-w-0">
                    <span className="block truncate font-medium">{call.title}</span>
                    <span className="flex items-center gap-1 truncate text-xs text-muted-foreground"><Users className="size-3 shrink-0" />{call.host_name} · {t("call.people").replace("{n}", String(call.people))}</span>
                  </span>
                  <Button asChild size="sm"><Link to="/appels/$code" params={{ code: call.code }}>{t("call.join")}</Link></Button>
                </li>
              ))}
            </ul>
          )}
        </>
      )}
    </div>
  );
}
