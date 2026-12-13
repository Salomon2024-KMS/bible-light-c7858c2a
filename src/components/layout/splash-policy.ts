export const SPLASH_KEY = "bible-light.opening-completed";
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