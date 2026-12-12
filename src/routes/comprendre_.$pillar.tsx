import { useState } from "react";
import { createFileRoute, Link, notFound } from "@tanstack/react-router";
import { ArrowLeft, ChevronRight } from "lucide-react";
import { AppScreen } from "@/components/layout/AppScreen";
import { Input } from "@/components/ui/input";
import { useI18n } from "@/i18n/I18nProvider";
import { disciplinesOf, isPillar } from "@/lib/disciplines";

const NAMES: Record<string, string> = { interpretation: "Interprétation", theologie: "Théologie", predication: "Prédication", histoire: "Histoire et contexte" };

export const Route = createFileRoute("/comprendre_/$pillar")({
  staticData: { sitemap: false },
  beforeLoad: ({ params }) => { if (!isPillar(params.pillar)) throw notFound(); },
  head: ({ params }) => {
    const title = `${NAMES[params.pillar] ?? "Disciplines"} — Comprendre la Bible | Bible Light`;
    const description = `Disciplines d’études bibliques : ${NAMES[params.pillar] ?? ""}.`;
    return { meta: [
      { title }, { name: "description", content: description },
      { property: "og:title", content: title }, { property: "og:description", content: description },
      { property: "og:type", content: "website" }, { name: "twitter:card", content: "summary" },
    ] };
  },
  component: PillarPage,
});

const norm = (s: string) => s.normalize("NFD").replace(/[\u0300-\u036f]/g, "").toLowerCase();

function PillarPage() {
  const { pillar } = Route.useParams();
  const { t } = useI18n();
  const [q, setQ] = useState("");
  const list = isPillar(pillar) ? disciplinesOf(pillar).filter((x) => norm(x.title + " " + x.definition).includes(norm(q))) : [];
  return (
    <AppScreen title={t("tile.understand")}>
      <div className="flex items-center gap-3">
        <Link to="/comprendre" aria-label={t("common.back")} className="inline-flex size-9 shrink-0 items-center justify-center rounded-md border border-border hover:border-gold">
          <ArrowLeft className="size-4" />
        </Link>
        <h2 className="min-w-0 font-display text-xl font-semibold">{isPillar(pillar) ? t(`understand.pillar.${pillar}`) : null}</h2>
      </div>
      <Input value={q} onChange={(e) => setQ(e.target.value)} placeholder={t("understand.search")} aria-label={t("understand.search")} className="mt-4" />
      <ul className="mt-4 space-y-2">
        {list.map((x) => (
          <li key={x.slug}>
            <Link to="/comprendre/discipline/$slug" params={{ slug: x.slug }}
              className="grid grid-cols-[auto_minmax(0,1fr)_auto] items-center gap-3 rounded-xl border border-border bg-card px-4 py-3 transition-colors hover:border-gold">
              <span className="flex size-9 items-center justify-center rounded-full bg-primary/10 font-display text-sm font-semibold text-primary">{x.num}</span>
              <span className="min-w-0">
                <span className="block font-semibold">{x.title}</span>
                <span className="block text-xs text-muted-foreground">{t(x.courses.length ? "understand.course.ready" : "understand.course.pending")}</span>
              </span>
              <ChevronRight className="size-4 shrink-0 text-muted-foreground" />
            </Link>
          </li>
        ))}
      </ul>
      {!list.length && <p className="mt-6 text-center text-sm text-muted-foreground">{t("understand.empty")}</p>}
    </AppScreen>
  );
}
