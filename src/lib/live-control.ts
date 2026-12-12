import { useEffect, useRef } from "react";
import { supabase } from "@/integrations/supabase/client";
import type { LiveScene, LiveTransition } from "./live-scene";

export type LiveProgram = { scene: LiveScene; version: number; transition: LiveTransition };
type ControlRow = { preview: LiveScene | null; program: LiveProgram | null; version: number; updated_by: string | null };

const POLL_MS = 1000;

/** True when a remote update must be applied locally: newer and written by someone else. */
export function shouldApplyControl(row: { version: number; updated_by: string | null }, seen: number, me: string) {
  return row.version > seen && row.updated_by !== me;
}

/**
 * Keeps Preview/Program identical between the preacher and a remote control room.
 * Each side pushes its own edits and adopts the other's; the preacher's device renders the output.
 */
export function useLiveControl(roomId: string | null, me: string | undefined, preview: LiveScene, program: LiveProgram,
  apply: (preview: LiveScene, program: LiveProgram) => void) {
  const seen = useRef(0);
  const lastJson = useRef("");
  const applyRef = useRef(apply);
  applyRef.current = apply;

  useEffect(() => {
    if (!roomId || !me) return;
    let stopped = false;
    let timer: ReturnType<typeof setTimeout>;
    const loop = async () => {
      const { data } = await supabase.from("live_control").select("preview, program, version, updated_by").eq("room_id", roomId).maybeSingle();
      const row = data as unknown as ControlRow | null;
      if (!stopped && row && row.preview && row.program) {
        if (shouldApplyControl(row, seen.current, me)) {
          lastJson.current = JSON.stringify([row.preview, row.program]);
          applyRef.current(row.preview, row.program);
        }
        seen.current = Math.max(seen.current, row.version);
      }
      if (!stopped) timer = setTimeout(() => void loop(), POLL_MS);
    };
    void loop();
    return () => { stopped = true; clearTimeout(timer); };
  }, [roomId, me]);

  useEffect(() => {
    if (!roomId || !me) return;
    const json = JSON.stringify([preview, program]);
    if (json === lastJson.current) return;
    const timer = setTimeout(() => {
      lastJson.current = json;
      void supabase.rpc("push_live_control", { p_room: roomId, p_preview: preview as never, p_program: program as never })
        .then(({ data }) => { if (typeof data === "number") seen.current = Math.max(seen.current, data); });
    }, 300);
    return () => clearTimeout(timer);
  }, [roomId, me, preview, program]);
}

export async function setLiveRegie(roomId: string, userId: string, on: boolean) {
  const { error } = await supabase.rpc("set_live_regie", { p_room: roomId, p_user: userId, p_on: on });
  if (error) throw error;
}
