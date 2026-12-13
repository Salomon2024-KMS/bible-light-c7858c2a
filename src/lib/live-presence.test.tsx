import { act, cleanup, renderHook } from "@testing-library/react";
import { afterEach, expect, it, vi } from "vitest";
import { useLiveAudience, useLivePresence } from "./live-chat";

const { rpc } = vi.hoisted(() => ({ rpc: vi.fn() }));
vi.mock("@/integrations/supabase/client", () => ({ supabase: { rpc } }));
afterEach(() => { cleanup(); vi.useRealTimers(); vi.clearAllMocks(); });

it("starts with zero and never fetches historic invitations", async () => {
  rpc.mockResolvedValue({ data: [], error: null });
  const { result } = renderHook(() => useLiveAudience("room"));
  await act(async () => {});
  expect(result.current).toEqual([]);
  expect(rpc).toHaveBeenCalledWith("current_live_audience", { p_room: "room" });
});

it("refreshes arrivals and departures and clears errors instead of retaining old people", async () => {
  vi.useFakeTimers();
  const member = { user_id: "viewer", display_name: "Fidèle", role: "viewer" };
  rpc.mockResolvedValueOnce({ data: [member], error: null })
    .mockResolvedValueOnce({ data: [], error: null })
    .mockResolvedValueOnce({ data: [member], error: new Error("offline") });
  const { result } = renderHook(() => useLiveAudience("room"));
  await act(async () => {});
  expect(result.current).toEqual([member]);
  await act(async () => { await vi.advanceTimersByTimeAsync(5000); });
  expect(result.current).toEqual([]);
  await act(async () => { await vi.advanceTimersByTimeAsync(5000); });
  expect(result.current).toEqual([]);
});

it("does not carry people into another room or a missing room", async () => {
  rpc.mockResolvedValue({ data: [{ user_id: "viewer", display_name: "Fidèle", role: "viewer" }], error: null });
  const { result, rerender } = renderHook(({ room }: { room: string | null }) => useLiveAudience(room), { initialProps: { room: "old" as string | null } });
  await act(async () => {});
  expect(result.current).toHaveLength(1);
  rerender({ room: null });
  expect(result.current).toEqual([]);
});

it("announces a separate page session, renews it and leaves on exit", async () => {
  vi.useFakeTimers();
  rpc.mockResolvedValue({ data: true, error: null });
  const { unmount } = renderHook(() => useLivePresence("room", "viewer", true));
  await act(async () => {});
  const initial = rpc.mock.calls[0]?.[1] as { p_session: string };
  expect(initial.p_session).toMatch(/^[0-9a-f-]{36}$/);
  expect(rpc).toHaveBeenCalledWith("touch_live_presence", { p_room: "room", p_session: initial.p_session, p_leave: false });
  await act(async () => { await vi.advanceTimersByTimeAsync(10000); });
  expect(rpc).toHaveBeenCalledTimes(2);
  unmount();
  expect(rpc).toHaveBeenLastCalledWith("touch_live_presence", { p_room: "room", p_session: initial.p_session, p_leave: true });
});

it("never announces the host or an unsigned visitor", () => {
  renderHook(() => useLivePresence("room", "host", false));
  renderHook(() => useLivePresence("room", undefined, true));
  expect(rpc).not.toHaveBeenCalled();
});

it("cleans up a heartbeat that finishes after leaving", async () => {
  let resolve: ((value: { data: boolean; error: null }) => void) | undefined;
  rpc.mockImplementationOnce(() => new Promise((done) => { resolve = done; })).mockResolvedValue({ data: true, error: null });
  const { unmount } = renderHook(() => useLivePresence("room", "viewer", true));
  unmount();
  await act(async () => { resolve?.({ data: true, error: null }); });
  expect(rpc.mock.calls.filter((call) => call[1]?.p_leave === true)).toHaveLength(2);
});