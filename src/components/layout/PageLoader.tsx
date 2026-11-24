import logo from "@/assets/bible-light-logo.png.asset.json";
import { useI18n } from "@/i18n/I18nProvider";

/** Full-section loading state: Bible Light logo with a soft pulse, consistent with the splash screen. */
export function PageLoader({ label }: { label?: string }) {
  const { t } = useI18n();
  return (
    <div role="status" aria-live="polite" className="grid place-items-center py-16">
      <div className="flex flex-col items-center gap-4">
        <img
          src={logo.url}
          alt=""
          className="h-16 w-16 animate-pulse rounded-[22%] object-cover shadow-md"
        />
        <p className="text-sm text-muted-foreground">{label ?? t("common.loading")}</p>
      </div>
    </div>
  );
}
