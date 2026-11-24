import { Capacitor, registerPlugin, type PluginListenerHandle } from "@capacitor/core";

export type NativeAudioState = {
  trackId: string; title: string; playing: boolean; loading: boolean;
  position: number; errorCode: number;
};
type Limits = { creditDeadline: number; sleepDeadline: number };
type NativeAudio = {
  play(options: Limits & { id: string; title: string; url: string; volume: number; replace: boolean; position: number }): Promise<void>;
  pause(): Promise<void>;
  stop(): Promise<void>;
  volume(options: { value: number }): Promise<void>;
  limits(options: Limits): Promise<void>;
  getState(): Promise<NativeAudioState>;
  addListener(event: "state", listener: (state: NativeAudioState) => void): Promise<PluginListenerHandle>;
};
export const nativeMeditation = Capacitor.isNativePlatform() && Capacitor.getPlatform() === "android";
export const meditationNative = registerPlugin<NativeAudio>("MeditationAudio");