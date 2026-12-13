import { createFileRoute, Link } from "@tanstack/react-router";
import { useQuery } from "@tanstack/react-query";
import { useEffect, useMemo, useState } from "react";
import { autoCacheDataset } from "@/lib/offline";
import { AppScreen } from "@/components/layout/AppScreen";
import { PageLoader } from "@/components/layout/PageLoader";
import { useI18n } from "@/i18n/I18nProvider";
import { peopleMeaningsQuery, placeMeaningsQuery, type MeaningRow } from "@/lib/encyclo";
import { biblicalName, matchesBiblicalName } from "@/lib/biblical-names";

export const Route = createFileRoute("/significations")({
  staticData: { sitemap: true },
  head: () => ({
    meta: [
      { title: "Significations des noms bibliques — Bible Light" },
      { name: "description", content: "Signification des noms des personnages et des lieux bibliques : étymologie, sens et passages associés." },
      { property: "og:title", content: "Significations des noms bibliques — Bible Light" },
      { property: "og:description", content: "Étymologie des noms des personnages et des lieux de la Bible, en français." },
      { property: "og:type", content: "website" },
      { name: "twitter:card", content: "summary" },
    ],
  }),
  component: MeaningsPage,
});

type Tab = "people" | "places";

function MeaningsPage() {
  const { t, locale } = useI18n();
  const [tab, setTab] = useState<Tab>("people");
  const [q, setQ] = useState("");
  const [limit, setLimit] = useState(150);
  const people = useQuery(peopleMeaningsQuery);
  const places = useQuery(placeMeaningsQuery);
  useEffect(() => { void autoCacheDataset("people"); void autoCacheDataset("places"); }, []);

  const meaningOf = (r: MeaningRow) =>
    (locale === "en" ? r.name_meaning : (r.name_meaning_fr ?? r.name_meaning)) ?? "";

  const source = tab === "people" ? people.data : places.data;
  const shownAll = useMemo(() => {
    return (source ?? [])
      .filter((r) => meaningOf(r).trim() && matchesBiblicalName(r.name, q))
      .sort((a, b) => b.verse_count - a.verse_count);
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [source, q, locale]);
  const shown = shownAll.slice(0, limit);

  const loading = tab === "people" ? people.isLoading : places.isLoading;
  const to = tab === "people" ? "/personnages/$slug" : "/lieux/$slug";

  return (
    <AppScreen title={t("mean.title")} subtitle={t("mean.subtitle")}>
      <div className="grid grid-cols-2 gap-2">
        {(
          [
            ["people", t("mean.people")],
            ["places", t("mean.places")],
          ] as const
        ).map(([key, label]) => (
          <button
            key={key}
            type="button"
            onClick={() => {
              setTab(key);
              setLimit(150);
            }}
            className={
              "rounded-xl border px-4 py-2.5 font-display text-sm font-semibold transition " +
              (tab === key ? "border-gold bg-accent text-foreground shadow-gold" : "border-border text-muted-foreground hover:border-gold")
            }
          >
            {label}
          </button>
        ))}
      </div>
      <input
        value={q}
        onChange={(e) => {
          setQ(e.target.value);
          setLimit(150);
        }}
        placeholder={tab === "people" ? t("people.search") : t("places.search")}
        className="w-full rounded-xl border border-border bg-card px-4 py-2.5"
      />
      {loading ? (
        <PageLoader />
      ) : (
        <>
          <p className="text-xs text-muted-foreground">
            {shownAll.length} {t("mean.count")}
          </p>
          <ul className="card-premium divide-y divide-border">
            {shown.map((r) => (
              <li key={r.slug}>
                <Link to={to} params={{ slug: r.slug }} className="block px-4 py-3 transition hover:text-gold">
                  <span className="flex items-baseline justify-between gap-3">
                    <span className="font-display text-lg">{biblicalName(r.name, locale)}</span>
                    <span className="shrink-0 text-xs text-muted-foreground">{r.verse_count} {t("people.mentions")}</span>
                  </span>
                  <span className="mt-0.5 block text-sm italic text-gold">« {meaningOf(r)} »</span>
                </Link>
              </li>
            ))}
          </ul>
          {shownAll.length > shown.length ? (
            <button
              type="button"
              onClick={() => setLimit((n) => n + 300)}
              className="w-full rounded-xl border border-border px-4 py-3 font-display text-sm font-semibold transition hover:border-gold"
            >
              {t("mean.more")}
            </button>
          ) : null}
          {shownAll.length === 0 ? (
            <p className="text-sm text-muted-foreground">{t("study.no_data")}</p>
          ) : null}
        </>
      )}
      <p className="text-xs text-muted-foreground">{t("common.source")} : {t("name.meaning_src")}</p>
    </AppScreen>
  );
}
