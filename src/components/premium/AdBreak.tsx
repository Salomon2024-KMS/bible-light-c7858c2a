import { useEffect, useState } from "react";
import { Crown, Megaphone } from "lucide-react";
import { Dialog, DialogContent, DialogHeader, DialogTitle, DialogDescription } from "@/components/ui/dialog";
import { Button } from "@/components/ui/button";
import { useI18n } from "@/i18n/I18nProvider";
import { PremiumOfferCard } from "./PremiumOfferCard";
import { hasRealAds, showRewardedAd } from "@/lib/rewarded-ad";

/**
 * Ad break placeholder: a countdown slot where the ad network (AdMob) will render.
 * `onDone` fires once the countdown completes (reward granted).
 */
export function AdBreak({ open, onDone, onClose, seconds = 5, reward }: { open: boolean; onDone: () => void; onClose?: () => void; seconds?: number; reward?: string }) {
  const { t } = useI18n();
  const [left, setLeft] = useState(seconds);
  const [offer, setOffer] = useState(false);
  const [real, setReal] = useState(false);
  useEffect(() => {
    if (!open) return;
    setLeft(seconds);
    setOffer(false);
    let id: ReturnType<typeof setInterval> | undefined;
    let alive = true;
    const countdown = () => { id = setInterval(() => setLeft((l) => (l <= 1 ? (clearInterval(id), 0) : l - 1)), 1000); };
    if (hasRealAds()) {
      setReal(true);
      void showRewardedAd().then((r) => {
        if (!alive) return;
        setReal(false);
        if (r === "granted") onDone();
        else if (r === "closed" && onClose) onClose();
        else countdown();
      });
    } else countdown();
    return () => { alive = false; if (id) clearInterval(id); };
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [open, seconds]);
  if (real) return null;
  return (
    <Dialog open={open} onOpenChange={(o) => { if (!o && left === 0) (onClose ?? onDone)(); }}>
      <DialogContent className="max-w-sm">
        <DialogHeader>
          <DialogTitle className="flex items-center gap-2 font-display"><Megaphone className="h-5 w-5 text-gold" />{t("ad.title")}</DialogTitle>
          <DialogDescription>{reward ?? t("ad.hint")}</DialogDescription>
        </DialogHeader>
        {offer ? <PremiumOfferCard compact /> : (
          <div className="grid aspect-video place-items-center rounded-2xl border border-dashed border-border bg-secondary text-center text-sm text-muted-foreground">
            <p>{t("ad.slot")}<br /><span className="font-display text-3xl text-foreground">{left > 0 ? left : "✓"}</span></p>
          </div>
        )}
        <div className="flex flex-col gap-2">
          <Button disabled={left > 0} onClick={onDone} className="w-full">{left > 0 ? `${t("ad.wait")} ${left}s` : t("ad.continue")}</Button>
          {!offer && <Button variant="ghost" onClick={() => setOffer(true)} className="w-full text-gold"><Crown className="h-4 w-4" />{t("premium.remove_ads")}</Button>}
        </div>
      </DialogContent>
    </Dialog>
  );
}
