import { useEffect, useRef } from "react";
import { ProjectionCanvas } from "@/components/projection/ProjectionCanvas";
import { liveSceneFrame, type LiveScene, type LiveTransition } from "@/lib/live-scene";

/** One rendered live screen; preview and direct use the same output so what is prepared is what airs. */
export function LiveScreen({
  scene,
  stream,
  mirrored,
  cameraOn,
  version,
  transition,
  label,
}: {
  scene: LiveScene;
  stream: MediaStream | null;
  mirrored: boolean;
  cameraOn: boolean;
  version: number;
  transition: LiveTransition;
  label: string;
}) {
  const video = useRef<HTMLVideoElement>(null);
  useEffect(() => {
    if (video.current) video.current.srcObject = stream;
  }, [stream, scene.kind]);
  return (
    <div role="img" aria-label={label} className="relative aspect-video overflow-hidden rounded-xl bg-foreground/90">
      <div
        key={version}
        className={`absolute inset-0 ${transition === "fade" && version > 0 ? "animate-in fade-in duration-500" : ""}`}
      >
        {scene.kind === "slide" ? (
          <ProjectionCanvas frame={liveSceneFrame(scene)} />
        ) : (
          <>
            <video
              ref={video}
              autoPlay
              playsInline
              muted
              className={`size-full object-cover ${mirrored ? "-scale-x-100" : ""} ${stream && cameraOn ? "" : "invisible"}`}
            />
            <div className="absolute inset-0">
              <ProjectionCanvas frame={liveSceneFrame(scene)} />
            </div>
          </>
        )}
      </div>
    </div>
  );
}
