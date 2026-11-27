import { useEffect, useState } from "react";
import { useLocation } from "@tanstack/react-router";
import { Button } from "@/components/ui/button";
import { useI18n } from "@/i18n/I18nProvider";
import { isMobileApp } from "@/lib/mobile-app";

const KEY = "bible-light.consent";
export const CONSENT_EVENT = "biblelight:consent";

export function ConsentBanner() {
  const { t } = useI18n();
  const location = useLocation();
  const [show, setShow] = useState(false);
  useEffect(() => {
    if (!isMobileApp) setShow(!localStorage.getItem(KEY));
  }, []);
  if (isMobileApp || !show || location.pathname === "/auth") return null;
  return (
    <div className="fixed inset-x-3 bottom-24 z-50 mx-auto max-w-lg rounded-2xl border border-border bg-card p-4 text-sm text-card-foreground shadow-lg">
      <p>{t("consent.text")}</p>
      <Button
        onClick={() => {
          localStorage.setItem(KEY, new Date().toISOString());
          setShow(false);
          window.dispatchEvent(new Event(CONSENT_EVENT));
        }}
        className="mt-3"
      >
        {t("consent.accept")}
      </Button>
    </div>
  );
}
