import { DEFAULT_PROJECTION_SETTINGS, type ProjectionSettings } from "@/lib/projection";
import type { ProjectionFrame } from "@/lib/projection-sync";

/** What a live screen shows: the camera alone, the camera with a lower third, or a full slide. */
export type LiveSceneKind = "camera" | "lower" | "slide";
export type LiveTransition = "fade" | "cut";
export type LiveVideoMode = "off" | "pip" | "full";

export interface LiveScene {
  kind: LiveSceneKind;
  text: string;
  reference: string;
  translation: string;
  secondText?: string;
  secondTranslation?: string;
  /** Meeting poster: show the whole uploaded image, uncropped and without text. */
  poster?: boolean;
  /** Inserted video: off, small window over the scene, or full screen. */
  video?: LiveVideoMode;
  settings: ProjectionSettings;
}

export const EMPTY_LIVE_SCENE: LiveScene = {
  kind: "camera",
  text: "",
  reference: "",
  translation: "",
  settings: DEFAULT_PROJECTION_SETTINGS,
};

/** Any visual edit belongs to Preview, never directly to Program. */
export function prepareLiveVisual(scene: LiveScene, patch: Partial<LiveScene>): LiveScene {
  return { ...scene, ...patch, kind: "slide", poster: false,
    settings: { ...scene.settings, ...patch.settings } };
}

/** Preview must not inherit the camera-off fallback reserved for the audience. */
export function liveScreenScene(scene: LiveScene, cameraOn: boolean, standby: LiveScene, preparation = false): LiveScene {
  return preparation ? scene : resolveLiveScene(scene, cameraOn, standby);
}

/** Camera scenes draw text over the video, so their backdrop must stay transparent. */
export function liveSceneFrame(scene: LiveScene): ProjectionFrame {
  const lower = scene.kind === "lower";
  const overCamera = scene.kind !== "slide";
  return {
    text: scene.text,
    secondText: scene.secondText ?? "",
    reference: scene.reference,
    translation: scene.translation,
    secondTranslation: scene.secondTranslation ?? "",
    blackout: false,
    clearText: scene.kind === "camera" || !scene.text.trim(),
    settings: overCamera
      ? { ...scene.settings, bgId: "transparent", layout: lower ? "lower-third" : scene.settings.layout, secondTr: "" }
      : { ...scene.settings, layout: "full" },
  };
}

/** Camera-off is a visual fallback, never a microphone mute or an edit to the program. */
export function resolveLiveScene(scene: LiveScene, cameraOn: boolean, standby: LiveScene): LiveScene {
  return scene.kind !== "slide" && !cameraOn ? (scene.video ? { ...standby, kind: "slide", video: scene.video } : { ...standby, kind: "slide" }) : scene;
}

/**
 * Sending the preview live copies it, so later preparation never reaches the audience
 * until the next take. A take increments the program version used to replay the transition.
 */
export function takeLiveScene(
  preview: LiveScene,
  program: { scene: LiveScene; version: number },
  transition: LiveTransition,
) {
  return {
    scene: { ...preview, settings: { ...preview.settings } },
    version: program.version + 1,
    transition,
  };
}
