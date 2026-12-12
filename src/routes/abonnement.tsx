import { useState } from "react";
import { createFileRoute, Link } from "@tanstack/react-router";
import { useQuery, useQueryClient } from "@tanstack/react-query";
import { useServerFn } from "@tanstack/react-start";
import { toast } from "sonner";
import { Crown, ExternalLink, RotateCcw } from "lucide-react";
import { Button } from "@/components/ui/button";
import { PremiumOfferCard } from "@/components/premium/PremiumOfferCard";
import { useAuth } from "@/hooks/useAuth";
import { useI18n } from "@/i18n/I18nProvider";
import { mySubscription, verifyPlayPurchase } from "@/lib/billing.functions";
import { buyPremium, playBillingAvailable, PLAY_MANAGE_URL, PLAY_STORE_URL, restorePremium } from "@/lib/play-billing";

export const Route = createFileRoute("/abonnement")({
  staticData: { sitemap: true },
  head: () => ({
    meta: [
      { title: "Abonnement Premium — Bible Light" },
      { name: "description", content: "BIBLE LIGHT Premium : 5 $ par mois, sans publicité, annulable à tout moment via Google Play." },
      { property: "og:title", content: "Abonnement Premium — Bible Light" },
      { property: "og:description", content: "Lisez, méditez et étudiez sans publicité pour 5 $ par mois." },
      { property: "og:type", content: "website" },
      { name: "twitter:card", content: "summary" },
    ],
  }),
  component: SubscribePage,
});

function SubscribePage() {
  const { t } = useI18n();
  const { user } = useAuth();
  const qc = useQueryClient();
  const verify = useServerFn(verifyPlayPurchase);
  const mine = useServerFn(mySubscription);
  const sub = useQuery({ queryKey: ["my-sub", user?.id], queryFn: () => mine(), enabled: !!user });
  const [busy, setBusy] = useState(false);
  const native = playBillingAvailable();

  const onToken = async (token: string) => {
    const r = await verify({ data: { token } });
    await Promise.all([qc.invalidateQueries({ queryKey: ["premium"] }), qc.invalidateQueries({ queryKey: ["my-sub"] })]);
    if (r.status === "active") toast.success(t("sub.success"));
  };
  const run = async (fn: typeof buyPremium) => {
    setBusy(true);
    try { await fn(onToken, user?.id); } catch (e) { toast.error((e as Error).message || t("sub.failed")); } finally { setBusy(false); }
  };

  const s = sub.data;
  const active = s?.status === "active" && (!s.current_period_end || new Date(s.current_period_end) > new Date());

  return (
    <div className="mx-auto max-w-xl space-y-5 px-4 py-6">
      <h1 className="font-display text-2xl font-semibold">{t("sub.title")}</h1>
      <PremiumOfferCard compact={false} hideCta />
      <section className="card-premium space-y-3 p-5 text-sm">
        <p className="text-muted-foreground">{t("sub.recurring")}</p>
        {active && s?.current_period_end ? (
          <p>{s.auto_renewing ? t("sub.renews") : t("sub.ends")} : <strong>{new Date(s.current_period_end).toLocaleDateString()}</strong></p>
        ) : null}
        {!user ? (
          <Link to="/auth" className="block font-semibold text-gold">{t("sub.signin")} →</Link>
        ) : native ? (
          <div className="space-y-2">
            {!active && <Button className="w-full" disabled={busy} onClick={() => run(buyPremium)}><Crown className="h-4 w-4" />{busy ? t("sub.processing") : t("sub.buy")}</Button>}
            <Button variant="outline" className="w-full" disabled={busy} onClick={() => run(restorePremium)}><RotateCcw className="h-4 w-4" />{t("sub.restore")}</Button>
          </div>
        ) : (
          <div className="space-y-2">
            <p>{t("sub.android_only")}</p>
            <a href={PLAY_STORE_URL} target="_blank" rel="noreferrer" className="inline-flex items-center gap-1 font-semibold text-gold">{t("sub.get_app")}<ExternalLink className="h-3.5 w-3.5" /></a>
          </div>
        )}
        {active && s?.provider === "google_play" ? (
          <a href={PLAY_MANAGE_URL} target="_blank" rel="noreferrer" className="inline-flex items-center gap-1 font-semibold text-gold">{t("sub.manage")}<ExternalLink className="h-3.5 w-3.5" /></a>
        ) : null}
      </section>
    </div>
  );
}
