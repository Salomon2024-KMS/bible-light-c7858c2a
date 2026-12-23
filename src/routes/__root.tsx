import { QueryClient, QueryClientProvider } from "@tanstack/react-query";
import {
  Outlet,
  useRouterState,
  Link,
  createRootRouteWithContext,
  useRouter,
  HeadContent,
  Scripts,
} from "@tanstack/react-router";
import type { ErrorComponentProps } from "@tanstack/react-router";
import { startTransition, useEffect, type ReactNode } from "react";
import { fullOfflineSync, registerOfflineShell } from "@/lib/offline";
import "@/lib/pwa-install";

import appCss from "../styles.css?url";
import { reportLovableError } from "../lib/lovable-error-reporting";
import { I18nProvider } from "@/i18n/I18nProvider";
import { ThemeProvider } from "@/components/theme/ThemeProvider";
import { BottomNav } from "@/components/layout/BottomNav";
import { HymnMiniPlayer } from "@/components/manual/HymnMiniPlayer";
import { Toaster } from "@/components/ui/sonner";
import { ForcePasswordChange } from "@/components/auth/ForcePasswordChange";
import { PrayerReminders } from "@/components/prayer/PrayerReminders";
import { ConsentBanner } from "@/components/layout/ConsentBanner";
import { SplashScreen } from "@/components/layout/SplashScreen";
import { ManifestoGate } from "@/components/layout/FoundersManifesto";
import { EARLY_OPENING_CHECK } from "@/components/layout/splash-policy";
import { ReadingReminder } from "@/components/plan/ReadingReminder";
import { AiLauncher } from "@/components/ai/AiLauncher";
import { CallAnnouncer } from "@/components/call/CallAnnouncer";
import { IncomingCall } from "@/components/community/IncomingCall";
import { FirstLaunchGuide } from "@/components/layout/FirstLaunchGuide";
import { MeditationPlayer } from "@/components/bible/MeditationPlayer";
import { supabase } from "@/integrations/supabase/client";
import { syncPersonalData } from "@/lib/local-db";
import { flushPendingReads } from "@/lib/personal";
import { clearAuthReturn, getAuthReturn, rememberAuthReturn, safeAuthReturn } from "@/lib/auth-return";
import { APP_LINK_EVENT, APP_READY_EVENT, appLinkPath, consumePendingAppLink } from "@/lib/app-links";
import { consumePendingProjectionLink, projectionJoinKey, PROJECTION_LINK_EVENT } from "@/lib/projection-links";
import {
  completeOAuthCallback,
  consumePendingOAuthCallback,
  OAUTH_CALLBACK_EVENT,
} from "@/lib/google-auth";


function NotFoundComponent() {
  return (
    <div className="flex min-h-screen items-center justify-center bg-background px-4">
      <div className="max-w-md text-center">
        <h1 className="text-7xl font-bold text-foreground">404</h1>
        <h2 className="mt-4 text-xl font-semibold text-foreground">Page not found</h2>
        <p className="mt-2 text-sm text-muted-foreground">
          The page you're looking for doesn't exist or has been moved.
        </p>
        <div className="mt-6">
          <Link
            to="/"
            className="inline-flex items-center justify-center rounded-md bg-primary px-4 py-2 text-sm font-medium text-primary-foreground transition-colors hover:bg-primary/90"
          >
            Go home
          </Link>
        </div>
      </div>
    </div>
  );
}

function ErrorComponent({ error, reset }: ErrorComponentProps) {
  console.error(error);
  const router = useRouter();
  const isProjectionOutput = useRouterState({ select: (state) => state.location.pathname === "/projection/live" });
  useEffect(() => {
    reportLovableError(error, { boundary: "tanstack_root_error_component" });
  }, [error]);

  return (
    <div className="flex min-h-screen items-center justify-center bg-background px-4">
      <div className="max-w-md text-center">
        <h1 className="text-xl font-semibold tracking-tight text-foreground">
          This page didn't load
        </h1>
        <p className="mt-2 text-sm text-muted-foreground">
          Something went wrong on our end. You can try refreshing or head back home.
        </p>
        <div className="mt-6 flex flex-wrap justify-center gap-2">
          <button
            onClick={() => {
              router.invalidate();
              reset();
            }}
            className="inline-flex items-center justify-center rounded-md bg-primary px-4 py-2 text-sm font-medium text-primary-foreground transition-colors hover:bg-primary/90"
          >
            Try again
          </button>
          <a
            href="/"
            className="inline-flex items-center justify-center rounded-md border border-input bg-background px-4 py-2 text-sm font-medium text-foreground transition-colors hover:bg-accent"
          >
            Go home
          </a>
        </div>
      </div>
    </div>
  );
}

