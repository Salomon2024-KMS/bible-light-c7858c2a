import { BookOpen, Crown, Headphones, ShieldCheck, Trophy } from "lucide-react";
import { Link } from "@tanstack/react-router";
import { Button } from "@/components/ui/button";
import { useI18n } from "@/i18n/I18nProvider";
import { PREMIUM_PRICE_USD, usePremium } from "@/lib/premium";

/** BIBLE LIGHT Premium offer: 5 $/month, every feature, zero ads. */
export function PremiumOfferCard({ compact = false, hideCta = false }: { compact?: boolean; hideCta?: boolean }) {
  const { t } = useI18n();
  const { premium, staff } = usePremium();
  const perks = [
    { icon: ShieldCheck, k: "premium.perk.noads" },
    { icon: Headphones, k: "premium.perk.music" },
    { icon: BookOpen, k: "premium.perk.books" },
    { icon: Trophy, k: "premium.perk.quiz" },
  ] as const;
  const active = premium || staff;
  return (
    <section className="dashboard-panel relative overflow-hidden border-gold/40">
      <p className="inline-flex items-center gap-1.5 rounded-full bg-gold/15 px-3 py-1 text-[11px] font-semibold uppercase tracking-[0.2em] text-gold"><Crown className="h-3.5 w-3.5" />BIBLE LIGHT Premium</p>
      <h2 className="mt-3 font-display text-xl font-semibold leading-snug">{t("premium.headline")}</h2>
      <p className="mt-1 text-sm text-muted-foreground">
        <span className="font-display text-2xl font-semibold text-foreground">{PREMIUM_PRICE_USD} $</span> / {t("premium.month")} · {t("premium.no_commit")}
      </p>
      {!compact && (
        <ul className="mt-4 space-y-2">
          {perks.map(({ icon: I, k }) => <li key={k} className="flex items-start gap-2 text-sm"><I className="mt-0.5 h-4 w-4 shrink-0 text-gold" />{t(k)}</li>)}
        </ul>
      )}
      {active ? (
        <p className="mt-4 rounded-xl bg-gold/15 px-3 py-2 text-sm font-medium text-gold">{staff && !premium ? t("premium.staff") : t("premium.active")}</p>
      ) : hideCta ? null : (
        <Button asChild className="mt-4 w-full"><Link to="/abonnement"><Crown className="h-4 w-4" />{t("premium.cta")}</Link></Button>
      )}
    </section>
  );
}
