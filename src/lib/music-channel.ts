import { useSyncExternalStore } from "react";

type MusicChannel = "hymn" | "meditation";
let owner: MusicChannel | null = null;
let version = 0;
const listeners = new Set<() => void>();
const stops = new Map<MusicChannel, () => void | Promise<void>>();
const notify = () => listeners.forEach((fn) => fn());

/** Register without importing the other engine: avoids circular dependencies. */
export function registerMusicChannel(channel: MusicChannel, stop: () => void | Promise<void>) {
  stops.set(channel, stop);
}

/** Ownership changes synchronously; native shutdown may finish asynchronously. */
export function claimMusicChannel(channel: MusicChannel) {
  const previous = owner;
  owner = channel;
  const attempt = ++version;
  const ready = previous && previous !== channel ? stops.get(previous)?.() : undefined;
  notify();
  return { ready, current: () => owner === channel && version === attempt };
}

/** A voice message is not a music engine: it only silences whatever music is playing. */
export function silenceMusic() {
  const previous = owner;
  if (!previous) return;
  owner = null;
  ++version;
  void stops.get(previous)?.();
  notify();
}

export const ownsMusicChannel = (channel: MusicChannel) => owner === channel;
export function releaseMusicChannel(channel: MusicChannel) {
  if (owner !== channel) return;
  owner = null;
  ++version;
  notify();
}
export function useMusicChannel() {
  return useSyncExternalStore((fn) => { listeners.add(fn); return () => { listeners.delete(fn); }; }, () => owner, () => null);
}