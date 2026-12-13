import { autoCacheDataset } from "@/lib/offline";
import { createFileRoute, Link } from "@tanstack/react-router";
import { useQuery, keepPreviousData } from "@tanstack/react-query";
import { useEffect, useState } from "react";
import { AppScreen } from "@/components/layout/AppScreen";
import { useI18n } from "@/i18n/I18nProvider";
import { formatYear, peopleSearchQuery } from "@/lib/encyclo";
import { biblicalName } from "@/lib/biblical-names";

export const Route = createFileRoute("/personnages")({
  staticData: { sitemap: true },
  head: () => ({
    meta: [
      { title: "Personnages bibliques — Bible Light" },
      { name: "description", content: "Encyclopédie de plus de 3 000 personnages bibliques : identité, famille, événements et passages." },
      { property: "og:title", content: "Personnages bibliques — Bible Light" },
      { property: "og:description", content: "Identité, famille, relations, événements et passages de chaque personnage biblique." },
      { property: "og:type", content: "website" },
      { name: "twitter:card", content: "summary" },
    ],
  }),
  component: PeoplePage,
});

function PeoplePage() {
  const { t, locale } = useI18n();
  const [q, setQ] = useState("");
  const { data } = useQuery({ ...peopleSearchQuery(q), placeholderData: keepPreviousData });
  useEffect(() => { void autoCacheDataset("people"); }, []);
  return (
    <AppScreen title={t("people.title")} subtitle={t("people.subtitle")}>
      <input value={q} onChange={(e) => setQ(e.target.value)} placeholder={t("people.search")} className="w-full rounded-xl border border-border bg-card px-4 py-2.5" />
      <ul className="card-premium divide-y divide-border">
        {data?.map((p) => (
          <li key={p.slug}>
            <Link to="/personnages/$slug" params={{ slug: p.slug }} className="flex items-baseline gap-3 px-4 py-3">
              <span className="font-display text-lg">{biblicalName(p.name, locale)}</span>
              <span className="text-xs text-muted-foreground">
                {p.birth_year != null ? `${formatYear(p.birth_year, t("timeline.bc"), t("timeline.ad"))} – ${formatYear(p.death_year, t("timeline.bc"), t("timeline.ad"))}` : ""}
              </span>
              {(locale === "en" ? p.name_meaning : (p.name_meaning_fr ?? p.name_meaning)) && <span className="hidden truncate text-xs italic text-gold sm:inline">« {locale === "en" ? p.name_meaning : (p.name_meaning_fr ?? p.name_meaning)} »</span>}
              <span className="ml-auto text-xs text-muted-foreground">{p.verse_count} {t("people.mentions")}</span>
            </Link>
          </li>
        ))}
      </ul>
      <p className="text-xs text-muted-foreground">{t("common.source")} : {t("licence.theographic")}</p>
    </AppScreen>
  );
}
