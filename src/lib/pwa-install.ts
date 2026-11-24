import { useSyncExternalStore } from "react";

/** Captures the browser install prompt as early as possible so the « Installer » button can trigger it later. */
type PromptEvent = Event & { prompt: () => Promise<void>; userChoice: Promise<{ outcome: string }> };

let deferred: PromptEvent | null = null;
let installed = false;
const subs = new Set<() => void>();
const emit = () => subs.forEach((f) => f());

if (typeof window !== "undefined") {
  installed = window.matchMedia?.("(display-mode: standalone)").matches || (navigator as { standalone?: boolean }).standalone === true;
  window.addEventListener("beforeinstallprompt", (e) => { e.preventDefault(); deferred = e as PromptEvent; emit(); });
  window.addEventListener("appinstalled", () => { deferred = null; installed = true; emit(); });
}

let snap = { canInstall: false, installed: false };
function get() {
  const next = { canInstall: !!deferred, installed };
  if (next.canInstall !== snap.canInstall || next.installed !== snap.installed) snap = next;
  return snap;
}
const server = { canInstall: false, installed: false };

export function useInstallState() {
  return useSyncExternalStore((f) => { subs.add(f); return () => subs.delete(f); }, get, () => server);
}

export async function promptInstall(): Promise<"accepted" | "dismissed" | "unavailable"> {
  if (!deferred) return "unavailable";
  const e = deferred;
  deferred = null; emit();
  await e.prompt();
  const { outcome } = await e.userChoice;
  return outcome === "accepted" ? "accepted" : "dismissed";
}

/** Fetches the latest published version: refreshes the offline shell then reloads. */
export async function updateApp() {
  if (typeof navigator !== "undefined" && "serviceWorker" in navigator) {
    const reg = await navigator.serviceWorker.getRegistration();
    await reg?.update().catch(() => undefined);
  }
  if (typeof caches !== "undefined") {
    const keys = await caches.keys();
    await Promise.all(keys.filter((k) => k.startsWith("bible-light-shell")).map((k) => caches.delete(k)));
  }
  location.reload();
}
