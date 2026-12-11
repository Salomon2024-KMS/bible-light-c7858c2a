import { createFileRoute, Link } from "@tanstack/react-router";
import { useEffect, useRef, useState } from "react";
import QRCode from "qrcode";
import { useQuery } from "@tanstack/react-query";
import { Camera, CameraOff, Clapperboard, Copy, LoaderCircle, LogIn, Mic, MicOff, Radio, RefreshCw, Share2, Square, Zap } from "lucide-react";
import { Button } from "@/components/ui/button";
import { Input } from "@/components/ui/input";
import { useI18n } from "@/i18n/I18nProvider";
import { useAuth } from "@/hooks/useAuth";
import { startLiveBroadcast } from "@/lib/live-video";
import { ensureLiveRoom, endLiveRoom, liveShareUrl, type LiveRoom } from "@/lib/live-room";
import { DEFAULT_TR, booksQuery, chapterQuery, translationsQuery } from "@/lib/bible";
import type { ProgramVerseSource } from "@/lib/projection-program";
import { EMPTY_LIVE_SCENE, takeLiveScene, type LiveScene, type LiveSceneKind, type LiveTransition } from "@/lib/live-scene";
import { LiveScreen } from "@/components/live/LiveScreen";
import { ProjectionVersePicker } from "@/components/projection/ProjectionVersePicker";
import { ProjectionStyleControls } from "@/components/projection/ProjectionStyleControls";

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
  const { t, locale } = useI18n();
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
  const [preview, setPreview] = useState<LiveScene>(EMPTY_LIVE_SCENE);
  const [program, setProgram] = useState<{ scene: LiveScene; version: number; transition: LiveTransition }>({
    scene: EMPTY_LIVE_SCENE,
    version: 0,
    transition: "cut",
  });
  const [source, setSource] = useState<ProgramVerseSource>({ tr: DEFAULT_TR, book: 43, chapter: 3, verse: 16 });
  const { data: books = [] } = useQuery(booksQuery);
  const { data: translations = [] } = useQuery(translationsQuery);
  const { data: verses = [] } = useQuery(chapterQuery(source.tr, source.book, source.chapter));
  const pickedVerse = useRef(false);
  useEffect(() => {
    if (!pickedVerse.current) return;
    const verse = verses.find((item) => item.verse === source.verse);
    const book = books.find((item) => item.num === source.book);
    if (!verse || !book) return;
    setPreview((scene) => ({
      ...scene,
      kind: scene.kind === "camera" ? "lower" : scene.kind,
      text: verse.text,
      reference: `${locale === "en" ? book.name_en : book.name_fr} ${source.chapter}:${source.verse}`,
      translation: translations.find((item) => item.id === source.tr)?.name ?? "",
    }));
  }, [verses, books, translations, source, locale]);
  const take = (transition: LiveTransition) => setProgram((current) => takeLiveScene(preview, current, transition));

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

  const streamRef = useRef<MediaStream | null>(null);
  const broadcast = useRef<ReturnType<typeof startLiveBroadcast> | null>(null);
  const [viewers, setViewers] = useState(0);
  useEffect(() => {
    streamRef.current = stream;
    if (stream) broadcast.current?.replaceStream(stream);
  }, [stream]);
  useEffect(() => {
    if (!room) return;
    broadcast.current = startLiveBroadcast(room.id, () => streamRef.current, setViewers);
    return () => { broadcast.current?.stop(); broadcast.current = null; };
  }, [room]);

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
    <div className="mx-auto grid w-full max-w-7xl gap-6 px-4 pb-28 pt-6 xl:grid-cols-[minmax(0,1fr)_300px]">
      <section className="min-w-0">
        <h1 className="font-display text-2xl font-semibold">{t("live.studio")}</h1>
        <div className="mt-4 grid gap-4 md:grid-cols-2">
          <div className="min-w-0">
            <h2 className="mb-2 text-sm font-semibold">{t("live.previewScreen")}</h2>
            <LiveScreen scene={preview} stream={stream} mirrored={facing === "user"} cameraOn={camOn} version={0} transition="cut" label={t("live.previewScreen")} />
          </div>
          <div className="min-w-0">
            <h2 className="mb-2 flex items-center gap-2 text-sm font-semibold">
              <span className="rounded-sm bg-destructive px-1.5 py-0.5 text-xs text-destructive-foreground">{t("live.onAir")}</span>
              {t("live.programScreen")}
            </h2>
            <LiveScreen scene={program.scene} stream={stream} mirrored={facing === "user"} cameraOn={camOn} version={program.version} transition={program.transition} label={t("live.programScreen")} />
          </div>
        </div>
        {!stream && (
          <Button className="mt-3" onClick={() => void startCamera()}><Camera />{t("live.camera")}</Button>
        )}
        {camError && <p role="alert" className="mt-2 text-sm text-destructive">{t("live.cameraError")}</p>}
        <div className="mt-4 grid grid-cols-2 gap-2 sm:grid-cols-3">
          <Button size="lg" onClick={() => take("fade")}><Clapperboard />{t("live.takeFade")}</Button>
          <Button size="lg" variant="secondary" onClick={() => take("cut")}><Zap />{t("live.takeCut")}</Button>
          <Button size="lg" variant="outline" className="col-span-2 sm:col-span-1" onClick={() => setProgram((current) => takeLiveScene({ ...current.scene, kind: "camera" }, current, "fade"))}>
            <Radio />{t("live.backToCamera")}
          </Button>
        </div>
        {stream && (
          <div className="mt-3 flex flex-wrap gap-2">
            <Button variant={micOn ? "secondary" : "destructive"} onClick={() => toggle("audio")}>{micOn ? <Mic /> : <MicOff />}{t("live.mic")}</Button>
            <Button variant={camOn ? "secondary" : "destructive"} onClick={() => toggle("video")}>{camOn ? <Camera /> : <CameraOff />}{t("live.cam")}</Button>
            <Button variant="outline" onClick={() => { const next = facing === "user" ? "environment" : "user"; setFacing(next); stream.getTracks().forEach((track) => track.stop()); void startCamera(next); }}><RefreshCw />{t("live.switchCamera")}</Button>
          </div>
        )}
        <div className="mt-6 grid gap-6 md:grid-cols-2">
          <div className="grid h-fit gap-3 rounded-xl border border-border bg-card p-4">
            <h2 className="font-semibold">{t("live.prepare")}</h2>
            <div className="grid grid-cols-3 gap-2" role="group" aria-label={t("live.sceneType")}>
              {(["camera", "lower", "slide"] as LiveSceneKind[]).map((kind) => (
                <Button key={kind} type="button" variant="outline" aria-pressed={preview.kind === kind} className={`h-auto min-h-9 whitespace-normal px-2 text-xs ${preview.kind === kind ? "border-gold ring-2 ring-gold" : ""}`} onClick={() => setPreview((scene) => ({ ...scene, kind }))}>
                  {t(`live.scene.${kind}`)}
                </Button>
              ))}
            </div>
            <label className="grid gap-1 text-sm font-medium">
              {t("live.sceneText")}
              <textarea value={preview.text} maxLength={600} rows={3} onChange={(event) => setPreview((scene) => ({ ...scene, text: event.target.value }))} placeholder={t("live.overlayPlaceholder")} className="rounded-md border border-input bg-background px-3 py-2 text-sm" />
            </label>
            <label className="grid gap-1 text-sm font-medium">
              {t("live.sceneReference")}
              <Input value={preview.reference} maxLength={120} onChange={(event) => setPreview((scene) => ({ ...scene, reference: event.target.value }))} />
            </label>
            <div className="border-t border-border pt-3">
              <h3 className="mb-2 text-sm font-semibold">{t("live.pickVerse")}</h3>
              <ProjectionVersePicker books={books} translations={translations} verses={verses} source={source} secondTr="" onSource={(next) => { pickedVerse.current = true; setSource(next); }} onSecondTr={() => {}} />
            </div>
          </div>
          <div className="h-fit rounded-xl border border-border bg-card p-4">
            <h2 className="mb-3 font-semibold">{t("live.style")}</h2>
            <ProjectionStyleControls settings={preview.settings} onChangeSettings={(patch) => setPreview((scene) => ({ ...scene, settings: { ...scene.settings, ...patch } }))} />
          </div>
        </div>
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
              <p className="mt-1 text-sm text-muted-foreground" role="status">{stream ? t("live.viewers").replace("{n}", String(viewers)) : t("live.startCameraFirst")}</p>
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
