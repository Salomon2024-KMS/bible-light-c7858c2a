import { useState } from "react";
import { useMutation, useQuery, useQueryClient } from "@tanstack/react-query";
import { useServerFn } from "@tanstack/react-start";
import { toast } from "sonner";
import { Button } from "@/components/ui/button";
import { Input } from "@/components/ui/input";
import { adminListSubscriptions, adminSubscriptionAction } from "@/lib/billing.functions";
import { PREMIUM_PRICE_USD } from "@/lib/premium";

type Act = { action: "grant" | "lifetime" | "cancel" | "revoke" | "refresh"; userId?: string; email?: string; days?: number; note?: string };

export function SubscriptionsAdmin({ canEdit, superAdmin = false }: { canEdit: boolean; superAdmin?: boolean }) {
  const qc = useQueryClient();
  const list = useServerFn(adminListSubscriptions);
  const act = useServerFn(adminSubscriptionAction);
  const q = useQuery({ queryKey: ["adm-subs"], queryFn: () => list() });
  const m = useMutation({
    mutationFn: (d: Act) => act({ data: d }),
    onSuccess: () => { toast.success("Mis à jour"); qc.invalidateQueries({ queryKey: ["adm-subs"] }); },
    onError: (e) => toast.error((e as Error).message),
  });
  const [email, setEmail] = useState("");
  const [lifeEmail, setLifeEmail] = useState("");
  const [days, setDays] = useState(30);

  const rows = q.data ?? [];
  const isActive = (r: (typeof rows)[number]) => r.status === "active" && (!r.periodEnd || new Date(r.periodEnd) > new Date());
  const active = rows.filter(isActive);
  const paying = active.filter((r) => r.provider === "google_play");
  const churned = rows.filter((r) => !isActive(r)).length;

  return (
    <div className="space-y-5">
      {superAdmin && (
        <form className="card-premium space-y-2 border-gold p-4" onSubmit={(e) => { e.preventDefault(); if (confirm(`Accorder la Grâce Premium à vie à ${lifeEmail} ?`)) m.mutate({ action: "lifetime", email: lifeEmail }, { onSuccess: () => setLifeEmail("") }); }}>
          <p className="font-semibold text-gold">Grâce Premium à vie</p>
          <p className="text-xs text-muted-foreground">L'utilisateur devient Premium sans payer, sans date de fin.</p>
          <div className="flex flex-wrap gap-2">
            <Input className="flex-1" type="email" required placeholder="adresse@email.com" value={lifeEmail} onChange={(e) => setLifeEmail(e.target.value)} />
            <Button type="submit" disabled={m.isPending}>Valider à vie</Button>
          </div>
        </form>
      )}
      <div className="grid grid-cols-3 gap-3">
        {[["Abonnés actifs", active.length], ["Revenu mensuel estimé", `${paying.filter((r) => r.autoRenewing).length * PREMIUM_PRICE_USD} $`], ["Résiliés / expirés", churned]].map(([l, v]) => (
          <div key={String(l)} className="card-premium p-4"><p className="text-xs text-muted-foreground">{l}</p><p className="font-display text-2xl font-semibold">{v}</p></div>
        ))}
      </div>
      <p className="text-xs text-muted-foreground">Le revenu estimé compte les abonnements Google Play en renouvellement automatique (avant commission Google).</p>

      {canEdit && (
        <form className="card-premium flex flex-wrap items-end gap-2 p-4" onSubmit={(e) => { e.preventDefault(); m.mutate({ action: "grant", email, days }); }}>
          <div className="flex-1"><p className="mb-1 text-xs">Offrir Premium (e-mail)</p><Input type="email" required value={email} onChange={(e) => setEmail(e.target.value)} /></div>
          <div className="w-24"><p className="mb-1 text-xs">Jours</p><Input type="number" min={1} value={days} onChange={(e) => setDays(Number(e.target.value))} /></div>
          <Button type="submit" disabled={m.isPending}>Offrir</Button>
        </form>
      )}


      {q.isLoading ? <p className="text-sm">Chargement…</p> : q.error ? <p className="text-sm text-destructive">{(q.error as Error).message}</p> : !rows.length ? <p className="card-premium p-5 text-sm text-muted-foreground">Aucun abonnement pour le moment.</p> : (
        <div className="space-y-2">
          {rows.map((r) => (
            <div key={r.userId} className="card-premium space-y-2 p-4 text-sm">
              <div className="flex flex-wrap justify-between gap-2">
                <strong>{r.email}</strong>
                <span className={isActive(r) ? "text-gold" : "text-muted-foreground"}>{isActive(r) ? "Actif" : r.status} · {r.provider === "google_play" ? "Google Play" : "Offert"}</span>
              </div>
              <p className="text-xs text-muted-foreground">
                {r.periodEnd ? `${r.autoRenewing ? "Renouvellement" : "Fin"} : ${new Date(r.periodEnd).toLocaleDateString()}` : "Grâce Premium à vie"}{r.note ? ` · ${r.note}` : ""}
              </p>
              {canEdit && (
                <div className="flex flex-wrap gap-2">
                  {r.hasToken && <Button size="sm" variant="outline" disabled={m.isPending} onClick={() => m.mutate({ action: "refresh", userId: r.userId })}>Vérifier Google Play</Button>}
                  {isActive(r) && r.autoRenewing && <Button size="sm" variant="outline" disabled={m.isPending} onClick={() => confirm("Arrêter le renouvellement ? L'accès reste jusqu'à la fin de la période payée.") && m.mutate({ action: "cancel", userId: r.userId })}>Désabonner</Button>}
                  {isActive(r) && <Button size="sm" variant="destructive" disabled={m.isPending} onClick={() => confirm("Retirer l'accès Premium immédiatement ?") && m.mutate({ action: "revoke", userId: r.userId })}>Retirer l'accès</Button>}
                </div>
              )}
            </div>
          ))}
        </div>
      )}
    </div>
  );
}
