import { autoCacheDataset } from "@/lib/offline";
import { createFileRoute, Link } from "@tanstack/react-router";
import { useQuery } from "@tanstack/react-query";
import { useEffect, useMemo, useState } from "react";
import { AppScreen } from "@/components/layout/AppScreen";
import { PlaceMap } from "@/components/study/PlaceMap";
import { useI18n } from "@/i18n/I18nProvider";
import { placesQuery } from "@/lib/encyclo";
import { biblicalName, matchesBiblicalName } from "@/lib/biblical-names";

export const Route = createFileRoute("/lieux")({
  staticData: { sitemap: true },
  head: () => ({
    meta: [
      { title: "Carte des lieux bibliques — Bible Light" },
      { name: "description", content: "Carte interactive de plus de 1 000 lieux de la Bible, avec passages et descriptions." },
      { property: "og:title", content: "Carte des lieux bibliques — Bible Light" },
      { property: "og:description", content: "Explorez la géographie biblique sur une carte interactive." },
      { property: "og:type", content: "website" },
      { name: "twitter:card", content: "summary" },
    ],
  }),
  component: PlacesPage,
});

function PlacesPage() {
  const { t, locale } = useI18n();
  const { data } = useQuery(placesQuery);
  useEffect(() => { void autoCacheDataset("places"); }, []);
  const [q, setQ] = useState("");
  const shown = useMemo(() => (data ?? []).filter((p) => matchesBiblicalName(p.name, q)), [data, q]);
  return (
    <AppScreen title={t("places.title")} subtitle={t("places.subtitle")}>
      {data ? <PlaceMap places={shown} /> : <div className="h-[380px] rounded-2xl bg-muted" />}
      <input value={q} onChange={(e) => setQ(e.target.value)} placeholder={t("places.search")} className="w-full rounded-xl border border-border bg-card px-4 py-2.5" />
      <ul className="card-premium divide-y divide-border">
        {shown.slice(0, 80).map((p) => (
          <li key={p.slug}>
            <Link to="/lieux/$slug" params={{ slug: p.slug }} className="flex items-baseline gap-3 px-4 py-2.5">
              <span className="font-display text-lg">{biblicalName(p.name, locale)}</span>
              <span className="text-xs text-muted-foreground">{p.feature_type}</span>
              <span className="ml-auto text-xs text-muted-foreground">{p.verse_count} {t("people.mentions")}</span>
            </Link>
          </li>
        ))}
      </ul>
      <p className="text-xs text-muted-foreground">{t("common.source")} : {t("licence.theographic")} ; OpenBible.info (géolocalisation, CC BY) ; © OpenStreetMap.</p>
    </AppScreen>
  );
}