export const Route = createRootRouteWithContext<{ queryClient: QueryClient }>()({
  staticData: { sitemap: false },
  head: () => ({
    meta: [
      { charSet: "utf-8" },
      {
        name: "viewport",
        content: "width=device-width, initial-scale=1, viewport-fit=cover",
      },
      { title: "Bible Light — Lire, étudier et méditer la Bible en ligne" },
      {
        name: "description",
        content:
          "Plateforme biblique moderne et multilingue pour lire, comprendre, étudier et mémoriser la Bible.",
      },
      { property: "og:title", content: "Bible Light — Plateforme d'étude biblique multilingue" },
      {
        property: "og:description",
        content: "Lisez la Bible en plusieurs langues, avec concordance Strong, commentaires, plans de lecture, quiz et méditation.",
      },
      { property: "og:site_name", content: "Bible Light" },
      { property: "og:type", content: "website" },
      { name: "twitter:card", content: "summary_large_image" },
      { name: "theme-color", content: "#0b1226" },
      { name: "apple-mobile-web-app-capable", content: "yes" },
      { name: "google-site-verification", content: "JboBLqZZ3Pk-eHtpkgn-AtR7wL7GL2plJVxzHlm5z2c" },
    ],
    links: [
      {
        rel: "stylesheet",
        href: appCss,
      },
      { rel: "preconnect", href: "https://fonts.googleapis.com" },
      { rel: "preconnect", href: "https://fonts.gstatic.com", crossOrigin: "anonymous" },
      {
        rel: "stylesheet",
        media: "print",
        "data-font-async": "1",
        href: "https://fonts.googleapis.com/css2?family=Instrument+Serif:ital@0;1&family=Source+Serif+4:opsz,wght@8..60,400;8..60,600&family=Work+Sans:wght@400;500;600;700&display=swap",
      },
      { rel: "icon", href: "/favicon.png", type: "image/png" },
      { rel: "manifest", href: "/manifest.webmanifest" },
      { rel: "apple-touch-icon", href: "/apple-touch-icon.png" },
    ],
    scripts: [
      {
        type: "application/ld+json",
        children: JSON.stringify({
          "@context": "https://schema.org",
          "@type": "WebSite",
          name: "Bible Light",
          url: "https://bible-light.lovable.app",
          inLanguage: ["fr", "en", "es", "pt", "de", "it", "sw", "ln"],
          potentialAction: {
            "@type": "SearchAction",
            target: "https://bible-light.lovable.app/recherche?q={search_term_string}",
            "query-input": "required name=search_term_string",
          },
        }),
      },
    ],
  }),

  shellComponent: RootShell,
  component: RootComponent,
  notFoundComponent: NotFoundComponent,
  errorComponent: ErrorComponent,
});

function RootShell({ children }: { children: ReactNode }) {
  return (
    <html lang="en" className="dark" suppressHydrationWarning>
      <head>
        <script
          dangerouslySetInnerHTML={{
            __html:
              `try{var t=localStorage.getItem('bible-light.theme');document.documentElement.classList.toggle('dark',t!=='light')}catch(e){}try{${EARLY_OPENING_CHECK}}catch(e){}`,
          }}
        />
        <style
          dangerouslySetInnerHTML={{
            __html:
              "html.dark,html.dark body{background:#070c15}.splash{position:fixed!important;inset:0!important;z-index:99999!important;display:grid;place-items:center;background:#070c15}.splash img{display:block;width:min(72vw,360px);height:auto}html[data-splash-seen] .splash{display:none!important}",
          }}
        />
        <HeadContent />
      </head>
      <body>
        {children}
        <Scripts />
      </body>
    </html>
  );
}

