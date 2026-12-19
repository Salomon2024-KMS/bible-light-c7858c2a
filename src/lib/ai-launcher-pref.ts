import { useSyncExternalStore } from "react";

export const AI_LAUNCHER_KEY = "bible-light.ai-launcher-enabled";

/** The floating assistant bubble stays hidden until the person turns it on in Settings. */
export function aiLauncherEnabled(stored: string | null | undefined) {
  return stored === "1";
}

const listeners = new Set<() => void>();
function read() {
  try { return aiLauncherEnabled(window.localStorage.getItem(AI_LAUNCHER_KEY)); } catch { return false; }
}
export function setAiLauncherEnabled(on: boolean) {
  try { window.localStorage.setItem(AI_LAUNCHER_KEY, on ? "1" : "0"); } catch { /* private browsing: the choice lasts for this page */ }
  listeners.forEach((fn) => fn());
}
function subscribe(fn: () => void) {
  listeners.add(fn);
  window.addEventListener("storage", fn);
  return () => { listeners.delete(fn); window.removeEventListener("storage", fn); };
}
export function useAiLauncherEnabled() {
  return useSyncExternalStore(subscribe, read, () => false);
}
