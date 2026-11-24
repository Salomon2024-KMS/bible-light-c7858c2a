import { useState } from "react";
import { Download, RefreshCw, Smartphone } from "lucide-react";
import { toast } from "sonner";
import { Button } from "@/components/ui/button";
import { promptInstall, updateApp, useInstallState } from "@/lib/pwa-install";

/** « Installer » (when the browser offers it) and « Mettre à jour » (always) for the installed app. */
export function AppInstallCard() {
  const { canInstall, installed } = useInstallState();
  const [busy, setBusy] = useState(false);

  const install = async () => {
    const r = await promptInstall();
    if (r === "accepted") toast.success("Bible Light est installée sur votre appareil.");
    else if (r === "unavailable") toast.info("Utilisez le menu du navigateur → « Ajouter à l'écran d'accueil ».");
  };
  const update = async () => {
    if (!navigator.onLine) { toast.error("Connexion Internet nécessaire pour la mise à jour."); return; }
    setBusy(true);
    try { await updateApp(); } catch { setBusy(false); toast.error("Mise à jour impossible pour le moment."); }
  };

  return (
    <section className="card-premium space-y-3 p-4">
      <div className="flex items-center gap-2">
        <Smartphone className="h-4 w-4 text-gold" />
        <h2 className="text-sm font-semibold">Application</h2>
      </div>
      <p className="text-xs text-muted-foreground">
        {installed ? "Bible Light est installée. Touchez « Mettre à jour » pour recevoir la dernière version." : "Installez Bible Light sur votre téléphone pour l'ouvrir comme une application, même sans connexion."}
      </p>
      <div className="grid grid-cols-2 gap-2">
        <Button type="button" onClick={() => void install()} disabled={installed || (!canInstall && installed)} className="min-w-0">
          <Download className="h-4 w-4 shrink-0" /> <span className="truncate">{installed ? "Installée" : "Installer"}</span>
        </Button>
        <Button type="button" variant="secondary" onClick={() => void update()} disabled={busy} className="min-w-0">
          <RefreshCw className={`h-4 w-4 shrink-0 ${busy ? "animate-spin" : ""}`} /> <span className="truncate">Mettre à jour</span>
        </Button>
      </div>
    </section>
  );
}
