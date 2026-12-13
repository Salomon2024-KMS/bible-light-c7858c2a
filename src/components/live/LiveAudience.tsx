import { Users } from "lucide-react";
import { Popover, PopoverContent, PopoverTrigger } from "@/components/ui/popover";
import { useI18n } from "@/i18n/I18nProvider";
import type { LiveMember } from "@/lib/live-chat";

/** YouTube-style "LIVE • N" pill; a tap lists everyone following the service. */
export function LiveAudience({ members, onAir, hostName, onToggleRegie }: { members: LiveMember[]; onAir: boolean; hostName: string; onToggleRegie?: ((member: LiveMember) => void) | undefined }) {
  const { t } = useI18n();
  const connected = onAir ? members : [];
  return (
    <Popover>
      <PopoverTrigger asChild>
        <button type="button" className="inline-flex items-center gap-2 rounded-md bg-live px-2.5 py-1 text-xs font-bold text-live-foreground shadow-sm"
          aria-label={t("live.audienceOpen").replace("{n}", String(connected.length))}>
          {onAir && <span className="live-blink size-2 rounded-full bg-live-foreground" aria-hidden="true" />}
          {t(onAir ? "live.onAir" : "live.ready")} • <Users size={14} aria-hidden="true" />{connected.length}
        </button>
      </PopoverTrigger>
      <PopoverContent align="end" className="w-72">
        <h2 className="mb-2 text-sm font-semibold">{t("live.audienceTitle").replace("{n}", String(connected.length))}</h2>
        <ul className="max-h-72 space-y-1 overflow-y-auto text-sm">
          <li className="flex items-center justify-between gap-2"><span className="min-w-0 truncate">🎙️ {hostName}</span><span className="shrink-0 text-xs text-muted-foreground">{t("live.role.host")}</span></li>
          {connected.map((m) => (
            <li key={m.user_id} className="flex items-center justify-between gap-2">
              <span className="min-w-0 truncate">{m.role === "regie" ? "🎛️" : "👤"} {m.display_name || t("live.role.viewer")}</span>
              {onToggleRegie ? (
                <button type="button" className="shrink-0 rounded-sm border border-border px-1.5 py-0.5 text-xs" onClick={() => onToggleRegie(m)}>
                  {t(m.role === "regie" ? "live.removeRegie" : "live.makeRegie")}
                </button>
              ) : <span className="shrink-0 text-xs text-muted-foreground">{t(m.role === "regie" ? "live.role.operator" : "live.role.viewer")}</span>}
            </li>
          ))}
          {connected.length === 0 && <li className="text-muted-foreground">{t("live.audienceEmpty")}</li>}
        </ul>
      </PopoverContent>
    </Popover>
  );
}
