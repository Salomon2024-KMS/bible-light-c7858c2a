import { ClientOnly, createFileRoute, Link } from "@tanstack/react-router";
import { useEffect, useRef, useState } from "react";
import QRCode from "qrcode";
import { useQuery } from "@tanstack/react-query";
import { Camera, CameraOff, Clapperboard, Copy, LoaderCircle, LogIn, Mic, MicOff, Radio, RefreshCw, Share2, Square, Zap, Settings2, Play, ExternalLink, Check, X, ImagePlus, Focus, UserPlus, Film, Pause } from "lucide-react";
import { Button } from "@/components/ui/button";
import { Input } from "@/components/ui/input";
import { useI18n } from "@/i18n/I18nProvider";
import { useAuth } from "@/hooks/useAuth";
import { useStudioMedia } from "@/hooks/useStudioMedia";
import { useLiveStandby } from "@/hooks/useLiveStandby";
import { isMobileApp } from "@/lib/mobile-app";
import { startLiveBroadcast } from "@/lib/live-video";
import { ensureLiveRoom, setLiveRoomOnAir, liveShareUrl, type LiveRoom } from "@/lib/live-room";
import { DEFAULT_TR, booksQuery, chapterQuery, translationsQuery, stripTags } from "@/lib/bible";
import { importProjectionImage, saveProjectionMedia, loadProjectionMedia, type ProjectionMedia, type ProgramVerseSource } from "@/lib/projection-program";
import { projectionBackgrounds } from "@/lib/backgrounds";
import { LiveBackgroundPicker } from "@/components/live/LiveBackgroundPicker";
import { Popover, PopoverTrigger, PopoverContent } from "@/components/ui/popover";
import { EMPTY_LIVE_SCENE, prepareLiveVisual, takeLiveScene, type LiveScene, type LiveSceneKind, type LiveVideoMode, type LiveTransition } from "@/lib/live-scene";
import { LiveScreen, type LiveOutputHandle } from "@/components/live/LiveScreen";
import { ProjectionVersePicker } from "@/components/projection/ProjectionVersePicker";
import { ProjectionStyleControls } from "@/components/projection/ProjectionStyleControls";
import { LiveAudience } from "@/components/live/LiveAudience";
import { LiveChat } from "@/components/live/LiveChat";
import { decideLiveRequest, liveDisplayName, useLiveAudience, useLiveRequests, useLivePresence, useLiveRoomOnAir } from "@/lib/live-chat";
import { supabase } from "@/integrations/supabase/client";
import { setLiveRegie, useLiveControl } from "@/lib/live-control";
import { MusicMenu } from "@/components/live/MusicMenu";
import { useAudioBus } from "@/lib/live-audio-bus";
import { LIVE_VOICE_BUCKET, type LiveMessage } from "@/lib/live-chat";

