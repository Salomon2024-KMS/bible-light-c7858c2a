import { createFileRoute } from "@tanstack/react-router";
import { AppScreen } from "@/components/layout/AppScreen";

export const Route = createFileRoute("/confidentialite")({
  staticData: { sitemap: true },
  head: () => ({
    meta: [
      { title: "Politique de confidentialité et mentions légales — Bible Light" },
      { name: "description", content: "Données collectées, droits des utilisateurs et mentions légales de l'application Bible Light." },
      { property: "og:title", content: "Confidentialité et mentions légales — Bible Light" },
      { property: "og:description", content: "Comment Bible Light protège vos données et qui édite l'application." },
      { property: "og:type", content: "article" },
      { name: "twitter:card", content: "summary" },
    ],
  }),
  component: PrivacyPage,
});

const sections: { h: string; p: string[] }[] = [
  { h: "Mentions légales", p: [
    "Éditeur et responsable de publication : Salomon Kasongo-Mulongo.",
    "Contact : salomonkasongomulongo8@gmail.com.",
    "Hébergement : Lovable (infrastructure cloud).",
  ] },
  { h: "Données collectées", p: [
    "Compte : adresse e-mail et nom (facultatif).",
    "Contenus personnels : notes, favoris, surlignages, progression, plans, journal, prières, versets à mémoriser et conversations avec l'assistant IA.",
    "Aucune revente de vos données personnelles.",
  ] },
  { h: "Publicité", p: [
    "La version gratuite affiche des publicités fournies par Google Ad Manager (Google LLC) : vidéos récompensées pour débloquer la méditation ou le repêchage du quiz, et pauses publicitaires dans les cantiques et livres d'étude.",
    "Pour diffuser et mesurer ces annonces, Google peut utiliser des cookies, l'identifiant publicitaire de l'appareil, l'adresse IP et des informations techniques. Voir la politique de Google : policies.google.com/technologies/ads.",
    "Vous pouvez limiter la personnalisation des annonces dans les paramètres de votre appareil ou sur adssettings.google.com.",
    "L'abonnement Premium (5 $ par mois) supprime toutes les publicités.",
  ] },
  { h: "Finalités", p: [
    "Fournir le service, synchroniser vos contenus entre vos appareils et répondre à vos questions via l'assistant IA.",
    "Les questions posées à l'assistant sont transmises à un fournisseur d'IA uniquement pour générer la réponse.",
    "Financer l'application gratuite grâce à la publicité.",
  ] },
  { h: "Stockage local", p: [
    "Vos préférences (langue, thème, consentement) et les livres téléchargés hors ligne sont conservés sur votre appareil.",
  ] },
  { h: "Vos droits", p: [
    "Vous pouvez à tout moment exporter vos données ou supprimer définitivement votre compte depuis Profil → « Mes données et confidentialité ».",
    "Pour toute autre demande (accès, rectification, opposition), écrivez à l'adresse de contact ci-dessus.",
  ] },
  { h: "Textes bibliques et sources", p: [
    "Chaque traduction et ressource est affichée avec sa licence et son auteur. Les traductions en kikongo et tshiluba sont des traductions automatiques par IA.",
  ] },
];

function PrivacyPage() {
  return (
    <AppScreen title="Confidentialité" subtitle="Politique de confidentialité et mentions légales">
      {sections.map((s) => (
        <section key={s.h} className="card-premium space-y-2 p-5">
          <h2 className="font-semibold text-foreground">{s.h}</h2>
          {s.p.map((t) => <p key={t} className="text-sm text-muted-foreground">{t}</p>)}
        </section>
      ))}
      <p className="px-1 text-xs text-muted-foreground">Dernière mise à jour : septembre 2026.</p>
    </AppScreen>
  );
}
