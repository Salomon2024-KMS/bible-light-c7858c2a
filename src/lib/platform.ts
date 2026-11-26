// eslint-disable-next-line @typescript-eslint/no-explicit-any
declare global { interface Window { Capacitor?: any } }

/** "android" inside the packaged app, otherwise "web". */
export function adPlatform(): "android" | "web" {
  if (typeof window === "undefined") return "web";
  return window.Capacitor?.getPlatform?.() === "android" ? "android" : "web";
}
