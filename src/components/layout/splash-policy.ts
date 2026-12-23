/** Session-scoped: the opening plays on every cold start, never after a simple background-and-return. */
export const SPLASH_KEY = "bible-light.opening-played";
/** Runs before hydration so a session that already played the opening never flashes it. */
export const EARLY_OPENING_CHECK = `if(sessionStorage.getItem('${SPLASH_KEY}')==='1')document.documentElement.setAttribute('data-splash-seen','1')`;
export const SPLASH_DURATION = 13.482667;

export function openingProgress(seconds: number, duration = SPLASH_DURATION) {
  return Math.min(100, Math.max(0, (Number.isFinite(seconds) ? seconds : 0) / (duration > 0 && Number.isFinite(duration) ? duration : SPLASH_DURATION) * 100));
}

export function openingCaption(seconds: number) {
  if (seconds < 3.5) return "splash.initializing";
  if (seconds < 8.5) return "splash.light";
  if (seconds < 11.5) return "splash.creation";
  return "splash.welcome";
}

export function openingCompleted(storage: Pick<Storage, "getItem">) {
  try { return storage.getItem(SPLASH_KEY) === "1"; } catch { return false; }
}