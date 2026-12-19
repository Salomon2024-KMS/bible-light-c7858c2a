import { useEffect, useState, useSyncExternalStore } from "react";
import { silenceMusic } from "./music-channel";

/** Quiet enough to stay under a voice; the operator raises it for prayer. */
export const MUSIC_DEFAULT_VOLUME = 0.25;
export const clampVolume = (value: number) => Math.min(1, Math.max(0, Number.isFinite(value) ? value : 0));

/** Imported music stays on the device; this many titles keep the list easy to scroll. */
export const MUSIC_IMPORT_MAX = 100;
/** The list never ends: after the last title comes the first, before the first comes the last. */
export const wrapIndex = (index: number, step: number, length: number) => (length > 0 ? (((index + step) % length) + length) % length : -1);

export type BusTrack = { id: string; name: string; resolve: () => Promise<string | null>; retry: boolean };
export type AudioBusState = {
  /** The title being played, empty when there is none. */
  id: string; name: string; playing: boolean; loading: boolean; error: boolean; volume: number;
  /** Music picked from the phone or the computer, kept for the length of the call or the service. */
  imported: { id: string; name: string }[];
  /** More than one title is lined up, so previous and next mean something. */
  skippable: boolean;
  /** What the other participants receive: background music and voice messages put on air. */
  stream: MediaStream | null;
};

/** Background music for a live service or a call: heard here and sent to everyone, with its own volume. */
export class AudioBus {
  private ctx: AudioContext | null = null;
  private out: MediaStreamAudioDestinationNode | null = null;
  private gain: GainNode | null = null;
  private el: HTMLAudioElement | null = null;
  private files = new Map<string, string>();
  private seq = 0;
  private list: BusTrack[] = [];
  private index = -1;
  private repeatOne = true;
  private resolve: (() => Promise<string | null>) | null = null;
  private retried = false;
  private attempt = 0;
  private clips = new Set<HTMLAudioElement>();
  private listeners = new Set<() => void>();
  private state: AudioBusState = { id: "", name: "", playing: false, loading: false, error: false, volume: MUSIC_DEFAULT_VOLUME, imported: [], skippable: false, stream: null };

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
    // A single title repeats by itself; a list moves on to the next one, and starts again after the last.
    el.addEventListener("ended", () => this.skip(1));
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

  private async start(track: BusTrack) {
    const el = this.element();
    const attempt = ++this.attempt;
    silenceMusic();
    el.pause();
    this.retried = false;
    this.resolve = track.retry ? track.resolve : null;
    el.loop = this.repeatOne || this.list.length < 2;
    this.set({ id: track.id, name: track.name, loading: true, playing: false, error: false, skippable: this.list.length > 1 });
    try {
      const url = await track.resolve();
      if (attempt !== this.attempt) return;
      if (!url) throw new Error("unavailable");
      el.src = url;
      await el.play();
    } catch {
      if (attempt === this.attempt) this.set({ loading: false, playing: false, error: true });
    }
  }

  /**
   * Plays one title of a list, without end until the operator stops it: `repeatOne` repeats that title,
   * otherwise the list rolls on. Must be called from a tap so the device allows sound.
   */
  play(list: BusTrack[], index: number, repeatOne: boolean) {
    const track = list[index];
    if (!track) return Promise.resolve();
    this.list = list; this.index = index; this.repeatOne = repeatOne;
    return this.start(track);
  }

  /** The previous or the next title of the current list. */
  skip(step: 1 | -1) {
    if (this.list.length < 2) return;
    this.index = wrapIndex(this.index, step, this.list.length);
    void this.start(this.list[this.index]!);
  }

  private importedList(imported = this.state.imported): BusTrack[] {
    return imported.map(({ id, name }) => ({ id, name, retry: false, resolve: () => Promise.resolve(this.files.get(id) ?? null) }));
  }

  /** Sound files from the phone or the computer join the list and the first new one starts; they never leave the device as files. */
  addFiles(files: File[]) {
    const added = files.slice(0, Math.max(0, MUSIC_IMPORT_MAX - this.state.imported.length)).map((file) => {
      const id = `file-${++this.seq}`;
      this.files.set(id, URL.createObjectURL(file));
      return { id, name: file.name.replace(/\.[^.]+$/, "") };
    });
    if (!added.length) return Promise.resolve();
    this.set({ imported: [...this.state.imported, ...added] });
    return this.playImported(added[0]!.id);
  }

  playImported(id: string) {
    const list = this.importedList();
    return this.play(list, list.findIndex((track) => track.id === id), false);
  }

  removeImported(id: string) {
    const url = this.files.get(id);
    if (url) URL.revokeObjectURL(url);
    this.files.delete(id);
    const imported = this.state.imported.filter((track) => track.id !== id);
    if (this.state.id === id) { this.stop(); this.set({ imported }); return; }
    this.set({ imported });
    if (!this.files.has(this.state.id)) return;
    this.list = this.importedList(imported);
    this.index = this.list.findIndex((track) => track.id === this.state.id);
    if (this.el) this.el.loop = this.list.length < 2;
    this.set({ skippable: this.list.length > 1 });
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
    this.list = []; this.index = -1;
    this.set({ id: "", name: "", playing: false, loading: false, error: false, skippable: false });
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
    this.files.forEach((url) => URL.revokeObjectURL(url));
    this.files.clear();
    this.set({ stream: null, imported: [] });
  }
}

/** One bus per screen; it is silenced and released when the screen closes. */
export function useAudioBus() {
  const [bus] = useState(() => new AudioBus());
  const state = useSyncExternalStore(bus.subscribe, bus.snapshot, bus.snapshot);
  useEffect(() => () => bus.close(), [bus]);
  return { bus, state };
}
