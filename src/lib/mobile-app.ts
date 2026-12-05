/** True inside the Android app (bundled SPA served from https://localhost by Capacitor). */
export const isMobileApp: boolean =
  import.meta.env["VITE_MOBILE"] === "1" ||
  (typeof window !== "undefined" &&
    (window.location.hostname === "localhost" && !window.location.port ||
      "Capacitor" in window));

/** Windows local-first shell does not enable Android native plugins. */
export const isDesktopApp = import.meta.env["VITE_DESKTOP"] === "1";
export const isBundledApp = isMobileApp || isDesktopApp;
