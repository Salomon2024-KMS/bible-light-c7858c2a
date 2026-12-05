import { createFileRoute, Link } from "@tanstack/react-router";
import { useQuery } from "@tanstack/react-query";
import { useEffect, useState } from "react";
import { ArrowRight, MonitorPlay, Moon, Search, Sun } from "lucide-react";
import { useI18n } from "@/i18n/I18nProvider";
import { useTheme } from "@/components/theme/ThemeProvider";
import logo from "@/assets/bible-light-logo.png.asset.json";
import { booksQuery, DEFAULT_TR, LAST_READ_KEY, refLabel, stripTags, verseQuery, type Position } from "@/lib/bible";
import { IconVerse } from "@/components/ui/SacredIcons";
import { RI } from "@/components/ui/RealIcons";
import { DAILY_REFS, dayOfYearIndex } from "@/lib/daily-verses";
import { usePreferredTranslation } from "@/lib/preferred-translation";

export const Route = createFileRoute("/")({
  staticData: { sitemap: true },
  head: () => ({
    meta: [
      { title: "Bible Light — Bible gratuite hors ligne, étude et projection culte" },
      {
        name: "description",
        content:
          "Application biblique 100 % gratuite, sans publicité et hors ligne : 9 versions françaises (Segond 21, Parole Vivante, BDS, BFC, PDV, Jérusalem, LSG 1910), projection culte, dictionnaire Strong, commentaires et brochures.",
      },
      { property: "og:title", content: "Bible Light — Bible gratuite hors ligne, étude et projection culte" },
      { property: "og:url", content: "https://bible-light.lovable.app/" },
      { property: "og:type", content: "website" },
      { name: "twitter:card", content: "summary_large_image" },
      {
        property: "og:description",
        content: "Lisez la Bible gratuitement hors ligne en 9 versions françaises sans publicité, projetez vos versets au culte et étudiez avec Strong et commentaires.",
      },
    ],
    links: [{ rel: "canonical", href: "https://bible-light.lovable.app/" }],
    scripts: [
      {
        type: "application/ld+json",
        children: JSON.stringify({
          "@context": "https://schema.org",
          "@type": "WebApplication",
          name: "Bible Light",
          url: "https://bible-light.lovable.app/",
          applicationCategory: "ReferenceApplication",
          operatingSystem: "Web, Android, Windows, macOS, iOS",
          inLanguage: ["fr", "en", "es", "pt", "de", "it", "sw", "ln"],
          isAccessibleForFree: true,
          offers: {
            "@type": "Offer",
            price: "0",
            priceCurrency: "EUR",
          },
          description:
            "Application biblique gratuite sans publicité et utilisable hors ligne : 9 versions françaises embarquées (Segond 21, Bible du Semeur, Parole Vivante NT, BFC, PDV, Bible de Jérusalem, Louis Segond 1910, Darby, Martin), projection plein écran pour le culte, concordance Strong, commentaires historiques et brochures Shekinah.",
          featureList: [
            "9 versions françaises de la Bible 100 % hors ligne",
            "Gratuit et sans publicité",
            "Projection plein écran des versets pour le culte et vidéoprojecteur",
            "Interlinéaire et dictionnaire concordance Strong",
            "Commentaires bibliques historiques et encyclopédie",
            "Cantiques, livres d'étude et brochures Shekinah hors ligne",
          ],
        }),
      },
    ],
  }),
  component: Index,
});

