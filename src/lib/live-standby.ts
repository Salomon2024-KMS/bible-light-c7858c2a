import { z } from "zod";
import { supabase } from "@/integrations/supabase/client";
import { EMPTY_LIVE_SCENE, type LiveScene } from "./live-scene";
import { projectionFrameSchema } from "./projection-sync";

const sceneSchema = z.object({
  kind: z.literal("slide"), text: z.string().max(600), reference: z.string(), translation: z.string(),
  poster: z.boolean().default(false), settings: projectionFrameSchema.shape.settings,
});
export const standbySchema = z.object({
  scene: sceneSchema, followsTitle: z.boolean().default(true), imagePath: z.string().optional(),
});
export type SavedStandby = z.infer<typeof standbySchema>;

export function defaultStandby(title: string): SavedStandby {
  return { scene: { ...EMPTY_LIVE_SCENE, kind: "slide", text: title, poster: false }, followsTitle: true };
}

/** Only automatic titles follow a rename; the operator's separate text remains intact. */
export function standbyForTitle(value: SavedStandby, title: string): SavedStandby {
  return value.followsTitle ? { ...value, scene: { ...value.scene, text: title } } : value;
}

/** Never persist an expiring URL or a raster inside the room JSON. */
export function standbyForStorage(scene: LiveScene, followsTitle: boolean, imagePath?: string): SavedStandby {
  const custom = scene.settings.bgId.startsWith("custom-");
  if (custom && !imagePath) throw new Error("Missing stored image");
  return standbySchema.parse({ scene: { ...scene, kind: "slide", settings: {
    ...scene.settings, bgUrl: custom ? "" : scene.settings.bgUrl,
  } }, followsTitle, ...(custom ? { imagePath } : {}) });
}

function dataUrl(blob: Blob): Promise<string> {
  return new Promise((resolve, reject) => {
    const reader = new FileReader();
    reader.onload = () => typeof reader.result === "string" ? resolve(reader.result) : reject(new Error("Image"));
    reader.onerror = () => reject(reader.error);
    reader.readAsDataURL(blob);
  });
}

export async function loadLiveStandby(roomId: string, title: string): Promise<SavedStandby> {
  const { data, error } = await supabase.from("live_rooms").select("standby").eq("id", roomId).single();
  if (error) throw error;
  if (data.standby === null) return defaultStandby(title);
  const value = standbySchema.parse(data.standby);
  if (value.imagePath) {
    const { data: image, error: imageError } = await supabase.storage.from("live-visuals").download(value.imagePath);
    if (imageError) throw imageError;
    value.scene.settings.bgUrl = await dataUrl(image);
  }
  return standbyForTitle(value, title);
}

export async function saveLiveStandby(roomId: string, ownerId: string, scene: LiveScene,
  followsTitle: boolean, knownPath?: string): Promise<SavedStandby> {
  let path = knownPath;
  let uploaded = false;
  if (scene.settings.bgId.startsWith("custom-") && !path) {
    if (!scene.settings.bgUrl.startsWith("data:image/")) throw new Error("Missing image");
    const image = await (await fetch(scene.settings.bgUrl)).blob();
    path = `${ownerId}/${roomId}/${crypto.randomUUID()}.webp`;
    const { error } = await supabase.storage.from("live-visuals").upload(path, image, { contentType: image.type });
    if (error) throw error;
    uploaded = true;
  }
  try {
    const value = standbyForStorage(scene, followsTitle, path);
    const { data, error } = await supabase.rpc("save_live_standby", { p_room: roomId, p_standby: value });
    if (error || !data) throw error ?? new Error("Visual not saved");
    return value;
  } catch (error) {
    if (uploaded && path) await supabase.storage.from("live-visuals").remove([path]);
    throw error;
  }
}