function RootComponent() {
  const { queryClient } = Route.useRouteContext();
  const router = useRouter();
  const isProjectionOutput = useRouterState({ select: (state) => ["/projection/live", "/projection/watch"].includes(state.location.pathname) });
  useEffect(() => {
    const open = (href: string) => { startTransition(() => { void router.navigate({ href }); }); };
    const pending = consumePendingAppLink();
    // A cold link must wait for the first route's hydration, not change its SSR text.
    const onReady = () => { if (pending) open(pending); };
    if (window.__biblelightReadyHref === window.location.href) onReady();
    else window.addEventListener(APP_READY_EVENT, onReady, { once: true });
    const onLink = (event: Event) => {
      const raw = (event as CustomEvent<unknown>).detail;
      const path = typeof raw === "string" ? appLinkPath(raw) : null;
      if (path) { consumePendingAppLink(); open(path); }
    };
    window.addEventListener(APP_LINK_EVENT, onLink);
    return () => { window.removeEventListener(APP_READY_EVENT, onReady); window.removeEventListener(APP_LINK_EVENT, onLink); };
  }, [router]);
  useEffect(() => {
    const open = (key: string) => { void router.navigate({ to: "/projection/watch", search: { remote: key } }); };
    const pending = consumePendingProjectionLink();
    if (pending) open(pending);
    const onLink = (event: Event) => {
      const raw = (event as CustomEvent<unknown>).detail;
      const key = typeof raw === "string" ? projectionJoinKey(raw) : null;
      if (key) { consumePendingProjectionLink(); open(key); }
    };
    window.addEventListener(PROJECTION_LINK_EVENT, onLink);
    return () => window.removeEventListener(PROJECTION_LINK_EVENT, onLink);
  }, [router]);
  useEffect(() => router.subscribe("onBeforeNavigate", ({ fromLocation, toLocation }) => {
    if (toLocation.pathname !== "/auth" || fromLocation?.pathname === "/auth") return;
    const explicit = safeAuthReturn("redirect" in toLocation.search ? toLocation.search.redirect : undefined);
    rememberAuthReturn(explicit ?? fromLocation?.href);
  }), [router]);
  useEffect(() => {
    const sync = () => {
      void Promise.all([syncPersonalData(), flushPendingReads()]).catch(() => { /* Retained locally until the next retry. */ })
        .finally(() => { void queryClient.invalidateQueries(); });
    };
    const { data: { subscription } } = supabase.auth.onAuthStateChange((event) => {
      if (event !== "SIGNED_IN" && event !== "SIGNED_OUT" && event !== "USER_UPDATED") return;
      void queryClient.cancelQueries().then(() => {
        queryClient.clear();
        void router.invalidate();
        if (event !== "SIGNED_OUT") sync();
      });
    });
    sync();
    window.addEventListener("online", sync);
    const retry = window.setInterval(sync, 60_000);
    const onVisible = () => { if (document.visibilityState === "visible") sync(); };
    document.addEventListener("visibilitychange", onVisible);
    const handleNativeOAuth = (url: string) => {
      const href = getAuthReturn();
      void completeOAuthCallback(url).then((res) => {
        if (res.ok) void router.navigate({ href, replace: true }).then(clearAuthReturn);
      });
    };
    const pendingOAuth = consumePendingOAuthCallback();
    if (pendingOAuth) handleNativeOAuth(pendingOAuth);
    const onNativeOAuth = (e: Event) => {
      const url = (e as CustomEvent<string>).detail;
      if (typeof url === "string") handleNativeOAuth(url);
    };
    window.addEventListener(OAUTH_CALLBACK_EVENT, onNativeOAuth);
    return () => {
      subscription.unsubscribe();
      window.removeEventListener("online", sync);
      window.clearInterval(retry);
      document.removeEventListener("visibilitychange", onVisible);
      window.removeEventListener(OAUTH_CALLBACK_EVENT, onNativeOAuth);
    };
  }, [queryClient, router]);
  useEffect(() => {
    // Web fonts load without blocking the first paint (avoids a blank screen at launch).
    document.querySelectorAll<HTMLLinkElement>('link[data-font-async]').forEach((l) => { l.media = "all"; });
    registerOfflineShell();
    const run = () => { void fullOfflineSync(); };
    const t = setTimeout(run, 4000);
    window.addEventListener("online", run);
    return () => { clearTimeout(t); window.removeEventListener("online", run); };
  }, []);

  return (
    <QueryClientProvider client={queryClient}>
      <ThemeProvider>
        <I18nProvider>
          <div className="min-h-screen bg-background">
            {!isProjectionOutput && <SplashScreen />}
            {!isProjectionOutput && <ManifestoGate />}
            {/* Required: nested routes render here. Removing <Outlet /> breaks all child routes. */}
            <Outlet />
            {!isProjectionOutput && <>
            <BottomNav />
            <HymnMiniPlayer />
            <Toaster />
            <ForcePasswordChange />
            <PrayerReminders />
            <ReadingReminder />
            <ConsentBanner />
            <AiLauncher />
            <CallAnnouncer />
            <IncomingCall />
            <FirstLaunchGuide />
            <MeditationPlayer />
            </>}
          </div>
        </I18nProvider>
      </ThemeProvider>
    </QueryClientProvider>
  );
}