function Index() {
  const { t, locale } = useI18n();
  const { theme, setTheme } = useTheme();
  const { data: books } = useQuery(booksQuery);
  const [last, setLast] = useState<Position | null>(null);
  const [hour, setHour] = useState<number | null>(null);
  const tr = usePreferredTranslation() || DEFAULT_TR;
  const [day, setDay] = useState(() => dayOfYearIndex());
  useEffect(() => {
    const id = setInterval(() => setDay(dayOfYearIndex()), 60_000);
    const onVis = () => setDay(dayOfYearIndex());
    document.addEventListener("visibilitychange", onVis);
    return () => { clearInterval(id); document.removeEventListener("visibilitychange", onVis); };
  }, []);
  const [b, c, v] = DAILY_REFS[day]!;
  const { data: trVerse, isLoading: trLoading } = useQuery(verseQuery(tr, b, c, v));
  const fallback = useQuery({ ...verseQuery(DEFAULT_TR, b, c, v), enabled: !trLoading && !trVerse && tr !== DEFAULT_TR });
  const verse = trVerse ?? fallback.data;
  const verseTr = trVerse ? tr : DEFAULT_TR;
  const isLoading = trLoading || fallback.isLoading && fallback.fetchStatus !== "idle";

  useEffect(() => {
    setHour(new Date().getHours());
    try {
      setLast(JSON.parse(localStorage.getItem(LAST_READ_KEY) ?? "null"));
    } catch {
      /* ignore */
    }
  }, []);

  const greetKey =
    hour === null ? "home.greeting" : hour < 5 ? "home.greet.night" : hour < 12 ? "home.greet.morning" : hour < 18 ? "home.greet.day" : "home.greet.evening";

  return (
    <div className="mx-auto w-full max-w-lg pb-28 md:max-w-3xl">
      {/* Sanctuary hero */}
      <section className="sanctuary-hero relative overflow-hidden rounded-b-[2.5rem] px-6 pb-10 pt-12">
        <div className="absolute right-5 top-5 z-10 flex items-center gap-2">
          <Link
            to="/recherche"
            aria-label={t("nav.search")}
            title={t("nav.search")}
            className="grid h-11 w-11 place-items-center rounded-full border border-gold/30 bg-card/30 transition hover:border-gold hover:text-gold"
          >
            <Search className="h-[18px] w-[18px]" strokeWidth={1.8} />
          </Link>
          <button
            type="button"
            onClick={() => setTheme(theme === "dark" ? "light" : "dark")}
            aria-label={t("profile.theme")}
            title={t("profile.theme")}
            className="grid h-11 w-11 place-items-center rounded-full border border-gold/30 bg-card/30 transition hover:border-gold hover:text-gold"
          >
            {theme === "dark" ? <Sun className="h-[18px] w-[18px]" strokeWidth={1.8} /> : <Moon className="h-[18px] w-[18px]" strokeWidth={1.8} />}
          </button>
        </div>

        <div className="relative rise-in">
          <span className="gold-ring inline-grid place-items-center rounded-[1.4rem] p-[3px]">
            <img src={logo.url} alt="Bible Light" width={68} height={68} className="h-[68px] w-[68px] rounded-[1.2rem]" />
          </span>
          <h1 className="mt-6 text-[0.68rem] font-semibold uppercase tracking-[0.35em] text-gold">{t("home.h1")}</h1>
          <p className="mt-3 font-display text-[2.4rem] leading-[1.05]">{t("home.greeting")}</p>
          <p className="sr-only">{t(greetKey as "home.greeting")}</p>
          <p className="mt-3 max-w-sm text-sm opacity-75">{t("app.tagline")}</p>

          <Link
            to="/bible"
            search={last ? { t: last.t, b: last.b, c: last.c, v: last.v } : {}}
            className="gold-ingot group mt-8 flex items-center gap-4 rounded-2xl px-5 py-4 text-gold-foreground"
          >
            <span className="grid h-12 w-12 shrink-0 place-items-center">
              <RI.bible size={48} />
            </span>
            <span className="min-w-0 flex-1">
              <span className="block text-sm font-semibold">{t("home.continue")}</span>
              <span className="block truncate text-xs opacity-75">
                {last ? refLabel(books, last.b, last.c, last.v, locale) : t("home.continue.hint")}
              </span>
            </span>
            <ArrowRight className="h-5 w-5 shrink-0 transition-transform group-hover:translate-x-1" />
          </Link>
        </div>
      </section>

      <div className="px-5">
        {/* Verse of the day — editorial tableau */}
        <section className="verse-tableau rise-in relative mt-6 overflow-hidden p-6 [animation-delay:80ms]">
          <span aria-hidden className="verse-quote">“</span>
          <div className="relative flex items-center gap-3 text-gold">
            <IconVerse size={22} />
            <p className="text-[0.68rem] font-semibold uppercase tracking-[0.25em]">{t("home.verse")}</p>
          </div>
          {isLoading ? (
            <div className="relative mt-5 space-y-2" aria-busy="true">
              <div className="shimmer-line h-4 w-full" />
              <div className="shimmer-line h-4 w-4/5" />
            </div>
          ) : verse ? (
            <>
              <blockquote className="scripture relative mt-4 text-[1.2rem] leading-relaxed">{stripTags(verse.text)}</blockquote>
              <div className="relative mt-5 flex items-center justify-between gap-3">
                <p className="font-display text-lg text-gold">{refLabel(books, b, c, v, locale)}</p>
                <div className="flex flex-wrap items-center justify-end gap-2">
                  <Link
                    to="/themes"
                    className="inline-flex items-center gap-1 rounded-full border border-border px-3 py-2 text-xs font-medium transition hover:border-gold hover:text-gold"
                  >
                    {t("themes.cta")}
                  </Link>
                  <Link
                    to="/bible"
                    search={{ t: verseTr, b, c, v }}
                    className="inline-flex items-center gap-1.5 rounded-full border border-gold/40 px-4 py-2 text-xs font-semibold transition hover:bg-gold hover:text-gold-foreground"
                  >
                    {t("home.verse.read")} <ArrowRight className="h-3.5 w-3.5" />
                  </Link>
                </div>
              </div>
            </>
          ) : (
            <p className="scripture relative mt-4 text-muted-foreground">{t("home.verse.pending")}</p>
          )}
        </section>

        <h2 className="mt-10 font-display text-2xl">{t("home.explore")}</h2>

        {/* Asymmetric bento */}
        <div className="mt-4 flex flex-col gap-2 sm:gap-2.5">
          <div className="grid grid-cols-[3fr_2fr] gap-2 sm:gap-2.5">
            <Feature to="/etude/plan" icon={RI.plan} title={t("home.plan")} hint={t("home.plan.hint")} tone="dawn" />
            <Feature to="/communaute" icon={RI.stats} title={t("stats.title")} hint={t("world.ranking")} tone="night" />
          </div>
          <div className="grid grid-cols-3 gap-2 sm:gap-2.5">
            <Feature to="/commentaires" icon={RI.commentary} title={t("home.comm")} hint={t("home.comm.hint")} tone="gold" compact />
            <Feature to="/dictionnaire" icon={RI.dictionary} title={t("home.dict")} hint={t("home.dict.hint")} tone="card" compact />
            <Feature to="/journal" icon={RI.journal} title="Journal & Prières" hint="Notes, méditations et prières" tone="gold" compact />
          </div>
          <div className="grid grid-cols-[2fr_3fr] gap-2 sm:gap-2.5">
            <Feature to="/trouver-bible" icon={RI.bible} title="Trouver une Bible" hint="Rechercher et télécharger hors ligne" tone="dawn" />
            <Feature to="/generaux" icon={RI.people} title={t("home.generals")} hint={t("home.generals.hint")} tone="night" />
          </div>
          <Feature
            to="/projection"
            icon={({ size = 40 }) => <MonitorPlay style={{ width: size * 0.78, height: size * 0.78 }} className="text-gold" strokeWidth={1.7} />}
            title={t("home.projection")}
            hint={t("home.projection.hint")}
            tone="night"
          />
        </div>
      </div>
    </div>
  );
}

