import { useMemo } from "react";
import { createFileRoute, Link } from "@tanstack/react-router";
import { useQuery } from "@tanstack/react-query";
import { z } from "zod";
import { ArrowLeft } from "lucide-react";
import { AppScreen } from "@/components/layout/AppScreen";
import { useI18n } from "@/i18n/I18nProvider";
import { booksQuery, refLabel } from "@/lib/bible";
import { bookLabel } from "@/lib/book-names-ln";
import { BOOK_INTROS } from "@/lib/book-intros";
import { usePreferredTranslation } from "@/lib/preferred-translation";

export const Route = createFileRoute("/introductions")({
  validateSearch: z.object({ b: z.coerce.number().int().optional() }),
  staticData: { sitemap: true },
  head: () => ({
    meta: [
      { title: "Introductions des livres de la Bible — Bible Light" },
      { name: "description", content: "Auteur, date, thème, résumé et verset clé des 66 livres de la Bible." },
      { property: "og:title", content: "Introductions des 66 livres — Bible Light" },
      { property: "og:description", content: "Découvrez le contexte de chaque livre biblique avant de le lire." },
      { property: "og:type", content: "website" },
      { name: "twitter:card", content: "summary" },
    ],
  }),
  component: IntroPage,
});

function IntroPage() {
  const { b } = Route.useSearch();
  const { t, locale } = useI18n();
  const tr = usePreferredTranslation();
  const { data: books } = useQuery(booksQuery);
  const intro = b ? BOOK_INTROS[b] : undefined;
  const book = useMemo(() => books?.find((x) => x.num === b), [books, b]);

  if (b && intro) {
    const name = book ? bookLabel(book, locale) : `#${b}`;
    return (
      <AppScreen title={name} subtitle={intro.theme}>
        <Link to="/introductions" className="inline-flex items-center gap-1 text-sm text-muted-foreground"><ArrowLeft className="h-4 w-4" />{t("intro.all")}</Link>
        <section className="card-premium space-y-3 p-5">
          <p><span className="text-xs font-semibold uppercase tracking-widest text-gold">{t("intro.author")}</span><br />{intro.author}</p>
          <p><span className="text-xs font-semibold uppercase tracking-widest text-gold">{t("intro.date")}</span><br />{intro.date}</p>
          <p><span className="text-xs font-semibold uppercase tracking-widest text-gold">{t("intro.theme")}</span><br />{intro.theme}</p>
          <p className="leading-relaxed">{intro.summary}</p>
          <p className="text-sm"><span className="text-xs font-semibold uppercase tracking-widest text-gold">{t("intro.key")}</span><br />
            <Link to="/bible" search={{ t: tr, b, c: intro.key[0], v: intro.key[1] }} className="underline">{refLabel(books, b, intro.key[0], intro.key[1], locale)}</Link>
          </p>
        </section>
        <Link to="/bible" search={{ t: tr, b, c: 1 }} className="block rounded-xl bg-primary px-4 py-3 text-center font-semibold text-primary-foreground">{t("intro.read")}</Link>
      </AppScreen>
    );
  }

  return (
    <AppScreen title={t("intro.title")} subtitle={t("intro.subtitle")}>
      {[["intro.ot", 1, 39], ["intro.nt", 40, 66]].map(([label, from, to]) => (
        <section key={String(label)} className="space-y-2">
          <h2 className="text-xs font-semibold uppercase tracking-widest text-gold">{t(label === "intro.ot" ? "intro.ot" : "intro.nt")}</h2>
          <div className="grid gap-2 sm:grid-cols-2">
            {Array.from({ length: Number(to) - Number(from) + 1 }, (_, i) => Number(from) + i).map((n) => {
              const bk = books?.find((x) => x.num === n);
              return (
                <Link key={n} to="/introductions" search={{ b: n }} className="card-premium block min-w-0 p-3">
                  <p className="truncate font-semibold">{bk ? bookLabel(bk, locale) : `#${n}`}</p>
                  <p className="truncate text-xs text-muted-foreground">{BOOK_INTROS[n]?.theme}</p>
                </Link>
              );
            })}
          </div>
        </section>
      ))}
    </AppScreen>
  );
}
