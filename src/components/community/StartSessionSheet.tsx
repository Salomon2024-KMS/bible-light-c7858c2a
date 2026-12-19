import { useState } from "react";
import { useNavigate } from "@tanstack/react-router";
import type { User } from "@supabase/supabase-js";
import { toast } from "sonner";
import { Mic, Radio } from "lucide-react";
import { Drawer, DrawerContent, DrawerDescription, DrawerHeader, DrawerTitle } from "@/components/ui/drawer";
import { useI18n } from "@/i18n/I18nProvider";
import { supabase } from "@/integrations/supabase/client";
import { ensureLiveRoom } from "@/lib/live-room";
import type { SessionKind } from "@/lib/community";

/** Every member may open a voice discussion; only administrators also see the live-service choice. */
export function StartSessionSheet({ open, onOpenChange, community, user, canStartLive }: {
  open: boolean;
  onOpenChange: (open: boolean) => void;
  community: { id: string; name: string };
  user: User;
  canStartLive: boolean;
}) {
  const { t } = useI18n();
  const navigate = useNavigate();
  const [busy, setBusy] = useState<SessionKind | null>(null);

  const start = async (kind: SessionKind) => {
    if (busy) return;
    setBusy(kind);
    try {
      if (kind === "voice") {
        const { data, error } = await supabase.rpc("create_call_room", { p_title: community.name, p_listed: false });
        const room = data as { id?: string; code?: string } | null;
        if (error || !room?.id || !room.code) throw error ?? new Error("room");
        const linked = await supabase.rpc("start_community_session", { p_community: community.id, p_kind: "voice", p_room: room.id });
        if (linked.error) throw linked.error;
        onOpenChange(false);
        void navigate({ to: "/appels/$code", params: { code: room.code } });
      } else {
        const room = await ensureLiveRoom(user.id, community.name);
        const linked = await supabase.rpc("start_community_session", { p_community: community.id, p_kind: "live", p_room: room.id });
        if (linked.error) throw linked.error;
        onOpenChange(false);
        toast(t("community.startLiveHint"), { duration: 8000 });
        void navigate({ to: "/projection/studio" });
      }
    } catch { toast.error(t("community.startError")); }
    finally { setBusy(null); }
  };

  const choice = "grid grid-cols-[auto_minmax(0,1fr)] items-center gap-4 rounded-2xl border border-border bg-card p-4 text-left transition-colors hover:border-primary focus-visible:outline-2 focus-visible:outline-primary disabled:opacity-60";
  return (
    <Drawer open={open} onOpenChange={onOpenChange} shouldScaleBackground={false}>
      <DrawerContent>
        <DrawerHeader>
          <DrawerTitle>{t("community.start")}</DrawerTitle>
          <DrawerDescription>{community.name}</DrawerDescription>
        </DrawerHeader>
        <div className="mx-auto grid w-full max-w-lg gap-3 px-4 pb-8">
          <button type="button" className={choice} disabled={busy !== null} onClick={() => void start("voice")}>
            <span className="grid size-12 place-items-center rounded-full bg-call text-call-foreground"><Mic /></span>
            <span className="min-w-0">
              <span className="block font-semibold">{t("community.startVoice")}</span>
              <span className="block text-sm text-muted-foreground">{t("community.startVoiceDesc")}</span>
            </span>
          </button>
          {canStartLive && (
            <button type="button" className={choice} disabled={busy !== null} onClick={() => void start("live")}>
              <span className="grid size-12 place-items-center rounded-full bg-live text-live-foreground"><Radio /></span>
              <span className="min-w-0">
                <span className="block font-semibold">{t("community.startLive")}</span>
                <span className="block text-sm text-muted-foreground">{t("community.startLiveDesc")}</span>
              </span>
            </button>
          )}
        </div>
      </DrawerContent>
    </Drawer>
  );
}
