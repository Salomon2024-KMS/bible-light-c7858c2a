import { createFileRoute, Link } from "@tanstack/react-router";
import { LiveAudience } from "@/components/live/LiveAudience";
import { LiveChat } from "@/components/live/LiveChat";
import { liveDisplayName, useLiveAudience, useLiveMembers, useLivePresence, useLiveRoomStatus } from "@/lib/live-chat";
import { useEffect, useRef, useState } from "react";
import { watchLiveVideo } from "@/lib/live-video";
import { LoaderCircle, LogIn } from "lucide-react";
import { Button } from "@/components/ui/button";
import { useI18n } from "@/i18n/I18nProvider";
import { useAuth } from "@/hooks/useAuth";
import { supabase } from "@/integrations/supabase/client";

export const Route = createFileRoute("/live/$code")({
  staticData: { sitemap: false },
  head: () => ({ meta: [
    { title: "Rejoindre un live — Bible Light" },
    { name: "description", content: "Rejoignez un culte diffusé en direct sur Bible Light." },
    { name: "robots", content: "noindex" },
    { property: "og:title", content: "Rejoindre un live — Bible Light" },
    { property: "og:description", content: "Culte en direct sur Bible Light." },
    { property: "og:type", content: "website" },
    { name: "twitter:card", content: "summary" },
  ] }),
  component: JoinLive,
});

function JoinLive() {
  const { t } = useI18n();
  const { code } = Route.useParams();
  const { user, ready } = useAuth();
  const [state, setState] = useState<"joining" | "joined" | "missing">("joining");
  const [roomId, setRoomId] = useState<string | null>(null);
  const [remote, setRemote] = useState<MediaStream | null>(null);
  const videoRef = useRef<HTMLVideoElement>(null);
  const audience = useLiveAudience(roomId);
  const members = useLiveMembers(roomId);
  const status = useLiveRoomStatus(roomId);
  const onAir = status === "live";
  useLivePresence(roomId, user?.id, state === "joined" && onAir);
  const [room, setRoom] = useState<{ title: string; status: string } | null>(null);
  const isRegie = members.some((m) => m.user_id === user?.id && m.role === "regie");
  useEffect(() => {
    if (!roomId) return;
    void supabase.from("live_rooms").select("title, status").eq("id", roomId).maybeSingle().then(({ data }) => setRoom(data));
  }, [roomId]);
  useEffect(() => (roomId && onAir ? watchLiveVideo(roomId, setRemote) : undefined), [roomId, onAir]);
  useEffect(() => { if (videoRef.current) videoRef.current.srcObject = remote; }, [remote]);
  useEffect(() => {
    if (!user) return;
    void supabase.rpc("join_live_by_code", { p_code: code, p_name: liveDisplayName(user) })
      .then(({ data, error }) => { setState(!error && data ? "joined" : "missing"); if (!error && data) setRoomId(data as string); });
  }, [user, code]);
  return (
    <div className="mx-auto max-w-md px-4 pb-28 pt-10 text-center">
      <h1 className="font-display text-2xl font-semibold">{room?.title ? t("live.welcome").replace("{name}", room.title) : t("live.join")}</h1>
      <p className="mt-2 font-semibold tracking-wider">{code.toUpperCase()}</p>
      {status === "ended" || state === "missing" ? (
        <div className="mt-6 space-y-4">
          <p role="status">{t("live.expired")}</p>
          <Button asChild><Link to="/">{t("live.returnApp")}</Link></Button>
        </div>
      ) : ready && !user ? (
        <Button asChild className="mt-6">
          <Link to="/auth" search={{ redirect: `/live/${code}` }}><LogIn />{t("projection.remoteSignIn")}</Link>
        </Button>
      ) : state === "joining" ? (
        <LoaderCircle className="mx-auto mt-6 animate-spin" />
      ) : state === "joined" && onAir ? (
        <div className="mt-6">
          <div className="mb-2 flex justify-end"><LiveAudience members={audience} onAir={onAir} hostName={room?.title ?? ""} /></div>
          {isRegie && roomId && (
            <Button asChild className="mb-3 w-full"><Link to="/projection/studio" search={{ room: roomId }}>{t("live.openRemoteRegie")}</Link></Button>
          )}
          <video ref={videoRef} autoPlay playsInline controls className="aspect-video w-full rounded-xl bg-black" data-testid="live-video" />
          {!remote && <p className="mt-3 flex items-center justify-center gap-2 text-sm text-muted-foreground" role="status"><LoaderCircle className="animate-spin" size={16} />{t("live.waitingVideo")}</p>}
          <LiveChat roomId={roomId} displayName={liveDisplayName(user)} userId={user?.id} />
        </div>
      ) : (
        <p className="mt-6" role="status">{t("live.ready")}</p>
      )}
    </div>
  );
}
