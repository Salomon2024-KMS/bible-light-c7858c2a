import { useCallback, useEffect, useRef, useState } from "react";

/** Only the broadcaster acquires devices; late requests are stopped on exit. */
export function useStudioMedia(enabled: boolean) {
  const [stream, setStream] = useState<MediaStream | null>(null);
  const [camError, setCamError] = useState(false);
  const [micOn, setMicOn] = useState(true);
  const [camOn, setCamOn] = useState(true);
  const current = useRef<MediaStream | null>(null);
  const generation = useRef(0);
  const controls = useRef({ audio: true, video: true });

  const startCamera = useCallback(async (mode = "user") => {
    if (!enabled) return;
    const request = ++generation.current;
    setCamError(false);
    try {
      const next = await navigator.mediaDevices.getUserMedia({ video: { facingMode: mode }, audio: true });
      if (request !== generation.current) {
        next.getTracks().forEach((track) => track.stop());
        return;
      }
      next.getAudioTracks().forEach((track) => { track.enabled = controls.current.audio; });
      next.getVideoTracks().forEach((track) => { track.enabled = controls.current.video; });
      current.current?.getTracks().forEach((track) => track.stop());
      current.current = next;
      setStream(next);
    } catch {
      if (request === generation.current) setCamError(true);
    }
  }, [enabled]);

  useEffect(() => {
    if (enabled) void startCamera();
    return () => {
      ++generation.current;
      current.current?.getTracks().forEach((track) => track.stop());
      current.current = null;
    };
  }, [enabled, startCamera]);

  const toggle = (kind: "audio" | "video") => {
    const on = !controls.current[kind];
    controls.current[kind] = on;
    (kind === "audio" ? current.current?.getAudioTracks() : current.current?.getVideoTracks())
      ?.forEach((track) => { track.enabled = on; });
    if (kind === "audio") setMicOn(on); else setCamOn(on);
  };

  return { stream, camError, camOn, micOn, startCamera, toggle };
}