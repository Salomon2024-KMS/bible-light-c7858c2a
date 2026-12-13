import { act, renderHook, waitFor } from "@testing-library/react";
import { QueryClient, QueryClientProvider } from "@tanstack/react-query";
import type { ReactNode } from "react";
import { beforeEach, describe, expect, it, vi } from "vitest";
import { defaultStandby, loadLiveStandby, saveLiveStandby, type SavedStandby } from "@/lib/live-standby";
import { useLiveStandby } from "./useLiveStandby";

vi.mock("@/lib/live-standby", async (original) => ({
  ...await original<typeof import("@/lib/live-standby")>(),
  loadLiveStandby: vi.fn(), saveLiveStandby: vi.fn(),
}));
const load = vi.mocked(loadLiveStandby);
const save = vi.mocked(saveLiveStandby);
function wrapper() {
  const client = new QueryClient({ defaultOptions: { queries: { retry: false }, mutations: { retry: false } } });
  return ({ children }: { children: ReactNode }) => <QueryClientProvider client={client}>{children}</QueryClientProvider>;
}
beforeEach(() => {
  vi.clearAllMocks();
  load.mockResolvedValue(defaultStandby("Le vainqueur à la croix"));
  save.mockImplementation(async (_room, _owner, scene, followsTitle) => ({
    scene: { ...scene, kind: "slide", poster: scene.poster ?? false }, followsTitle,
  }));
});
describe("durable Studio visual", () => {
  it("waits for restoration and never saves startup defaults over the chosen visual", async () => {
    let finish!: (value: SavedStandby) => void;
    load.mockReturnValue(new Promise((resolve) => { finish = resolve; }));
    const { result } = renderHook(() => useLiveStandby("room", "owner", "Le vainqueur à la croix", true), { wrapper: wrapper() });
    expect(result.current.canEdit).toBe(false);
    act(() => result.current.setText("Too early"));
    const stored = defaultStandby("Titre personnel"); stored.followsTitle = false;
    await act(async () => finish(stored));
    await waitFor(() => expect(result.current.canEdit).toBe(true));
    expect(result.current.scene.text).toBe("Titre personnel");
    expect(save).not.toHaveBeenCalled();
  });
  it("follows a room rename and persists it without losing the selected backdrop", async () => {
    const stored = defaultStandby("Ancien nom");
    stored.scene.settings = { ...stored.scene.settings, bgId: "solid-navy" };
    load.mockResolvedValue(stored);
    const { result, rerender } = renderHook(({ title }) => useLiveStandby("room", "owner", title, true), {
      wrapper: wrapper(), initialProps: { title: "Ancien nom" },
    });
    await waitFor(() => expect(result.current.canEdit).toBe(true));
    rerender({ title: "Le vainqueur à la croix" });
    await waitFor(() => expect(result.current.saved).toBe(true));
    expect(result.current.scene.text).toBe("Le vainqueur à la croix");
    expect(save.mock.calls[0]?.[2].settings.bgId).toBe("solid-navy");
  });
  it("saves only the final rapid text edit and reports a failed save with a retry", async () => {
    const { result } = renderHook(() => useLiveStandby("room", "owner", "Le vainqueur à la croix", true), { wrapper: wrapper() });
    await waitFor(() => expect(result.current.canEdit).toBe(true));
    save.mockRejectedValueOnce(new Error("Offline"));
    act(() => { result.current.setText("Premier texte"); result.current.setText("Texte choisi"); });
    await waitFor(() => expect(result.current.error).toBe(true));
    expect(save).toHaveBeenCalledTimes(1);
    expect(save.mock.calls[0]?.[2].text).toBe("Texte choisi");
    act(() => result.current.retry());
    await waitFor(() => expect(result.current.saved).toBe(true));
    expect(save).toHaveBeenCalledTimes(2);
  });
  it("never opens persistence or writes for a remote operator", () => {
    const { result } = renderHook(() => useLiveStandby("room", "regie", "Le vainqueur à la croix", false), { wrapper: wrapper() });
    act(() => result.current.setText("Not allowed"));
    expect(result.current.canEdit).toBe(false);
    expect(result.current.scene.text).toBe("Le vainqueur à la croix");
    expect(load).not.toHaveBeenCalled();
    expect(save).not.toHaveBeenCalled();
  });
});