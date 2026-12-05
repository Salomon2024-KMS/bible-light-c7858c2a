import { afterEach, describe, expect, it, vi } from "vitest";
import { DEFAULT_PROJECTION_SETTINGS } from "./projection";
import { openProjectionChannel, projectionFrameSchema, type ProjectionFrame } from "./projection-sync";

const frame: ProjectionFrame = {
  text: "Texte biblique fourni par le lecteur", secondText: "", reference: "Jean 3:16",
  translation: "LSG", secondTranslation: "", settings: DEFAULT_PROJECTION_SETTINGS,
  blackout: false, clearText: false,
};
class LocalChannel {
  static channels: LocalChannel[] = [];
  onmessage: ((event: { data: unknown }) => void) | null = null;
  constructor(public name: string) { LocalChannel.channels.push(this); }
  postMessage(data: unknown) {
    for (const peer of LocalChannel.channels) {
      if (peer !== this && peer.name === this.name) peer.onmessage?.({ data });
    }
  }
  close() { LocalChannel.channels = LocalChannel.channels.filter((peer) => peer !== this); }
}
afterEach(() => { vi.unstubAllGlobals(); LocalChannel.channels = []; });
describe("Projection double écran", () => {
  it("synchronise le bandeau bas et les surfaces d’incrustation", () => {
    vi.stubGlobal("BroadcastChannel", LocalChannel);
    const received = vi.fn();
    const operator = openProjectionChannel("regie-keying", vi.fn());
    const output = openProjectionChannel("regie-keying", received);
    for (const bgId of ["transparent", "chroma-green"]) {
      const keyedFrame: ProjectionFrame = { ...frame, settings: { ...frame.settings, layout: "lower-third", bgId } };
      operator.send({ type: "frame", frame: keyedFrame });
      expect(received).toHaveBeenLastCalledWith({ type: "frame", frame: keyedFrame });
    }
    operator.close(); output.close();
  });
  it("transmet le texte, le fond et les réglages à l’écran de la même régie", () => {
    vi.stubGlobal("BroadcastChannel", LocalChannel);
    const received = vi.fn();
    const operator = openProjectionChannel("regie-a", vi.fn());
    const output = openProjectionChannel("regie-a", received);
    operator.send({ type: "frame", frame });
    expect(received).toHaveBeenCalledWith({ type: "frame", frame });
    operator.close(); output.close();
  });
  it("n’envoie jamais les changements à une autre régie", () => {
    vi.stubGlobal("BroadcastChannel", LocalChannel);
    const received = vi.fn();
    const operator = openProjectionChannel("regie-a", vi.fn());
    const output = openProjectionChannel("regie-b", received);
    operator.send({ type: "frame", frame });
    expect(received).not.toHaveBeenCalled();
    operator.close(); output.close();
  });
  it("ne transmet pas les boutons ou les panneaux de paramètres", () => {
    const result = projectionFrameSchema.parse({ ...frame, drawerOpen: true, buttons: ["Quitter"] });
    expect(result).not.toHaveProperty("drawerOpen");
    expect(result).not.toHaveProperty("buttons");
    expect(result.text).toBe(frame.text);
  });
  it("transmet indépendamment l’écran noir et le fond seul", () => {
    expect(projectionFrameSchema.parse({ ...frame, blackout: true }).blackout).toBe(true);
    expect(projectionFrameSchema.parse({ ...frame, clearText: true }).clearText).toBe(true);
  });
  it("synchronise sans BroadcastChannel avec les événements locaux", () => {
    vi.stubGlobal("BroadcastChannel", undefined);
    const received = vi.fn();
    const output = openProjectionChannel("regie-fallback", received);
    window.dispatchEvent(new StorageEvent("storage", {
      key: "bible-light.projection.live.regie-fallback",
      newValue: JSON.stringify({ message: { type: "frame", frame } }),
    }));
    expect(received).toHaveBeenCalledWith({ type: "frame", frame });
    output.close();
  });
});
