const PUBLIC_ORIGIN = "https://bible-light.lovable.app";
export const PROJECTION_LINK_EVENT = "biblelight:projection-link";
const UUID = /^[a-f0-9]{8}-[a-f0-9]{4}-[a-f0-9]{4}-[a-f0-9]{4}-[a-f0-9]{12}$/i;

/** Accept only a session capability or a known Bible Light viewer link. */
export function projectionJoinKey(input: string): string | null {
  const value = input.trim();
  if (UUID.test(value)) return value;
  const code = value.toUpperCase().replace(/\s/g, "");
  if (/^(LGT-)?[A-F0-9]{6}$/.test(code)) return code.startsWith("LGT-") ? code : `LGT-${code}`;
  try {
    const url = new URL(value);
    const web = url.origin === PUBLIC_ORIGIN && ["/projection/live", "/projection/watch"].includes(url.pathname);
    const native = url.protocol === "app.biblelight.app:" && url.hostname === "projection" && url.pathname === "/live";
    if ((!web && !native) || url.username || url.password) return null;
    const key = url.searchParams.get("remote");
    return key && UUID.test(key) ? key : null;
  } catch { return null; }
}
export function projectionAppUrl(viewerId: string) {
  const key = projectionJoinKey(viewerId);
  if (!key || !UUID.test(key)) throw new Error("Invalid viewer capability");
  return `app.biblelight.app://projection/live?remote=${encodeURIComponent(key)}`;
}
declare global { interface Window { __biblelightProjectionLink?: string; } }
export function consumePendingProjectionLink() {
  if (typeof window === "undefined") return null;
  const pending = window.__biblelightProjectionLink;
  delete window.__biblelightProjectionLink;
  return pending ? projectionJoinKey(pending) : null;
}