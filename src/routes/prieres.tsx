import { createFileRoute } from "@tanstack/react-router";
import { AppScreen } from "@/components/layout/AppScreen";
import { meta } from "@/components/layout/SignInGate";
import { PrayersContent, PRAYER_CATEGORIES, PRAYER_STATUSES, prayersQuery } from "@/components/prayer/PrayersContent";
import { useI18n } from "@/i18n/I18nProvider";

export { PRAYER_CATEGORIES, PRAYER_STATUSES, prayersQuery };

export const Route = createFileRoute("/prieres")({
  staticData: { sitemap: false },
  head: () => meta("Prières bibliques et journal de prière", "Prières de la Bible classées par thème et journal personnel de prière."),
  component: PrayersPage,
});

function PrayersPage() {
  const { t } = useI18n();
  return (
    <AppScreen title={t("prayer.title")} subtitle={t("prayer.subtitle")}>
      <PrayersContent />
    </AppScreen>
  );
}
