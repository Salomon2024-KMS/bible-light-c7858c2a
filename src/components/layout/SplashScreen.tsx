import { useEffect, useState } from "react";
import logo from "@/assets/bible-light-logo.png.asset.json";

const KEY = "bible-light.splash";

/** Opening sequence "Light awakens": once per session, ~2.4s, reduced-motion aware. */
export function SplashScreen() {
  const [phase, setPhase] = useState<"hidden" | "show" | "leave">("show");

  useEffect(() => {
    // Rendered visible on the server so the home page never flashes before the splash.
    if (sessionStorage.getItem(KEY)) { setPhase("hidden"); return; }
    const reduced = window.matchMedia("(prefers-reduced-motion: reduce)").matches;
    const t1 = setTimeout(() => setPhase("leave"), reduced ? 700 : 2100);
    const t2 = setTimeout(() => {
      sessionStorage.setItem(KEY, "1");
      setPhase("hidden");
    }, reduced ? 1100 : 2700);
    return () => {
      clearTimeout(t1);
      clearTimeout(t2);
    };
  }, []);

  if (phase === "hidden") return null;

  return (
    <div
      role="presentation"
      aria-hidden="true"
      onPointerDown={() => setPhase("hidden")}
      className={`splash fixed inset-0 z-[100] grid place-items-center ${phase === "leave" ? "splash-leave" : ""}`}
    >
      <div className="splash-logo relative w-[min(72vw,360px)]">
        <img src={logo.url} alt="" className="block h-auto w-full" />
      </div>
    </div>
  );
}
