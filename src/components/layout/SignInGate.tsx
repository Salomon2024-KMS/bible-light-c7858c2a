import { Link } from "@tanstack/react-router";
import type { ReactNode } from "react";
import { useAuth } from "@/hooks/useAuth";
import { useI18n } from "@/i18n/I18nProvider";
import { PageLoader } from "@/components/layout/PageLoader";

/** Renders children for signed-in readers, otherwise an inline sign-in invitation. */
export function SignInGate({ children }: { children: ReactNode }) {
  const { user, ready } = useAuth();
  const { t } = useI18n();
  if (!ready) return <PageLoader />;
  if (!user)
    return (
      <div className="card-premium p-5 text-sm">
        {t("space.signin")}{" "}
        <Link to="/auth" className="font-semibold text-gold">{t("space.signin_cta")}</Link>
      </div>
    );
  return <>{children}</>;
}

export const meta = (title: string, description: string) => ({
  meta: [
    { title: `${title} — Bible Light` },
    { name: "description", content: description },
    { property: "og:title", content: `${title} — Bible Light` },
    { property: "og:description", content: description },
    { property: "og:type", content: "website" },
    { name: "twitter:card", content: "summary" },
  ],
});
