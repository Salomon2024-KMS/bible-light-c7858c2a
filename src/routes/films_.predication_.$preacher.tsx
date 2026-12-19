import { createFileRoute, Link, notFound } from "@tanstack/react-router";
import { ArrowLeft, ListVideo, BookOpen } from "lucide-react";
import { AppScreen } from "@/components/layout/AppScreen";
import { useI18n } from "@/i18n/I18nProvider";
import { PREACHERS } from "@/lib/films";

export const Route = createFileRoute("/films_/predication_/$preacher")({
  staticData: { sitemap: false },
  loader: ({ params }) => {
    const preacher = PREACHERS.find((item) => item.id === params.preacher);
    if (!preacher) throw notFound();
    return { preacher };
  },
  head: ({ loaderData }) => {
    const title = `${loaderData?.preacher.name ?? "Prédication"} | Light Films — Bible Light`;
    const description = "Playlists de prédications et analyses, organisées par thème.";
    return { meta: [
      { title }, { name: "description", content: description },
      { property: "og:title", content: title }, { property: "og:description", content: description },
      { property: "og:type", content: "website" }, { name: "twitter:card", content: "summary" },
    ] };
  },
  component: PreacherPage,
  notFoundComponent: PreacherMissing,
  errorComponent: PreacherMissing,
});

function PreacherMissing() {
  const { t } = useI18n();
  return <AppScreen title={t("films.preaching")}><Link to="/films/predication" className="text-primary underline">{t("films.preaching.back")}</Link></AppScreen>;
}

function PreacherPage() {
  const { t } = useI18n();
  const { preacher } = Route.useLoaderData();
  return (
    <AppScreen title={preacher.name} subtitle={t(preacher.titleKey)}>
      <Link to="/films/predication" className="inline-flex items-center gap-2 text-sm text-primary focus-visible:outline-2 focus-visible:outline-ring">
        <ArrowLeft className="size-4" />{t("films.preaching.back")}
      </Link>
      <div className="overflow-hidden rounded-2xl border border-border bg-card sm:grid sm:grid-cols-[minmax(0,1fr)_minmax(0,1fr)]">
        <img src={preacher.portrait} alt={preacher.name} width={600} height={450} fetchPriority="high"
          style={{ objectPosition: preacher.position }} className="aspect-[4/3] w-full object-cover" />
        <div className="flex flex-col justify-center gap-3 p-5 sm:p-8">
          <p className="text-xs font-semibold uppercase tracking-widest text-muted-foreground">{t(preacher.titleKey)}</p>
          <h2 className="font-display text-2xl font-semibold">{preacher.name}</h2>
          <p className="text-sm text-muted-foreground">{t("films.preaching.organized")}</p>
        </div>
      </div>
      <div className="grid gap-4 sm:grid-cols-2">
        {([{ key: "sermons", Icon: ListVideo }, { key: "analyses", Icon: BookOpen }] as const).map(({ key, Icon }) => (
          <section key={key} className="space-y-3 rounded-2xl border border-border bg-card p-5">
            <Icon aria-hidden="true" className="size-6 text-gold" />
            <h2 className="font-display text-lg font-semibold">{t(`films.preaching.${key}`)}</h2>
            <p className="text-sm text-muted-foreground">{t("films.preaching.empty")}</p>
          </section>
        ))}
      </div>
    </AppScreen>
  );
}