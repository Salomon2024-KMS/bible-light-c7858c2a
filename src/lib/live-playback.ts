/** A WebRTC MediaStream has no DVR: this measures only the viewer's pause. */
export function pauseSeconds(start: number | null, now: number) {
  return start === null ? 0 : Math.max(0, Math.floor((now - start) / 1000));
}

export function formatLiveDelay(seconds: number) {
  const total = Math.max(0, Math.floor(seconds));
  return `-${Math.floor(total / 60)}:${String(total % 60).padStart(2, "0")}`;
}