function Feature({
  to,
  icon: Icon,
  title,
  hint,
  tone,
  compact,
}: {
  to: "/etude/plan" | "/communaute" | "/commentaires" | "/dictionnaire" | "/journal" | "/trouver-bible" | "/generaux" | "/projection";
  icon: (p: { size?: number }) => React.ReactElement;
  title: string;
  hint: string;
  tone: "dawn" | "night" | "gold" | "card";
  compact?: boolean;
}) {
  return (
    <Link
      to={to}
      className={`feature-card feature-${tone} group relative flex min-w-0 min-h-[7.25rem] flex-col justify-between gap-2 overflow-hidden ${compact ? "p-2.5 sm:p-4" : "p-3.5 sm:p-4"}`}
    >
      <span className={`relative grid place-items-center ${compact ? "h-8 w-8 sm:h-10 sm:w-10" : "h-10 w-10"}`}>
        <Icon size={compact ? 34 : 40} />
      </span>
      <span className="relative min-w-0">
        <span className={`block font-display leading-snug break-words hyphens-auto ${compact ? "text-[0.8rem] sm:text-lg" : "text-base sm:text-lg"}`}>{title}</span>
        <span className={`mt-0.5 block leading-snug opacity-70 line-clamp-2 ${compact ? "text-[0.62rem] sm:text-[0.7rem]" : "text-[0.7rem]"}`}>{hint}</span>
      </span>
      <ArrowRight className="absolute right-4 top-5 h-4 w-4 opacity-0 transition-all group-hover:translate-x-0.5 group-hover:opacity-60" />
    </Link>
  );
}
