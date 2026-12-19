const ORIGIN = "https://bible-light.lovable.app";
export const APP_LINK_EVENT = "biblelight:app-link";
/** Only public Bible Light live/community destinations, never auth or arbitrary URLs. */
export function appLinkPath(raw: string): string | null {
  try {
    const url = new URL(raw);
    if (url.origin !== ORIGIN || url.username || url.password) return null;
    const path = url.pathname.replace(/\/$/, "");
    if (!/^\/(live(?:\/[A-Za-z0-9-]{1,20})?|communaute(?:\/rejoindre\/[A-Za-z0-9-]{1,40}|\/[a-f0-9]{8}-[a-f0-9]{4}-[a-f0-9]{4}-[a-f0-9]{4}-[a-f0-9]{12})?)$/.test(path)) return null;
    return path;
  } catch { return null; }
}
declare global { interface Window { __biblelightAppLink?: string; __biblelightReadyHref?: string; } }
export function consumePendingAppLink() {
  if (typeof window === "undefined") return null;
  const raw = window.__biblelightAppLink;
  delete window.__biblelightAppLink;
  return raw ? appLinkPath(raw) : null;
}

export const APP_READY_EVENT = "biblelight:route-ready";
export function markAppRouteReady() {
  window.__biblelightReadyHref = window.location.href;
  window.dispatchEvent(new Event(APP_READY_EVENT));
}
