import { useEffect, useState, useSyncExternalStore } from "react";
import { silenceMusic } from "./music-channel";

/** Quiet enough to stay under a voice; the operator raises it for prayer. */
export const MUSIC_DEFAULT_VOLUME = 0.25;
export const clampVolume = (value: number) => Math.min(1, Math.max(0, Number.isFinite(value) ? value : 0));

export type AudioBusState = {
  name: string; playing: boolean; loading: boolean; error: boolean; volume: number;
  /** What the other participants receive: background music and voice messages put on air. */
  stream: MediaStream | null;
};

/** Background music for a live service or a call: heard here and sent to everyone, with its own volume. */
export class AudioBus {
  private ctx: AudioContext | null = null;
  private out: MediaStreamAudioDestinationNode | null = null;
  private gain: GainNode | null = null;
  private el: HTMLAudioElement | null = null;
  private objectUrl: string | null = null;
  private resolve: (() => Promise<string | null>) | null = null;
  private retried = false;
  private attempt = 0;
  private clips = new Set<HTMLAudioElement>();
  private listeners = new Set<() => void>();
  private state: AudioBusState = { name: "", playing: false, loading: false, error: false, volume: MUSIC_DEFAULT_VOLUME, stream: null };

  subscribe = (fn: () => void) => { this.listeners.add(fn); return () => { this.listeners.delete(fn); }; };
  snapshot = () => this.state;
  private set(patch: Partial<AudioBusState>) { this.state = { ...this.state, ...patch }; this.listeners.forEach((fn) => fn()); }

  private graph() {
    if (!this.ctx || !this.out || !this.gain) {
      this.ctx = new AudioContext();
      this.out = this.ctx.createMediaStreamDestination();
      this.gain = this.ctx.createGain();
      this.gain.gain.value = this.state.volume;
      this.gain.connect(this.out);
      this.gain.connect(this.ctx.destination);
      this.el = null;
      this.set({ stream: this.out.stream });
    }
    void this.ctx.resume().catch(() => {});
    return { ctx: this.ctx, out: this.out, gain: this.gain };
  }

  private element() {
    if (this.el) return this.el;
    const { ctx, gain } = this.graph();
    const el = new Audio();
    el.crossOrigin = "anonymous";
    el.loop = true;
    ctx.createMediaElementSource(el).connect(gain);
    el.addEventListener("playing", () => this.set({ playing: true, loading: false, error: false }));
    el.addEventListener("pause", () => this.set({ playing: false }));
    el.addEventListener("waiting", () => this.set({ loading: true }));
    el.addEventListener("error", () => {
      // Catalogue links expire: one fresh link resumes where the music stopped.
      const again = this.resolve;
      if (again && !this.retried && this.state.name) {
        this.retried = true;
        const at = el.currentTime, attempt = this.attempt;
        void again().then((url) => {
          if (attempt !== this.attempt) return;
          if (!url) { this.set({ playing: false, loading: false, error: true }); return; }
          el.src = url;
          el.addEventListener("loadedmetadata", () => { el.currentTime = at; }, { once: true });
          void el.play().catch(() => this.set({ playing: false, loading: false, error: true }));
        }).catch(() => this.set({ playing: false, loading: false, error: true }));
        return;
      }
      this.set({ playing: false, loading: false, error: true });
    });
    this.el = el;
    return el;
  }

  private release() {
    if (this.objectUrl) URL.revokeObjectURL(this.objectUrl);
    this.objectUrl = null;
  }

  private async start(name: string, resolve: () => Promise<string | null>, retry: boolean) {
    const el = this.element();
    const attempt = ++this.attempt;
    silenceMusic();
    el.pause();
    this.retried = false;
    this.resolve = retry ? resolve : null;
    this.set({ name, loading: true, playing: false, error: false });
    try {
      const url = await resolve();
      if (attempt !== this.attempt) return;
      if (!url) throw new Error("unavailable");
      el.src = url;
      await el.play();
    } catch {
      if (attempt === this.attempt) this.set({ loading: false, playing: false, error: true });
    }
  }

  /** A catalogue track; must be called from a tap so the device allows sound. */
  playUrl(name: string, resolve: () => Promise<string | null>) {
    this.release();
    return this.start(name, resolve, true);
  }

  /** A sound file from the phone or the computer; it never leaves the device as a file. */
  playFile(file: File) {
    this.release();
    const url = URL.createObjectURL(file);
    this.objectUrl = url;
    return this.start(file.name.replace(/\.[^.]+$/, ""), () => Promise.resolve(url), false);
  }

  toggle() {
    const el = this.el;
    if (!el || !this.state.name) return;
    if (el.paused) { this.graph(); void el.play().catch(() => this.set({ error: true })); } else el.pause();
  }

  stop() {
    ++this.attempt;
    this.resolve = null;
    if (this.el) { this.el.pause(); this.el.removeAttribute("src"); this.el.load(); }
    this.release();
    this.set({ name: "", playing: false, loading: false, error: false });
  }

  setVolume(value: number) {
    const volume = clampVolume(value);
    if (this.gain) this.gain.gain.value = volume;
    this.set({ volume });
  }

  /** Puts one recording on air at full level, over the music; resolves when it has been heard. */
  async playClip(blob: Blob) {
    const { ctx, out } = this.graph();
    const url = URL.createObjectURL(blob);
    const el = new Audio(url);
    const node = ctx.createMediaElementSource(el);
    node.connect(out);
    node.connect(ctx.destination);
    this.clips.add(el);
    const done = () => { node.disconnect(); URL.revokeObjectURL(url); this.clips.delete(el); };
    try {
      await new Promise<void>((resolve, reject) => {
        el.onended = () => resolve();
        el.onerror = () => reject(new Error("clip"));
        el.play().catch(reject);
      });
    } finally { done(); }
  }

  close() {
    this.stop();
    this.clips.forEach((el) => el.pause());
    this.clips.clear();
    void this.ctx?.close().catch(() => {});
    this.ctx = null; this.out = null; this.gain = null; this.el = null;
    this.set({ stream: null });
  }
}

/** One bus per screen; it is silenced and released when the screen closes. */
export function useAudioBus() {
  const [bus] = useState(() => new AudioBus());
  const state = useSyncExternalStore(bus.subscribe, bus.snapshot, bus.snapshot);
  useEffect(() => () => bus.close(), [bus]);
  return { bus, state };
}
