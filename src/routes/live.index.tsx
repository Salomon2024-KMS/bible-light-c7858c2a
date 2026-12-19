import { markAppRouteReady } from "@/lib/app-links";
import { createFileRoute, Link, useNavigate } from "@tanstack/react-router";
import { useInfiniteQuery } from "@tanstack/react-query";
import { useEffect, useState } from "react";
import { LoaderCircle, LogIn, Radio, Search, Users } from "lucide-react";
import { Button } from "@/components/ui/button";
import { Input } from "@/components/ui/input";
import { useI18n } from "@/i18n/I18nProvider";
import { useAuth } from "@/hooks/useAuth";
import { supabase } from "@/integrations/supabase/client";
import { UserAvatar } from "@/components/profile/UserAvatar";

export const Route = createFileRoute("/live/")({
  staticData: { sitemap: false },
  validateSearch: (s: Record<string, unknown>): { tab?: string; q?: string } => ({
    ...(typeof s["tab"] === "string" ? { tab: s["tab"] } : {}),
    ...(typeof s["q"] === "string" ? { q: s["q"] } : {}),
  }),
  head: () => ({ meta: [
    { title: "Communautés et directs — Bible Light" },
    { name: "description", content: "Recherchez une communauté ou rejoignez un direct en cours sur Bible Light." },
    { name: "robots", content: "noindex" },
    { property: "og:title", content: "Communautés et directs — Bible Light" },
    { property: "og:description", content: "Découvrez les communautés et les cultes en direct." },
    { property: "og:type", content: "website" },
    { name: "twitter:card", content: "summary" },
  ] }),
  component: FindLive,
});

