import { useEffect, useState } from "react";
import { Globe, Images } from "lucide-react";
import { Button } from "@/components/ui/button";
import { useI18n } from "@/i18n/I18nProvider";
import type { BackgroundSource } from "@/lib/backgrounds";

/** Shared source switch; changing source never changes the chosen background. */
export function VisualSourceButtons({ value, onChange }: {
  value: BackgroundSource;
  onChange: (source: BackgroundSource) => void;
}) {
  const { t } = useI18n();
  const [online, setOnline] = useState(true);
  useEffect(() => {
    const update = () => setOnline(navigator.onLine);
    update();
    window.addEventListener("online", update);
    window.addEventListener("offline", update);
    return () => {
      window.removeEventListener("online", update);
      window.removeEventListener("offline", update);
    };
  }, []);
  return <div className="space-y-2">
    <div className="grid grid-cols-2 gap-2">
      {(["embedded", "online"] as const).map((source) => <Button
        key={source} type="button" aria-pressed={value === source}
        variant={value === source ? "secondary" : "outline"}
        className="h-auto min-h-10 min-w-0 gap-1.5 whitespace-normal px-2 py-2 text-xs"
        onClick={() => onChange(source)}
      >
        {source === "embedded" ? <Images className="size-4 shrink-0" /> : <Globe className="size-4 shrink-0" />}
        {t(`visuals.${source}`)}
      </Button>)}
    </div>
    <p role="status" className="text-xs text-muted-foreground">
      {t(value === "embedded" ? "visuals.embeddedHelp" : online ? "visuals.onlineHelp" : "visuals.offline")}
    </p>
  </div>;
}