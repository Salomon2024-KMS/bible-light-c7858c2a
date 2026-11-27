import { useEffect, useState } from "react";
import { useLocation } from "@tanstack/react-router";
import { BookOpen, Compass, LayoutGrid, Settings2, Sparkles } from "lucide-react";
import { Button } from "@/components/ui/button";
import { useI18n } from "@/i18n/I18nProvider";
import type { TranslationKey } from "@/i18n/locales";
import { isMobileApp } from "@/lib/mobile-app";
import { CONSENT_EVENT } from "./ConsentBanner";

const KEY = "biblelight_guide_seen";
const CONSENT = "bible-light.consent";
const EVENT = "biblelight:guide";

const steps = [
  { n: 1, icon: BookOpen },
  { n: 2, icon: Settings2 },
  { n: 3, icon: Compass },
  { n: 4, icon: LayoutGrid },
  { n: 5, icon: Sparkles },
] as const;

/** Shown once on first app entry (after consent); replayable from Profil. */
export function FirstLaunchGuide() {
  const { t } = useI18n();
  const location = useLocation();
  const [open, setOpen] = useState(false);
  const [i, setI] = useState(0);
  const blocked = location.pathname === "/auth" || location.pathname.startsWith("/admin");

  useEffect(() => {
    const check = () => {
      if (blocked || localStorage.getItem(KEY)) return;
      if (isMobileApp) {
        localStorage.setItem(KEY, "1");
        setOpen(true);
      } else if (localStorage.getItem(CONSENT)) {
        setOpen(true);
      }
    };
    check();
    const replay = () => { setI(0); setOpen(true); };
    window.addEventListener(CONSENT_EVENT, check);
    window.addEventListener(EVENT, replay);
    return () => {
      window.removeEventListener(CONSENT_EVENT, check);
      window.removeEventListener(EVENT, replay);
    };
  }, [blocked]);

  if (!open || blocked) return null;

  const close = () => { localStorage.setItem(KEY, "1"); setOpen(false); };
  const step = steps[i] ?? steps[0];
  const Icon = step.icon;
  const last = i === steps.length - 1;

  return (
    <div className="fixed inset-0 z-[60] flex items-end justify-center bg-background/70 p-3 pb-24 sm:items-center sm:pb-3" role="dialog" aria-modal="true">
      <div className="w-full max-w-md rounded-2xl border border-gold/40 bg-card p-5 text-card-foreground">
        <div className="flex items-center justify-between">
          <span className="grid h-11 w-11 place-items-center rounded-full border border-gold/50 text-gold">
            <Icon className="h-5 w-5" />
          </span>
          <button type="button" onClick={close} className="text-sm text-muted-foreground hover:text-foreground">
            {t("guide.skip")}
          </button>
        </div>
        <h2 className="mt-4 font-display text-xl font-semibold text-gold">{t(`guide.${step.n}.title` as TranslationKey)}</h2>
        <p className="mt-2 text-sm leading-relaxed">{t(`guide.${step.n}.body` as TranslationKey)}</p>
        <div className="mt-5 flex items-center justify-between gap-2">
          <div className="flex gap-1.5">
            {steps.map((s, k) => (
              <span key={s.n} className={`h-1.5 rounded-full ${k === i ? "w-5 bg-gold" : "w-1.5 bg-border"}`} />
            ))}
          </div>
          <div className="flex gap-2">
            {i > 0 ? <Button variant="ghost" onClick={() => setI(i - 1)}>‹ {t("guide.prev")}</Button> : null}
            <Button onClick={() => (last ? close() : setI(i + 1))}>{last ? t("guide.done") : `${t("guide.next")} ›`}</Button>
          </div>
        </div>
      </div>
    </div>
  );
}

export function ReplayGuideButton() {
  const { t } = useI18n();
  return (
    <Button variant="outline" className="w-full" onClick={() => window.dispatchEvent(new Event(EVENT))}>
      <Compass className="mr-2 h-4 w-4" /> {t("guide.replay")}
    </Button>
  );
}
