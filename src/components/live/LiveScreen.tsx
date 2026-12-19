import { visualUrl } from "@/lib/visual-url";
import { forwardRef, useEffect, useImperativeHandle, useRef } from "react";
import { DEFAULT_PROJECTION_SETTINGS } from "@/lib/projection";
import { liveScreenScene, type LiveScene, type LiveTransition } from "@/lib/live-scene";
import { drawLiveScene } from "@/lib/live-renderer";
import { useI18n } from "@/i18n/I18nProvider";
import logo from "@/assets/bible-light-logo.png.asset.json";

export interface LiveOutputHandle { capture(): MediaStream; stop(): void }

/** One canvas for the actual audience pixels, never a screen capture of the controls. */
export const LiveScreen = forwardRef<LiveOutputHandle, {
  scene: LiveScene; stream: MediaStream | null; cameraOn: boolean; mirrored?: boolean;
  standby: LiveScene; version: number; transition: LiveTransition; label: string;
  /** Inserted local video; only the Program screen mixes its sound into the broadcast. */
  inserted?: HTMLVideoElement | null; mixInserted?: boolean;
  preparation?: boolean;
  /** Background music and voice messages put on air; mixed under the microphone on the Program screen only. */
  extraAudio?: MediaStream | null;
}>(({ scene, stream, cameraOn, standby, version, transition, label, inserted = null, mixInserted = false, preparation = false, extraAudio = null }, ref) => {
  const { t } = useI18n();
  const canvas = useRef<HTMLCanvasElement>(null);
  const video = useRef<HTMLVideoElement>(null);
  const current = useRef({ scene, stream, cameraOn, standby, version, transition, inserted, preparation, source: t("brand.source") });
  const clip = useRef<MediaStreamAudioSourceNode | null>(null);
  const capture = useRef<MediaStream | null>(null);
  const audio = useRef<AudioContext | null>(null);
  const destination = useRef<MediaStreamAudioDestinationNode | null>(null);
  const microphone = useRef<MediaStreamAudioSourceNode | null>(null);
  const extra = useRef<MediaStreamAudioSourceNode | null>(null);
  const extraStream = useRef<MediaStream | null>(null);
  extraStream.current = mixInserted ? extraAudio : null;
  current.current = { scene, stream, cameraOn, standby, version, transition, inserted, preparation, source: t("brand.source") };
  const connectAudio = () => {
    microphone.current?.disconnect();
    microphone.current = null;
    const input = current.current.stream;
    if (audio.current && destination.current && input?.getAudioTracks().length) {
      microphone.current = audio.current.createMediaStreamSource(input);
      microphone.current.connect(destination.current);
    }
    extra.current?.disconnect(); extra.current = null;
    if (audio.current && destination.current && extraStream.current?.getAudioTracks().length) {
      extra.current = audio.current.createMediaStreamSource(extraStream.current);
      extra.current.connect(destination.current);
    }
    clip.current?.disconnect(); clip.current = null;
    const el = current.current.inserted as (HTMLVideoElement & { captureStream?: () => MediaStream }) | null;
    if (mixInserted && audio.current && destination.current && el?.captureStream) {
      try {
        const tracks = el.captureStream().getAudioTracks();
        if (tracks.length) { clip.current = audio.current.createMediaStreamSource(new MediaStream(tracks)); clip.current.connect(destination.current); }
      } catch { /* video without sound */ }
    }
  };
  const stop = () => {
    capture.current?.getTracks().forEach((track) => track.stop());
    capture.current = null;
    microphone.current?.disconnect(); microphone.current = null;
    clip.current?.disconnect(); clip.current = null;
    extra.current?.disconnect(); extra.current = null;
    void audio.current?.close(); audio.current = null; destination.current = null;
  };
  useImperativeHandle(ref, () => ({ capture: () => {
    if (capture.current) return capture.current;
    if (!canvas.current?.captureStream) throw new Error("Canvas capture unsupported");
    audio.current = new AudioContext();
    destination.current = audio.current.createMediaStreamDestination();
    void audio.current.resume();
    const output = canvas.current.captureStream(25);
    destination.current.stream.getAudioTracks().forEach((track) => output.addTrack(track));
    capture.current = output;
    connectAudio();
    return output;
  }, stop }), []);
  useEffect(() => {
    if (video.current) { video.current.srcObject = stream; if (stream) void video.current.play().catch(() => {}); }
    connectAudio();
  }, [stream]);
  useEffect(() => { connectAudio(); }, [extraAudio]);
  useEffect(() => {
    if (!inserted) return;
    const reconnect = () => connectAudio();
    inserted.addEventListener("playing", reconnect);
    connectAudio();
    return () => inserted.removeEventListener("playing", reconnect);
  }, [inserted]);
  useEffect(() => {
    const target = canvas.current;
    const camera = video.current;
    const ctx = target?.getContext("2d");
    if (!target || !camera || !ctx) return;
    const back = document.createElement("canvas"); back.width = target.width; back.height = target.height;
    const previous = document.createElement("canvas"); previous.width = target.width; previous.height = target.height;
    const work = back.getContext("2d")!;
    const old = previous.getContext("2d")!;
    // High-fidelity resampling keeps HD and cropped portrait visuals sharp.
    for (const c of [ctx, work, old]) { c.imageSmoothingEnabled = true; c.imageSmoothingQuality = "high"; }
    const logoImage = new Image(); logoImage.crossOrigin = "anonymous"; logoImage.src = logo.url;
    const images = new Map<string, HTMLImageElement>();
    let frameId = 0, lastFrame = 0, lastVersion = -1, transitionAt = 0;
    const draw = (now: number) => {
      if (now - lastFrame >= 40) {
        lastFrame = now;
        const state = current.current;
        const effective = liveScreenScene(state.scene, Boolean(state.stream) && state.cameraOn, state.standby, state.preparation);
        const url = visualUrl(effective.settings.bgUrl || DEFAULT_PROJECTION_SETTINGS.bgUrl);
        if (!images.has(url)) {
          const image = new Image(); image.crossOrigin = "anonymous"; image.src = url;
          if (images.size >= 8) images.delete(images.keys().next().value ?? "");
          images.set(url, image);
        }
        const css = getComputedStyle(target);
        const root = getComputedStyle(document.documentElement);
        const ink = effective.settings.textColor ?? root.getPropertyValue("--projection-text-default").trim();
        const font = root.getPropertyValue(`--projection-font-${effective.settings.font}`).trim() || css.fontFamily;
        if (lastVersion !== state.version) {
          old.clearRect(0, 0, previous.width, previous.height); old.drawImage(target, 0, 0);
          transitionAt = now; lastVersion = state.version;
        }
        drawLiveScene(work, effective, camera, images.get(url), { ink, font, black: css.backgroundColor, source: state.source, logo: logoImage }, state.inserted);
        const fade = state.transition === "fade" && state.version > 0 ? Math.min(1, (now - transitionAt) / 500) : 1;
        ctx.clearRect(0, 0, target.width, target.height);
        if (fade < 1) ctx.drawImage(previous, 0, 0);
        ctx.globalAlpha = fade; ctx.drawImage(back, 0, 0); ctx.globalAlpha = 1;
      }
      frameId = requestAnimationFrame(draw);
    };
    frameId = requestAnimationFrame(draw);
    return () => { cancelAnimationFrame(frameId); stop(); camera.srcObject = null; };
  }, []);
  const effective = liveScreenScene(scene, Boolean(stream) && cameraOn, standby, preparation);
  return (
    <div className="relative aspect-video overflow-hidden rounded-xl bg-background">
      <video ref={video} autoPlay playsInline muted className="hidden" />
      <canvas ref={canvas} width={1280} height={720} role="img" aria-label={label}
        aria-description={`${effective.text} ${effective.reference} ${effective.secondText ?? ""}`}
        className={`size-full bg-foreground projection-font-${effective.settings.font}`} />
    </div>
  );
});
LiveScreen.displayName = "LiveScreen";
