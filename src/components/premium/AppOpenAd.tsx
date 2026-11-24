import { useEffect, useRef } from "react";
import { usePremium } from "@/lib/premium";
import { nativeAppOpen } from "@/lib/admob";

/** Launch ad (Android app only). Never shown to Premium subscribers or staff; invisible on the web. */
export function AppOpenAd() {
  const { adFree, ready } = usePremium();
  const done = useRef(false);
  useEffect(() => {
    if (done.current || !ready || adFree) return;
    done.current = true;
    void nativeAppOpen();
  }, [ready, adFree]);
  return null;
}
