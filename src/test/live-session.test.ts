import { beforeEach, describe, expect, it, vi } from "vitest";
const rpc = vi.hoisted(() => vi.fn());
vi.mock("@/integrations/supabase/client", () => ({ supabase: { rpc } }));
import { setLiveRoomOnAir } from "@/lib/live-room";
describe("live session lifecycle", () => {
  beforeEach(() => rpc.mockReset());
  it("stopping ends the session instead of preserving its invitation", async () => {
    rpc.mockResolvedValue({ data: true, error: null });
    await setLiveRoomOnAir("session", false);
    expect(rpc).toHaveBeenCalledWith("set_live_status", { p_room: "session", p_status: "ended" });
  });
  it("cannot report a refused restart as successful", async () => {
    rpc.mockResolvedValue({ data: false, error: null });
    await expect(setLiveRoomOnAir("ended-session", true)).rejects.toThrow("Live status was not changed");
  });
});
