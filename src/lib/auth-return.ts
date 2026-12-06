/** Only local application paths may be restored after authentication. */
export function safeAuthReturn(value: unknown): string | null {
  if (typeof value !== "string" || !value.startsWith("/") || value.startsWith("//") || /[\\\s\u0000-\u001f]/.test(value)) return null;
  try {
    const url = new URL(value, "https://app.invalid");
    if (url.origin !== "https://app.invalid" || url.pathname === "/auth" || url.pathname.startsWith("/api/")) return null;
    return `${url.pathname}${url.search}${url.hash}`;
  } catch { return null; }
}

const KEY = "bible-light.auth-return";
const MAX_AGE = 60 * 60 * 1000;

export function rememberAuthReturn(value: unknown) {
  const target = safeAuthReturn(value);
  if (!target || typeof window === "undefined") return;
  try { sessionStorage.setItem(KEY, JSON.stringify({ target, savedAt: Date.now() })); } catch { /* URL return still works without storage. */ }
}

export function getAuthReturn(explicit?: unknown): string {
  const target = safeAuthReturn(explicit);
  if (target) return target;
  if (typeof window !== "undefined") {
    try {
      const saved: unknown = JSON.parse(sessionStorage.getItem(KEY) ?? "null");
      if (saved && typeof saved === "object" && "target" in saved && "savedAt" in saved && typeof saved.savedAt === "number" && Date.now() - saved.savedAt >= 0 && Date.now() - saved.savedAt < MAX_AGE) {
        const stored = safeAuthReturn(saved.target);
        if (stored) return stored;
      }
    } catch { /* Corrupt or unavailable storage falls back safely. */ }
  }
  return "/bible";
}

export function clearAuthReturn() {
  if (typeof window === "undefined") return;
  try { sessionStorage.removeItem(KEY); } catch { /* Storage may be disabled. */ }
}