import { useState, type FormEvent } from "react";
import { createFileRoute, Link } from "@tanstack/react-router";
import { AppScreen } from "@/components/layout/AppScreen";
import { Button } from "@/components/ui/button";
import { Input } from "@/components/ui/input";
import { useI18n } from "@/i18n/I18nProvider";

const CONTACT_EMAIL = "salomonkasongomulongo8@gmail.com";

export const Route = createFileRoute("/suppression-compte")({
  staticData: { sitemap: true },
  head: () => ({
    meta: [
      { title: "Suppression de compte et données — Bible Light" },
      { name: "description", content: "Comment supprimer définitivement votre compte Bible Light (KMS Prod 7) et toutes vos données associées." },
      { property: "og:title", content: "Suppression de compte — Bible Light" },
      { property: "og:description", content: "Demandez la suppression de votre compte Bible Light et de toutes vos données personnelles." },
      { property: "og:type", content: "article" },
      { name: "twitter:card", content: "summary" },
    ],
  }),
  component: DeleteAccountPage,
});

function DeleteAccountPage() {
  const { t } = useI18n();
  const [email, setEmail] = useState("");
  const [error, setError] = useState("");
  const [submitted, setSubmitted] = useState(false);

  function handleSubmit(e: FormEvent) {
    e.preventDefault();
    const cleaned = email.trim();
    if (!cleaned || !/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(cleaned)) {
      setError(t("deleteAccount.web.invalid"));
      setSubmitted(false);
      return;
    }
    setError("");
    setSubmitted(true);
    const subject = encodeURIComponent("Demande de suppression de compte — Bible Light");
    const body = encodeURIComponent(
      `Bonjour,\n\nJe souhaite demander la suppression définitive de mon compte Bible Light ainsi que toutes les données associées.\n\nAdresse e-mail du compte : ${cleaned}\n\nMerci.`,
    );
    window.location.href = `mailto:${CONTACT_EMAIL}?subject=${subject}&body=${body}`;
  }

  return (
    <AppScreen title={t("deleteAccount.title")} subtitle={t("deleteAccount.subtitle")}>
      <section className="space-y-3 border-b border-border py-5">
        <h2 className="font-semibold text-foreground">{t("deleteAccount.inApp.title")}</h2>
        <p className="text-sm text-muted-foreground">{t("deleteAccount.inApp.body")}</p>
        <Button asChild variant="outline" size="sm">
          <Link to="/profil" search={{ tab: "settings" }}>
            {t("deleteAccount.inApp.cta")}
          </Link>
        </Button>
      </section>

      <section className="space-y-3 border-b border-border py-5">
        <h2 className="font-semibold text-foreground">{t("deleteAccount.web.title")}</h2>
        <p className="text-sm text-muted-foreground">{t("deleteAccount.web.body")}</p>
        <form onSubmit={handleSubmit} className="space-y-3 max-w-md" noValidate>
          <div className="space-y-1.5">
            <label htmlFor="delete-account-email" className="text-sm font-medium text-foreground">
              {t("deleteAccount.web.label")}
            </label>
            <Input
              id="delete-account-email"
              type="email"
              value={email}
              onChange={(e) => {
                setEmail(e.target.value);
                if (error) setError("");
              }}
              placeholder={t("deleteAccount.web.placeholder")}
              autoComplete="email"
            />
            {error && <p className="text-xs text-destructive">{error}</p>}
          </div>
          <Button type="submit" size="sm">{t("deleteAccount.web.submit")}</Button>
          {submitted && (
            <p className="text-sm text-foreground bg-muted/50 rounded-md p-3">
              {t("deleteAccount.web.sent")}
            </p>
          )}
        </form>
      </section>

      <section className="space-y-2 border-b border-border py-5">
        <h2 className="font-semibold text-foreground">{t("deleteAccount.data.title")}</h2>
        <p className="text-sm text-muted-foreground">{t("deleteAccount.data.deleted")}</p>
        <p className="text-sm text-muted-foreground">{t("deleteAccount.data.retention")}</p>
        <p className="text-sm text-muted-foreground">{t("deleteAccount.data.local")}</p>
      </section>

      <div className="py-4">
        <Link to="/confidentialite" className="text-sm text-primary underline">
          {t("deleteAccount.privacyLink")}
        </Link>
      </div>
    </AppScreen>
  );
}