/** True inside the Android app (bundled SPA served from https://localhost by Capacitor). */
export const isMobileApp: boolean =
  import.meta.env["VITE_MOBILE"] === "1" ||
  (typeof window !== "undefined" &&
    (window.location.hostname === "localhost" && !window.location.port ||
      "Capacitor" in window));
