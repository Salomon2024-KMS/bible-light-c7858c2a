import { createFileRoute, Link } from "@tanstack/react-router";
import { useEffect, useRef, useState } from "react";
import QRCode from "qrcode";
import { Camera, CameraOff, Copy, LoaderCircle, LogIn, Mic, MicOff, RefreshCw, Share2, Square } from "lucide-react";
import { Button } from "@/components/ui/button";
import { Input } from "@/components/ui/input";
import { useI18n } from "@/i18n/I18nProvider";
import { useAuth } from "@/hooks/useAuth";
import { ensureLiveRoom, endLiveRoom, liveShareUrl, type LiveRoom } from "@/lib/live-room";

export const Route = createFileRoute("/projection_/studio")({
  staticData: { sitemap: false },
  head: () => ({ meta: [
    { title: "Studio Live — Bible Light" },
    { name: "description", content: "Diffusez votre culte en direct avec caméra, bandeau et lien de partage automatique." },
    { name: "robots", content: "noindex" },
    { property: "og:title", content: "Studio Live — Bible Light" },
    { property: "og:description", content: "Diffusion en direct pour les prédicateurs." },
    { property: "og:type", content: "website" },
    { name: "twitter:card", content: "summary" },
  ] }),
  component: LiveStudio,
});

function LiveStudio() {
  const { t } = useI18n();
  const { user, ready } = useAuth();
  const [room, setRoom] = useState<LiveRoom | null>(null);
  const [roomError, setRoomError] = useState(false);
  const [ended, setEnded] = useState(false);
  const [qr, setQr] = useState("");
  const [copied, setCopied] = useState(false);
  const [stream, setStream] = useState<MediaStream | null>(null);
  const [camError, setCamError] = useState(false);
  const [facing, setFacing] = useState<"user" | "environment">("user");
  const [micOn, setMicOn] = useState(true);
  const [camOn, setCamOn] = useState(true);
  const [overlay, setOverlay] = useState("");
  const video = useRef<HTMLVideoElement>(null);

  useEffect(() => {
    if (!user || ended) return;
    let active = true;
    setRoomError(false);
    ensureLiveRoom(user.id, t("live.defaultTitle"))
      .then((r) => { if (active) setRoom(r); })
      .catch(() => { if (active) setRoomError(true); });
    return () => { active = false; };
  }, [user, ended, t]);

  const url = room ? liveShareUrl(room.code) : "";
  useEffect(() => {
    setQr("");
    if (url) void QRCode.toDataURL(url, { width: 180, margin: 2 }).then(setQr).catch(() => {});
  }, [url]);

  useEffect(() => {
    if (video.current) video.current.srcObject = stream;
  }, [stream]);
  useEffect(() => () => stream?.getTracks().forEach((track) => track.stop()), [stream]);

  const startCamera = async (mode = facing) => {
    setCamError(false);
    try {
      const next = await navigator.mediaDevices.getUserMedia({ video: { facingMode: mode }, audio: true });
      next.getAudioTracks().forEach((track) => { track.enabled = micOn; });
      next.getVideoTracks().forEach((track) => { track.enabled = camOn; });
      setStream(next);
    } catch {
      setCamError(true);
    }
  };
  const toggle = (kind: "audio" | "video") => {
    const on = kind === "audio" ? !micOn : !camOn;
    (kind === "audio" ? stream?.getAudioTracks() : stream?.getVideoTracks())?.forEach((track) => { track.enabled = on; });
    if (kind === "audio") setMicOn(on); else setCamOn(on);
  };

  if (ready && !user) {
    return (
      <div className="mx-auto max-w-md px-4 pb-28 pt-10 text-center">
        <h1 className="font-display text-2xl font-semibold">{t("live.studio")}</h1>
        <p className="mt-3 text-muted-foreground">{t("live.signIn")}</p>
        <Button asChild className="mt-6">
          <Link to="/auth" search={{ redirect: "/projection/studio" }}><LogIn />{t("projection.remoteSignIn")}</Link>
        </Button>
      </div>
    );
  }

  return (
    <div className="mx-auto grid w-full max-w-5xl gap-6 px-4 pb-28 pt-6 lg:grid-cols-[minmax(0,1fr)_320px]">
      <section className="min-w-0">
        <h1 className="font-display text-2xl font-semibold">{t("live.studio")}</h1>
        <div className="relative mt-4 aspect-video overflow-hidden rounded-xl bg-foreground/90">
          <video ref={video} autoPlay playsInline muted className={`size-full object-cover ${facing === "user" ? "-scale-x-100" : ""} ${camOn ? "" : "invisible"}`} />
          {!stream && (
            <div className="absolute inset-0 grid place-items-center p-4">
              <Button onClick={() => void startCamera()}><Camera />{t("live.camera")}</Button>
            </div>
          )}
          {overlay.trim() && (
            <div className="absolute inset-x-4 bottom-4 rounded-md bg-background/85 px-4 py-2 text-center font-display text-lg text-foreground">{overlay}</div>
          )}
          <div className="absolute right-3 top-3 flex items-center gap-1 rounded-full bg-background/80 px-2 py-1 text-xs font-medium">
            <img src="/favicon.png" alt="" width={14} height={14} onError={(event) => { event.currentTarget.hidden = true; }} />
            {t("brand.source")}
          </div>
        </div>
        {camError && <p role="alert" className="mt-2 text-sm text-destructive">{t("live.cameraError")}</p>}
        {stream && (
          <div className="mt-3 flex flex-wrap gap-2">
            <Button variant={micOn ? "secondary" : "destructive"} onClick={() => toggle("audio")}>{micOn ? <Mic /> : <MicOff />}{t("live.mic")}</Button>
            <Button variant={camOn ? "secondary" : "destructive"} onClick={() => toggle("video")}>{camOn ? <Camera /> : <CameraOff />}{t("live.cam")}</Button>
            <Button variant="outline" onClick={() => { const next = facing === "user" ? "environment" : "user"; setFacing(next); stream.getTracks().forEach((track) => track.stop()); void startCamera(next); }}><RefreshCw />{t("live.switchCamera")}</Button>
          </div>
        )}
        <label className="mt-4 grid gap-2 text-sm font-medium">
          {t("live.overlay")}
          <Input value={overlay} maxLength={160} onChange={(event) => setOverlay(event.target.value)} placeholder={t("live.overlayPlaceholder")} />
        </label>
      </section>
      <aside className="h-fit rounded-xl border border-border bg-card p-4">
        <h2 className="flex items-center gap-2 font-semibold"><Share2 size={18} />{t("live.share")}</h2>
        {ended ? (
          <p className="mt-3 text-sm" role="status">{t("live.ended")}</p>
        ) : roomError ? (
          <p className="mt-3 text-sm text-destructive" role="alert">{t("live.error")}</p>
        ) : !room ? (
          <p className="mt-3 flex items-center gap-2 text-sm text-muted-foreground" role="status"><LoaderCircle className="animate-spin" size={16} />{t("live.preparing")}</p>
        ) : (
          <div className="mt-3 grid gap-3">
            <div>
              <p className="text-xs text-muted-foreground">{t("live.code")}</p>
              <p className="text-2xl font-semibold tracking-wider" data-testid="live-code">{room.code}</p>
            </div>
            {qr && <img src={qr} width={180} height={180} alt={t("projection.remoteQr")} className="mx-auto rounded-md" />}
            <Input value={url} readOnly aria-label={t("projection.remoteLink")} onFocus={(event) => event.target.select()} />
            <Button variant="secondary" onClick={() => void navigator.clipboard.writeText(url).then(() => setCopied(true)).catch(() => {})}>
              <Copy />{t(copied ? "projection.remoteCopied" : "projection.remoteCopy")}
            </Button>
            <Button asChild variant="outline">
              <a href={`https://wa.me/?text=${encodeURIComponent(`${room.title} — ${t("live.code")} : ${room.code}\n${url}`)}`} target="_blank" rel="noreferrer">{t("live.whatsapp")}</a>
            </Button>
            <Button variant="destructive" onClick={() => void endLiveRoom(room.id).then(() => { setRoom(null); setEnded(true); stream?.getTracks().forEach((track) => track.stop()); setStream(null); }).catch(() => setRoomError(true))}>
              <Square />{t("live.end")}
            </Button>
          </div>
        )}
      </aside>
    </div>
  );
}
