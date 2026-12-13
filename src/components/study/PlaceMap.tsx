import { useEffect, useRef } from "react";
import { useNavigate } from "@tanstack/react-router";
import { useI18n } from "@/i18n/I18nProvider";
import { biblicalName } from "@/lib/biblical-names";

type Pt = { slug: string; name: string; lat: number | null; lon: number | null };

/** Interactive map (Leaflet + OpenStreetMap). Leaflet is loaded only in the browser. */
export function PlaceMap({ places, focus, height = 380 }: { places: Pt[]; focus?: Pt | undefined; height?: number }) {
  const ref = useRef<HTMLDivElement>(null);
  const navigate = useNavigate();
  const { locale } = useI18n();
  useEffect(() => {
    let map: import("leaflet").Map | undefined;
    let cancelled = false;
    (async () => {
      const L = (await import("leaflet")).default;
      await import("leaflet/dist/leaflet.css");
      if (cancelled || !ref.current) return;
      map = L.map(ref.current, { zoomControl: true }).setView(focus?.lat ? [focus.lat, focus.lon!] : [31.8, 35.2], focus ? 8 : 6);
      L.tileLayer("https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png", {
        attribution: "© OpenStreetMap",
        maxZoom: 18,
      }).addTo(map);
      const style = getComputedStyle(document.documentElement);
      const gold = style.getPropertyValue("--gold").trim() || "currentColor";
      places.forEach((p) => {
        if (p.lat == null || p.lon == null) return;
        const isFocus = focus?.slug === p.slug;
        L.circleMarker([p.lat, p.lon], { radius: isFocus ? 9 : 5, color: gold, fillColor: gold, fillOpacity: isFocus ? 0.9 : 0.6, weight: 1 })
          .addTo(map!)
          .bindTooltip(biblicalName(p.name, locale))
          .on("click", () => navigate({ to: "/lieux/$slug", params: { slug: p.slug } }));
      });
    })();
    return () => {
      cancelled = true;
      map?.remove();
    };
  }, [places, focus, navigate, locale]);
  return <div ref={ref} style={{ height }} className="z-0 w-full overflow-hidden rounded-2xl border border-border" />;
}