export const Route = createFileRoute("/projection_/studio")({
  staticData: { sitemap: false },
  validateSearch: (search: Record<string, unknown>): { room?: string } =>
    typeof search["room"] === "string" ? { room: search["room"] } : {},
  head: () => ({ meta: [
    { title: "Studio Live — Bible Light" },
    { name: "description", content: "Préparez vos versets et visuels, puis diffusez-les avec la voix du prédicateur et un lien de partage automatique." },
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
  const { room: remoteRoom } = Route.useSearch();
  const remote = Boolean(remoteRoom);
  const [room, setRoom] = useState<LiveRoom | null>(null);
  const [roomError, setRoomError] = useState(false);
  const [onAir, setOnAir] = useState(false);
  const [busy, setBusy] = useState(false);
  const [outputError, setOutputError] = useState(false);
  const output = useRef<LiveOutputHandle>(null);
  const music = useAudioBus();
  /** The preacher's choice only: one listener's voice message goes into the broadcast sound. */
  const airVoice = async (message: LiveMessage) => {
    const { data, error } = await supabase.storage.from(LIVE_VOICE_BUCKET).download(message.ref ?? "");
    if (error || !data) throw error ?? new Error("download");
    await music.bus.playClip(data);
  };
  const [media, setMedia] = useState<ProjectionMedia[]>([]);
  const backgrounds = projectionBackgrounds();
  useEffect(() => { void loadProjectionMedia().then(setMedia).catch(() => {}); }, []);
  const [qr, setQr] = useState("");
  const [copied, setCopied] = useState(false);
  const [canShare, setCanShare] = useState(false);
  useEffect(() => { setCanShare(typeof navigator.share === "function"); }, []);
  const [spaceName, setSpaceName] = useState("");
  const [spaceSaved, setSpaceSaved] = useState(false);
  useEffect(() => { if (room) setSpaceName(room.title); }, [room?.id]);
  const saveSpace = async () => {
    if (!room || !spaceName.trim()) return;
    const { data } = await supabase.rpc("rename_live_room", { p_room: room.id, p_title: spaceName });
    if (data) { setRoom({ ...room, title: spaceName.trim() }); setSpaceSaved(true); }
  };
  const { stream, camError, camOn, micOn, startCamera: acquireCamera, toggle } = useStudioMedia(ready && Boolean(user) && !remote);
  const [facing, setFacing] = useState<"user" | "environment">("user");
  const startCamera = (mode = facing) => acquireCamera(mode);
  const standbyState = useLiveStandby(room?.id ?? null, user?.id, room?.title ?? "", !remote && Boolean(user));
  const standby = standbyState.scene;
  const setStandby = standbyState.setScene;
  useEffect(() => {
    if (!standby.settings.bgId.startsWith("custom-") || !standby.settings.bgUrl) return;
    setMedia((previous) => previous.some((image) => image.id === standby.settings.bgId) ? previous : [
      ...previous, { id: standby.settings.bgId, name: t("live.standbyBackground"), url: standby.settings.bgUrl },
    ]);
  }, [standby.settings.bgId, standby.settings.bgUrl, t]);
  const [preview, setPreview] = useState<LiveScene>({ ...EMPTY_LIVE_SCENE, kind: "slide" });
  const preparedRoom = useRef<string | null>(null);
  useEffect(() => {
    if (remote || !room || !standbyState.canEdit || preparedRoom.current === room.id) return;
    preparedRoom.current = room.id;
    setPreview((scene) => prepareLiveVisual(scene, { settings: { ...standby.settings } }));
  }, [remote, room, standbyState.canEdit, standby.settings]);
  const [program, setProgram] = useState<{ scene: LiveScene; version: number; transition: LiveTransition }>({
    scene: EMPTY_LIVE_SCENE,
    version: 0,
    transition: "cut",
  });
  const [source, setSource] = useState<ProgramVerseSource>({ tr: DEFAULT_TR, book: 43, chapter: 3, verse: 16 });
  const { data: books = [] } = useQuery(booksQuery);
  const { data: translations = [] } = useQuery(translationsQuery);
  const { data: verses = [] } = useQuery(chapterQuery(source.tr, source.book, source.chapter));
  const secondTr = preview.settings.secondTr;
  const { data: secondVerses = [] } = useQuery({ ...chapterQuery(secondTr || source.tr, source.book, source.chapter), enabled: Boolean(secondTr) });
  const pickedVerse = useRef(false);
  useEffect(() => {
    if (!pickedVerse.current) return;
    const verse = verses.find((item) => item.verse === source.verse);
    const book = books.find((item) => item.num === source.book);
    if (!verse || !book) return;
    setPreview((scene) => prepareLiveVisual(scene, {
      text: stripTags(verse.text),
      secondText: secondTr ? stripTags(secondVerses.find((item) => item.verse === source.verse)?.text ?? "") : "",
      secondTranslation: translations.find((item) => item.id === secondTr)?.name ?? "",
      reference: `${locale === "en" ? book.name_en : book.name_fr} ${source.chapter}:${source.verse}`,
      translation: translations.find((item) => item.id === source.tr)?.name ?? "",
    }));
  }, [verses, secondVerses, secondTr, books, translations, source, locale]);
  useLiveControl(room?.id ?? null, user?.id, preview, program, (nextPreview, nextProgram) => { setPreview(nextPreview); setProgram(nextProgram); });
  const take = (transition: LiveTransition) => setProgram((current) => takeLiveScene(preview, current, transition));

  useEffect(() => {
    if (!user) return;
    let active = true;
    setRoomError(false);
    (remoteRoom
      ? Promise.resolve(supabase.from("live_rooms").select("id, code, title").eq("id", remoteRoom).maybeSingle()).then(({ data, error }) => { if (error || !data) throw new Error("missing"); return data; })
      : ensureLiveRoom(user.id, t("live.defaultTitle")))
      .then((r) => { if (active) setRoom(r); })
      .catch(() => { if (active) setRoomError(true); });
    return () => { active = false; };
  }, [user, t, remoteRoom]);

  const url = room ? liveShareUrl(room.code) : "";
  useEffect(() => {
    setQr("");
    if (url) void QRCode.toDataURL(url, { width: 180, margin: 2 }).then(setQr).catch(() => {});
  }, [url]);

  const streamRef = useRef<MediaStream | null>(null);
  const broadcast = useRef<ReturnType<typeof startLiveBroadcast> | null>(null);
  const [viewers, setViewers] = useState(0);
  const audience = useLiveAudience(room?.id ?? null);
  const remoteOnAir = useLiveRoomOnAir(remote ? room?.id ?? null : null);
  useLivePresence(room?.id ?? null, user?.id, remote);
  const hostName = liveDisplayName(user);
  const requests = useLiveRequests(room?.id ?? null);
  const [focus, setFocus] = useState(false);
  const [clip, setClip] = useState<HTMLVideoElement | null>(null);
  const [clipName, setClipName] = useState("");
  const [clipPlaying, setClipPlaying] = useState(false);
  const [clipVolume, setClipVolume] = useState(1);
  const importClip = (file: File | undefined) => {
    if (!file || !file.type.startsWith("video/")) return;
    if (clip) { clip.pause(); URL.revokeObjectURL(clip.src); }
    const el = document.createElement("video");
    el.src = URL.createObjectURL(file); el.playsInline = true; el.loop = true; el.volume = clipVolume;
    el.onplay = () => setClipPlaying(true); el.onpause = () => setClipPlaying(false);
    setClip(el); setClipName(file.name);
  };
  useEffect(() => { if (clip) clip.volume = clipVolume; }, [clip, clipVolume]);
  useEffect(() => () => { if (clip) { clip.pause(); URL.revokeObjectURL(clip.src); } }, [clip]);
  const [posterError, setPosterError] = useState(false);
  const importPoster = async (file: File | undefined) => {
    if (!file) return;
    setPosterError(false);
    try {
      const image = await importProjectionImage(file);
      const next = [...media, image];
      await saveProjectionMedia(next);
      setMedia(next);
      setStandby((scene) => ({ ...scene, poster: true, settings: { ...scene.settings, bgId: image.id, bgUrl: image.url } }));
    } catch { setPosterError(true); }
  };

  useEffect(() => {
    if (!room || !onAir) return;
    broadcast.current = startLiveBroadcast(room.id, () => streamRef.current, setViewers);
    return () => { broadcast.current?.stop(); broadcast.current = null; };
  }, [room, onAir]);

  const changeBroadcast = async () => {
    if (!room || busy) return;
    setBusy(true); setOutputError(false); setRoomError(false);
    try {
      if (onAir) {
        await setLiveRoomOnAir(room.id, false);
        broadcast.current?.stop(); broadcast.current = null;
        output.current?.stop(); streamRef.current = null;
        setOnAir(false); setViewers(0);
        if (user) setRoom(await ensureLiveRoom(user.id, room.title));
      } else {
        if (!output.current) throw new Error("Output unavailable");
        streamRef.current = output.current.capture();
        await setLiveRoomOnAir(room.id, true);
        setOnAir(true);
      }
    } catch {
      if (!onAir) { output.current?.stop(); streamRef.current = null; }
      setOutputError(true);
    } finally { setBusy(false); }
  };
  const changeBackground = (bgId: string, target: "preview" | "standby") => {
    const bgUrl = media.find((item) => item.id === bgId)?.url ?? backgrounds.find((item) => item.id === bgId)?.full ?? "";
    if (target === "preview") setPreview((scene) => prepareLiveVisual(scene, { settings: { ...scene.settings, bgId, bgUrl } }));
    else setStandby((scene) => ({ ...scene, poster: false, settings: { ...scene.settings, bgId, bgUrl } }));
  };
  const backgroundPicker = (target: "preview" | "standby", value: string) => (
    <LiveBackgroundPicker label={t(target === "preview" ? "projection.slideBackground" : "live.standbyBackground")} value={value} media={media} onChange={(id) => changeBackground(id, target)} />
  );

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
    <div className={`mx-auto grid w-full max-w-7xl gap-6 px-4 pb-28 pt-6 ${requests.length > 0 && room ? "xl:grid-cols-[minmax(0,1fr)_300px]" : ""}`}>
      <section className="min-w-0">
        <div className="flex flex-wrap items-center justify-between gap-3">
          <h1 className="font-display text-2xl font-semibold">{t("live.studio")}</h1>
          <div className="flex flex-wrap items-center gap-2">
            <span role="status" className="sr-only">{t(onAir ? "live.onAir" : "live.ready")}</span>
            <LiveAudience members={audience} onAir={remote ? remoteOnAir : onAir} hostName={hostName} onToggleRegie={remote || !room ? undefined : (m) => void setLiveRegie(room.id, m.user_id, m.role !== "regie").catch(() => {})} />
            <Button variant={focus ? "secondary" : "outline"} aria-pressed={focus} onClick={() => setFocus((v) => !v)}><Focus />{t(focus ? "live.openRegie" : "live.focusMode")}</Button>
            {!remote && <MusicMenu bus={music.bus} state={music.state} />}
            {!remote && <Popover>
              <PopoverTrigger asChild><Button variant="outline"><Settings2 />{t("live.manage")}</Button></PopoverTrigger>
              <PopoverContent align="end" className="w-80 max-w-[calc(100vw-2rem)] max-h-[calc(100dvh-2rem)] overflow-y-auto space-y-3">
                <div className="space-y-2">
                  <h2 className="text-xs font-semibold uppercase text-muted-foreground">{t("live.broadcastState")}</h2>
                  <Button className={`w-full ${onAir ? "bg-live text-live-foreground hover:bg-live/90" : ""}`} disabled={!room || busy} onClick={() => void changeBroadcast()}>
                    {busy ? <LoaderCircle className="animate-spin" /> : onAir ? <Square /> : <Play />}{t(onAir ? "live.stopBroadcast" : "live.startBroadcast")}
                  </Button>
                  {room && (
                    <form className="grid gap-1" onSubmit={(e) => { e.preventDefault(); void saveSpace(); }}>
                      <label htmlFor="space-name" className="text-xs text-muted-foreground">{t("live.spaceName")}</label>
                      <div className="grid grid-cols-[minmax(0,1fr)_auto] gap-2">
                        <Input id="space-name" value={spaceName} maxLength={80} onChange={(e) => { setSpaceName(e.target.value); setSpaceSaved(false); }} />
                        <Button type="submit" size="sm" variant="outline" disabled={!spaceName.trim() || spaceName.trim() === room.title}>{t("live.save")}</Button>
                      </div>
                      <p className="text-xs text-muted-foreground" role="status">{spaceSaved ? t("live.spaceSaved") : t("live.spaceHelp")}</p>
                    </form>
                  )}
                </div>
                <Popover>
                  <PopoverTrigger asChild>
                    <Button size="sm" variant="outline"><Share2 size={16} />{t("live.shareButton")}</Button>
                  </PopoverTrigger>
                  <PopoverContent align="start" className="w-64 max-w-[calc(100vw-2rem)] max-h-[calc(100dvh-2rem)] overflow-y-auto space-y-2">
                    {roomError ? (
                      <p className="text-sm text-destructive" role="alert">{t("live.error")}</p>
                    ) : !room ? (
                      <p className="flex items-center gap-2 text-sm text-muted-foreground" role="status"><LoaderCircle className="animate-spin" size={16} />{t("live.preparing")}</p>
                    ) : <>
                      <Button className="w-full justify-start" variant="ghost" onClick={() => void navigator.clipboard.writeText(url).then(() => setCopied(true)).catch(() => {})}>
                        <Copy />{t(copied ? "projection.remoteCopied" : "projection.remoteCopy")}
                      </Button>
                      <Button asChild className="w-full justify-start" variant="ghost">
                        <a href={`https://wa.me/?text=${encodeURIComponent(`${room.title} — ${t("live.code")} : ${room.code}\n${url}`)}`} target="_blank" rel="noreferrer">{t("live.whatsapp")}</a>
                      </Button>
                      {canShare && <Button className="w-full justify-start" variant="ghost" onClick={() => void navigator.share({ title: room.title, text: `${room.title} — ${t("live.code")} : ${room.code}`, url }).catch(() => {})}>
                        <Share2 />{t("live.shareApps")}
                      </Button>}
                      <details className="text-sm">
                        <summary className="cursor-pointer rounded-md px-3 py-2">{t("live.shareDetails")}</summary>
                        <div className="mt-2 grid gap-2">
                          <p className="text-xs text-muted-foreground">{t("live.code")}</p>
                          <p className="font-semibold tracking-wider" data-testid="live-code">{room.code}</p>
                          {qr && <img src={qr} width={180} height={180} alt={t("projection.remoteQr")} className="mx-auto rounded-md" />}
                          <Input value={url} readOnly aria-label={t("projection.remoteLink")} onFocus={(event) => event.target.select()} />
                          <p className="text-xs text-muted-foreground">{t("live.inviteRegieHelp")}</p>
                        </div>
                      </details>
                    </>}
                  </PopoverContent>
                </Popover>
                <div className="space-y-2">
                  <h2 className="text-xs font-semibold uppercase text-muted-foreground">{t("live.hardware")}</h2>
                  {!stream ? <Button className="w-full" variant="outline" onClick={() => void startCamera()}><Camera />{t("live.camera")}</Button> : <>
                    <Button className="w-full" variant="outline" onClick={() => toggle("video")}>{camOn ? <CameraOff /> : <Camera />}{t(camOn ? "live.disableCamera" : "live.enableCamera")}</Button>
                    <Button className="w-full" variant="outline" onClick={() => toggle("audio")}>{micOn ? <MicOff /> : <Mic />}{t(micOn ? "live.muteMic" : "live.unmuteMic")}</Button>
                    <Button className="w-full" variant="outline" onClick={() => { const next = facing === "user" ? "environment" : "user"; setFacing(next); void startCamera(next); }}><RefreshCw />{t("live.switchCamera")}</Button>
                  </>}
                  <ClientOnly>{!isMobileApp && <Button asChild variant="ghost" className="w-full"><a href="/projection/studio" target="_blank" rel="noopener noreferrer"><ExternalLink />{t("live.newTab")}</a></Button>}</ClientOnly>
                </div>
              </PopoverContent>
            </Popover>}
          </div>
        </div>
        {remote && <p role="status" className="mt-2 rounded-md bg-muted p-2 text-sm">{t("live.remoteRegie")}</p>}
        {camError && <p role="alert" className="mt-2 text-sm text-destructive">{t("live.cameraError")}</p>}
        {outputError && <p role="alert" className="mt-2 text-sm text-destructive">{t("live.outputError")}</p>}
        <div className={`mt-4 grid items-center gap-3 ${focus ? "" : "md:grid-cols-[minmax(0,1fr)_8rem_minmax(0,1fr)]"}`}>
          <div className={`min-w-0 self-start ${focus ? "hidden" : ""}`}>
            <h2 className="mb-2 text-sm font-semibold">{t("live.previewScreen")}</h2>
            <LiveScreen scene={preview} stream={stream} standby={standby} cameraOn={camOn} version={0} transition="cut" label={t("live.previewScreen")} inserted={clip} preparation />
          </div>
          <div className={`grid grid-cols-2 gap-2 rounded-xl border border-border bg-card p-2 md:grid-cols-1 ${focus ? "hidden" : ""}`} role="group" aria-label={t("live.transitions")}>
            <span className="col-span-2 text-center text-xs font-semibold md:col-span-1">{t("live.transitions")}</span>
            <Button variant="secondary" onClick={() => take("fade")}><Clapperboard />{t("live.fade")}</Button>
            <Button variant="outline" onClick={() => take("cut")}><Zap />{t("live.cut")}</Button>
            <Button variant="outline" className="h-auto min-h-10 whitespace-normal px-2 text-xs" onClick={() => setProgram((current) => takeLiveScene({ ...current.scene, kind: "camera" }, current, "fade"))}><Radio />{t("live.backToCamera")}</Button>
          </div>
          <div className="min-w-0 self-start">
            <h2 className="mb-2 flex items-center gap-2 text-sm font-semibold"><span className={`inline-flex items-center gap-1 rounded-sm px-1.5 py-0.5 text-xs ${onAir ? "bg-live text-live-foreground" : "bg-muted"}`}>{onAir && <span className="live-blink size-1.5 rounded-full bg-live-foreground" aria-hidden="true" />}{t(onAir ? "live.onAir" : "live.ready")}</span>{t("live.programScreen")}</h2>
            <LiveScreen ref={output} scene={program.scene} stream={stream} standby={standby} cameraOn={camOn} version={program.version} transition={program.transition} label={t("live.programScreen")} inserted={clip} mixInserted extraAudio={music.state.stream} />
          </div>
        </div>
        {!focus && <><div className="mt-6 grid gap-6 md:grid-cols-2">
          <div className="grid h-fit gap-3 rounded-xl border border-border bg-card p-4">
            <h2 className="font-semibold">{t("live.prepare")}</h2>
            <p className="text-sm text-muted-foreground">{t("live.prepareHelp")}</p>
            <div className="grid grid-cols-2 gap-2" role="group" aria-label={t("live.sceneType")}>
              {(["camera", "slide"] as LiveSceneKind[]).map((kind) => (
                <Button key={kind} type="button" variant="outline" aria-pressed={preview.kind === kind} className={`h-auto min-h-9 whitespace-normal px-2 text-xs ${preview.kind === kind ? "border-gold ring-2 ring-gold" : ""}`} onClick={() => setPreview((scene) => ({ ...scene, kind }))}>
                  {t(`live.scene.${kind}`)}
                </Button>
              ))}
            </div>
            <label className="grid gap-1 text-sm font-medium">
              {t("live.sceneText")}
              <textarea value={preview.text} maxLength={600} rows={3} onChange={(event) => setPreview((scene) => prepareLiveVisual(scene, { text: event.target.value }))} placeholder={t("live.overlayPlaceholder")} className="rounded-md border border-input bg-background px-3 py-2 text-sm" />
            </label>
            <label className="grid gap-1 text-sm font-medium">
              {t("live.sceneReference")}
              <Input value={preview.reference} maxLength={120} onChange={(event) => setPreview((scene) => ({ ...scene, reference: event.target.value }))} />
            </label>
            <div className="border-t border-border pt-3">
              <h3 className="mb-2 text-sm font-semibold">{t("live.pickVerse")}</h3>
              <ProjectionVersePicker books={books} translations={translations} verses={verses} source={source} secondTr={secondTr} onSource={(next) => { pickedVerse.current = true; setSource(next); }} onSecondTr={(secondTr) => { pickedVerse.current = true; setPreview((scene) => ({ ...scene, settings: { ...scene.settings, secondTr } })); }} />
            </div>
          </div>
          <div className="h-fit rounded-xl border border-border bg-card p-4">
            <h2 className="mb-3 font-semibold">{t("live.style")}</h2>
            <div className="mb-3">{backgroundPicker("preview", preview.settings.bgId)}</div>
            <ProjectionStyleControls settings={preview.settings} fullScreenOnly onChangeSettings={(patch) => setPreview((scene) => prepareLiveVisual(scene, { settings: { ...scene.settings, ...patch } }))} />
          </div>
        </div>
        <div className="mt-4 rounded-xl border border-border bg-card p-4">
          <h2 className="flex items-center gap-2 font-semibold"><Film size={18} />{t("live.video")}</h2>
          <p className="mt-1 text-sm text-muted-foreground">{t("live.videoHelp")}</p>
          <div className="mt-3 flex flex-wrap items-center gap-2">
            <Button asChild variant="outline"><label className="cursor-pointer"><Film />{t("live.importVideo")}
              <input type="file" accept="video/*" className="sr-only" onChange={(event) => { importClip(event.target.files?.[0]); event.target.value = ""; }} /></label></Button>
            {clip && <Button variant="secondary" onClick={() => { if (clip.paused) void clip.play().catch(() => {}); else clip.pause(); }}>{clipPlaying ? <Pause /> : <Play />}{t(clipPlaying ? "live.videoPause" : "live.videoPlay")}</Button>}
            {clipName && <span className="min-w-0 truncate text-sm text-muted-foreground">{clipName}</span>}
          </div>
          {clip && <div className="mt-3 grid gap-3 sm:grid-cols-2">
            <div className="grid grid-cols-3 gap-2" role="group" aria-label={t("live.videoMode")}>
              {(["off", "pip", "full"] as LiveVideoMode[]).map((mode) => (
                <Button key={mode} type="button" variant="outline" aria-pressed={(preview.video ?? "off") === mode} className={`h-auto min-h-9 whitespace-normal px-2 text-xs ${(preview.video ?? "off") === mode ? "border-gold ring-2 ring-gold" : ""}`} onClick={() => setPreview((scene) => ({ ...scene, video: mode }))}>{t(`live.video.${mode}`)}</Button>
              ))}
            </div>
            <label className="grid gap-1 text-sm">{t("live.videoVolume")}<input type="range" min={0} max={1} step={0.05} value={clipVolume} onChange={(event) => setClipVolume(Number(event.target.value))} /></label>
          </div>}
        </div>
        <details className="mt-4 rounded-xl border border-border bg-card p-4">
          <summary className="cursor-pointer font-semibold">{t("live.standby")}</summary>
          <p className="mt-2 text-sm text-muted-foreground">{t("live.standbyHelp")}</p>
          <fieldset disabled={!standbyState.canEdit} className="mt-3 grid gap-3 sm:grid-cols-2">
            <label className="grid gap-1 text-sm">{t("live.standbyText")}<Input value={standby.text} maxLength={600} onChange={(event) => standbyState.setText(event.target.value)} /></label>
            {backgroundPicker("standby", standby.settings.bgId)}
          </fieldset>
          <fieldset disabled={!standbyState.canEdit} className="mt-3 flex flex-wrap items-center gap-3">
            <Button asChild variant="outline"><label className="cursor-pointer"><ImagePlus />{t("live.importPoster")}
              <input type="file" accept="image/jpeg,image/png,image/webp" className="sr-only" onChange={(event) => { void importPoster(event.target.files?.[0]); event.target.value = ""; }} /></label></Button>
            <label className="flex items-center gap-2 text-sm"><input type="checkbox" checked={Boolean(standby.poster)} onChange={(event) => setStandby((scene) => ({ ...scene, poster: event.target.checked }))} />{t("live.posterWhole")}</label>
            <Button variant="ghost" size="sm" onClick={standbyState.useTitle}>{t("live.standbyUseTitle")}</Button>
          </fieldset>
          <p role="status" className="mt-2 text-xs text-muted-foreground">{t(standbyState.loading ? "live.standbyLoading" : standbyState.error ? "live.standbySaveError" : standbyState.saving ? "live.standbySaving" : standbyState.saved ? "live.standbySaved" : "live.standbyAutoSave")}</p>
          {standbyState.error && <Button variant="outline" size="sm" onClick={standbyState.retry}>{t("live.standbyRetry")}</Button>}
          {posterError && <p role="alert" className="mt-2 text-sm text-destructive">{t("live.posterError")}</p>}
        </details></>}
      </section>
      {requests.length > 0 && room && <aside className={`h-fit space-y-4 ${focus ? "hidden xl:block" : ""}`}>
      {requests.length > 0 && room && (
        <div className="rounded-xl border border-gold bg-card p-4">
          <h2 className="flex items-center gap-2 font-semibold"><UserPlus size={18} />{t("live.requests")} ({requests.length})</h2>
          <ul className="mt-3 grid gap-2">
            {requests.map((r) => (
              <li key={r.user_id} className="grid grid-cols-[minmax(0,1fr)_auto] items-center gap-2">
                <span className="truncate text-sm">{r.display_name || t("live.anonymous")}</span>
                <span className="flex shrink-0 gap-1">
                  <Button size="sm" aria-label={t("live.accept")} onClick={() => void decideLiveRequest(room.id, r.user_id, true).catch(() => {})}><Check /></Button>
                  <Button size="sm" variant="outline" aria-label={t("live.refuse")} onClick={() => void decideLiveRequest(room.id, r.user_id, false).catch(() => {})}><X /></Button>
                </span>
              </li>
            ))}
          </ul>
        </div>
      )}

      </aside>}
      <LiveChat roomId={(remote ? remoteOnAir : onAir) ? room?.id ?? null : null} displayName={hostName} userId={user?.id} onAirVoice={remote ? undefined : airVoice} />
    </div>
  );
}
