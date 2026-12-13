import { act, cleanup, renderHook, waitFor } from "@testing-library/react";
import { afterEach, expect, it, vi } from "vitest";
import { useStudioMedia } from "./useStudioMedia";

function devices() {
  const audio = { enabled: true, stop: vi.fn() };
  const video = { enabled: true, stop: vi.fn() };
  const stream = { getTracks: () => [audio, video], getAudioTracks: () => [audio], getVideoTracks: () => [video] } as unknown as MediaStream;
  const getUserMedia = vi.fn().mockResolvedValue(stream);
  vi.stubGlobal("navigator", { mediaDevices: { getUserMedia } });
  return { audio, video, stream, getUserMedia };
}

afterEach(() => { cleanup(); vi.unstubAllGlobals(); });

it("opens broadcaster camera and microphone automatically and stops them on exit", async () => {
  const d = devices();
  const { result, unmount } = renderHook(() => useStudioMedia(true));
  await waitFor(() => expect(result.current.stream).toBe(d.stream));
  expect(d.getUserMedia).toHaveBeenCalledWith({ video: { facingMode: "user" }, audio: true });
  expect(d.audio.enabled).toBe(true);
  expect(d.video.enabled).toBe(true);
  unmount();
  expect(d.audio.stop).toHaveBeenCalledOnce();
  expect(d.video.stop).toHaveBeenCalledOnce();
});

it("never requests devices for a remote operator or a signed-out visitor", () => {
  const d = devices();
  renderHook(() => useStudioMedia(false));
  expect(d.getUserMedia).not.toHaveBeenCalled();
});

it("keeps camera and microphone independent until explicitly restored", async () => {
  const d = devices();
  const { result } = renderHook(() => useStudioMedia(true));
  await waitFor(() => expect(result.current.stream).toBe(d.stream));
  act(() => result.current.toggle("audio"));
  expect(d.audio.enabled).toBe(false);
  expect(d.video.enabled).toBe(true);
  act(() => result.current.toggle("video"));
  await act(() => result.current.startCamera("environment"));
  expect(d.audio.enabled).toBe(false);
  expect(d.video.enabled).toBe(false);
  act(() => result.current.toggle("audio"));
  act(() => result.current.toggle("video"));
  expect(d.audio.enabled).toBe(true);
  expect(d.video.enabled).toBe(true);
});

it("reports a permission refusal and allows an explicit retry", async () => {
  const d = devices();
  d.getUserMedia.mockRejectedValueOnce(new Error("NotAllowedError"));
  const { result } = renderHook(() => useStudioMedia(true));
  await waitFor(() => expect(result.current.camError).toBe(true));
  expect(result.current.stream).toBeNull();
  await act(() => result.current.startCamera());
  expect(result.current.camError).toBe(false);
  expect(result.current.stream).toBe(d.stream);
});

it("stops devices acquired after the broadcaster has left", async () => {
  const d = devices();
  let resolve!: (stream: MediaStream) => void;
  d.getUserMedia.mockReturnValue(new Promise<MediaStream>((done) => { resolve = done; }));
  const { unmount } = renderHook(() => useStudioMedia(true));
  unmount();
  await act(async () => { resolve(d.stream); });
  expect(d.audio.stop).toHaveBeenCalledOnce();
  expect(d.video.stop).toHaveBeenCalledOnce();
});