function FindLive() {
  useEffect(() => { markAppRouteReady(); }, []);
  const { t } = useI18n();
  const { user, ready } = useAuth();
  const navigate = useNavigate({ from: "/live/" });
  const search = Route.useSearch();
  const communities = search.tab === "communities";
  const q = (search.q ?? "").slice(0, 120);
  const [code, setCode] = useState("");
  const list = useInfiniteQuery({
    queryKey: ["discovery", user?.id, communities, q],
    enabled: ready && Boolean(user),
    initialPageParam: null as string | null,
    refetchInterval: 10000,
    queryFn: async ({ pageParam }) => {
      const args = { p_query: q, ...(pageParam ? { p_after: pageParam } : {}) };
      if (communities) {
        const { data, error } = await supabase.rpc("discover_communities", args);
        if (error) throw error;
        return { communities: data ?? [], lives: [] };
      }
      const { data, error } = await supabase.rpc("discover_live_rooms", args);
      if (error) throw error;
      return { communities: [], lives: data ?? [] };
    },
    getNextPageParam: (last) => (communities ? last.communities.at(-1)?.id : last.lives.at(-1)?.id) ?? undefined,
  });
  const groups = [...new Map(list.data?.pages.flatMap((p) => p.communities).map((c) => [c.id, c])).values()];
  const lives = [...new Map(list.data?.pages.flatMap((p) => p.lives).map((c) => [c.id, c])).values()];
  const empty = communities ? !groups.length : !lives.length;
  return (
    <div className="mx-auto max-w-2xl px-4 pb-28 pt-8">
      <h1 className="font-display text-2xl font-semibold">{t("discovery.title")}</h1>
      <div className="mt-5 grid grid-cols-2 gap-2" role="tablist" aria-label={t("discovery.title")}>
        <Button asChild variant={communities ? "default" : "outline"} className="h-auto min-h-14 whitespace-normal text-center">
          <Link to="/live" search={{ tab: "communities" }} role="tab" aria-selected={communities}><Users className="shrink-0" />{t("discovery.communities")}</Link>
        </Button>
        <Button asChild variant={!communities ? "default" : "outline"} className="h-auto min-h-14 whitespace-normal text-center">
          <Link to="/live" search={{ tab: "lives" }} role="tab" aria-selected={!communities}><Radio className="shrink-0" />{t("discovery.lives")}</Link>
        </Button>
      </div>
      {ready && !user ? (
        <div className="mt-6 text-center">
          <p className="text-muted-foreground">{t("discovery.signIn")}</p>
          <Button asChild className="mt-4"><Link to="/auth" search={{ redirect: communities ? "/live?tab=communities" : "/live?tab=lives" }}><LogIn />{t("projection.remoteSignIn")}</Link></Button>
        </div>
      ) : <>
        <label htmlFor="discovery-search" className="mt-5 block text-sm font-semibold">{t(communities ? "discovery.searchCommunities" : "discovery.searchLives")}</label>
        <div className="relative mt-2"><Search aria-hidden className="absolute left-3 top-3 size-4 text-muted-foreground" /><Input id="discovery-search" type="search" className="pl-9" value={q} maxLength={120} onChange={(e) => void navigate({ to: ".", search: { tab: communities ? "communities" : "lives", q: e.target.value }, replace: true })} /></div>
        <div className="mt-4" role="tabpanel">
          {!ready || list.isLoading ? <LoaderCircle className="mx-auto animate-spin" /> : list.isError ? <div role="alert"><p>{t("discovery.error")}</p><Button variant="outline" className="mt-2" onClick={() => void list.refetch()}>{t("discovery.retry")}</Button></div>
          : empty ? <p role="status" className="text-sm text-muted-foreground">{t(q ? "discovery.noResults" : communities ? "discovery.noCommunities" : "live.noOpenLives")}</p>
          : <ul className="grid gap-3">
            {communities ? groups.map((c) => <li key={c.id} className="rounded-xl border border-border bg-card p-4">
              <div className="grid grid-cols-[auto_minmax(0,1fr)] gap-3"><UserAvatar src={c.avatar} name={c.name} size="md" /><div className="min-w-0"><h2 className="font-semibold break-words">{c.name}</h2><p className="text-xs text-muted-foreground">{t("community.members").replace("{n}", String(c.members))}</p></div></div>
              {c.description && <p className="mt-2 line-clamp-2 text-sm text-muted-foreground">{c.description}</p>}
              <div className="mt-3 flex flex-wrap items-center justify-between gap-2">{c.on_air && <span className="flex items-center gap-2 text-xs font-semibold text-live"><span className="size-2 rounded-full bg-live live-blink" />{t("live.openLives")}</span>}<Button asChild size="sm" variant="outline"><Link to="/communaute/rejoindre/$code" params={{ code: c.invite_code }}>{t("discovery.joinCommunity")}</Link></Button></div>
            </li>) : lives.map((live) => <li key={live.id} className="rounded-xl border border-border bg-card p-4">
              <span className="flex items-center gap-2 text-xs font-bold text-live"><span className="size-2 rounded-full bg-live live-blink" />{t("live.openLives")}</span>
              <h2 className="mt-2 font-semibold break-words">{live.title}</h2>{live.community_name && <p className="text-sm text-muted-foreground">{live.community_name}</p>}
              <Button asChild className="mt-3" size="sm"><Link to="/live/$code" params={{ code: live.code }}>{t("discovery.joinLive")}</Link></Button>
            </li>)}
          </ul>}
          {!list.isError && list.hasNextPage && <Button variant="outline" className="mt-4 w-full" disabled={list.isFetchingNextPage} onClick={() => void list.fetchNextPage()}>{list.isFetchingNextPage ? <LoaderCircle className="animate-spin" /> : null}{t("discovery.more")}</Button>}
        </div>
        <details className="mt-6 rounded-xl border border-border p-3"><summary className="cursor-pointer text-sm font-semibold">{t("live.codeEnter")}</summary><form className="mt-3 grid grid-cols-[minmax(0,1fr)_auto] gap-2" onSubmit={(e) => { e.preventDefault(); const c = code.trim().toUpperCase(); if (c) void navigate({ to: "/live/$code", params: { code: c } }); }}><Input aria-label={t("live.codeEnter")} value={code} maxLength={20} onChange={(e) => setCode(e.target.value)} placeholder={t("live.codePlaceholder")} /><Button type="submit" disabled={!code.trim()}>{t("live.codeJoin")}</Button></form></details>
      </>}
    </div>
  );
}
