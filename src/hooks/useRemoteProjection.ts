import { useEffect, useRef, useState } from "react";
import { createProjectionPublisher, publishRemoteProjection, startRemoteProjection, stopRemoteProjection, type RemoteProjectionSession } from "@/lib/projection-remote";
import type { ProjectionFrame } from "@/lib/projection-sync";

export function useRemoteProjection(frame: ProjectionFrame | null, userId: string | undefined) {
  const [session, setSession] = useState<RemoteProjectionSession | null>(null);
  const [busy, setBusy] = useState(false);
  const [error, setError] = useState(false);
  const [online, setOnline] = useState(true);
  const current = useRef(frame);
  current.current = frame;
  const publisher = useRef<ReturnType<typeof createProjectionPublisher> | null>(null);
  useEffect(() => { setSession(null); }, [userId]);
  useEffect(() => {
    if (!session || !userId) return;
    const writer = createProjectionPublisher((next) => publishRemoteProjection(session.id, next), setOnline);
    publisher.current = writer;
    const heartbeat = () => { if (current.current) writer.send(current.current); };
    heartbeat();
    const timer = window.setInterval(heartbeat, 15000);
    window.addEventListener("online", heartbeat);
    return () => { writer.close(); publisher.current = null; window.clearInterval(timer); window.removeEventListener("online", heartbeat); };
  }, [session, userId]);
  useEffect(() => { if (frame) publisher.current?.send(frame); }, [frame]);
  const start = async (initial: ProjectionFrame) => {
    if (!userId || busy) return;
    setBusy(true); setError(false);
    try { setSession(await startRemoteProjection(initial)); setOnline(true); }
    catch { setError(true); }
    finally { setBusy(false); }
  };
  const stop = async () => {
    if (!session || busy) return;
    setBusy(true); setError(false);
    try { await stopRemoteProjection(session.id); setSession(null); }
    catch { setError(true); }
    finally { setBusy(false); }
  };
  return { session, busy, error, online, start, stop };
}