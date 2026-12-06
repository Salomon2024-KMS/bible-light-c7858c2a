import { z } from "zod";
import { supabase } from "@/integrations/supabase/client";
import { projectionFrameSchema, type ProjectionFrame } from "./projection-sync";

export const PROJECTION_PUBLIC_ORIGIN = "https://bible-light.lovable.app";
export const remoteSessionSchema = z.object({
  id: z.string().uuid(), viewerId: z.string().uuid(), code: z.string(), expiresAt: z.string(),
});
export type RemoteProjectionSession = z.infer<typeof remoteSessionSchema>;
export const remoteSnapshotSchema = z.discriminatedUnion("status", [
  z.object({ status: z.literal("ended") }),
  z.object({ status: z.literal("live"), viewerId: z.string().uuid(), frame: projectionFrameSchema, revision: z.number(), updatedAt: z.string() }),
]);
export type RemoteSnapshot = z.infer<typeof remoteSnapshotSchema>;
export function normalizeProjectionCode(code: string) {
  const normalized = code.trim().toUpperCase().replace(/\s/g, "");
  return /^[A-F0-9]{6}$/.test(normalized) ? `LGT-${normalized}` : normalized;
}
export function projectionShareUrl(viewerId: string) {
  const url = new URL("/projection/live", PROJECTION_PUBLIC_ORIGIN);
  url.searchParams.set("remote", viewerId);
  return url.href;
}
/** Only output data crosses the network; local media paths must work on other devices. */
export function remoteProjectionFrame(frame: ProjectionFrame): ProjectionFrame {
  const clean = projectionFrameSchema.parse(frame);
  const url = new URL(clean.settings.bgUrl || "/bg-bibleshow/bs-004.webp", PROJECTION_PUBLIC_ORIGIN);
  if (url.protocol !== "https:") throw new Error("Invalid background URL");
  return { ...clean, settings: { ...clean.settings, bgUrl: url.href } };
}
export async function startRemoteProjection(frame: ProjectionFrame) {
  const { data, error } = await supabase.rpc("start_projection_session", { p_frame: remoteProjectionFrame(frame) });
  if (error) throw error;
  return remoteSessionSchema.parse(data);
}
export async function publishRemoteProjection(id: string, frame: ProjectionFrame) {
  const { data, error } = await supabase.rpc("publish_projection_frame", { p_id: id, p_frame: remoteProjectionFrame(frame) });
  if (error) throw error;
  if (!data) throw new Error("Session ended");
}
export async function stopRemoteProjection(id: string) {
  const { error } = await supabase.rpc("stop_projection_session", { p_id: id });
  if (error) throw error;
}
export async function readRemoteProjection(key: string, signal?: AbortSignal): Promise<RemoteSnapshot | null> {
  const request = supabase.rpc("read_projection_session", { p_key: normalizeProjectionCode(key) });
  const { data, error } = await (signal ? request.abortSignal(signal) : request);
  if (error) throw error;
  return data === null ? null : remoteSnapshotSchema.parse(data);
}

/** Sequential, coalesced writes prevent older verses overtaking newer ones on slow networks. */
export function createProjectionPublisher(write: (frame: ProjectionFrame) => Promise<void>, onStatus: (online: boolean) => void) {
  let pending: ProjectionFrame | null = null;
  let writing = false;
  let closed = false;
  const flush = async () => {
    if (writing || closed) return;
    writing = true;
    while (pending && !closed) {
      const next = pending;
      pending = null;
      try { await write(next); if (!closed) onStatus(true); }
      catch { if (!closed) onStatus(false); break; }
    }
    writing = false;
  };
  return {
    send(frame: ProjectionFrame) { if (closed) return; pending = frame; void flush(); },
    close() { closed = true; pending = null; },
  };
}