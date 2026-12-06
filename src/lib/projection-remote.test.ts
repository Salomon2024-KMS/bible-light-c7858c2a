import { describe, expect, it, vi } from "vitest";
vi.mock("@/integrations/supabase/client", () => ({ supabase: { rpc: vi.fn() } }));
import { supabase } from "@/integrations/supabase/client";
import { DEFAULT_PROJECTION_SETTINGS } from "./projection";
import { createProjectionPublisher, normalizeProjectionCode, projectionShareUrl, readRemoteProjection, remoteProjectionFrame } from "./projection-remote";
const frame = { text: "Car Dieu a tant aimé le monde", secondText: "", reference: "Jean 3:16", translation: "LSG", secondTranslation: "", blackout: false, clearText: false, settings: DEFAULT_PROJECTION_SETTINGS };
describe("remote projection", () => {
  it("accepts short codes independent of spacing and case", () => {
    expect(normalizeProjectionCode(" lgt-ab12ef ")).toBe("LGT-AB12EF");
    expect(normalizeProjectionCode("ab12ef")).toBe("LGT-AB12EF");
  });
  it("shares the public site, never the Windows loopback address", () => {
    expect(projectionShareUrl("e184f0e8-a7a0-4c0d-83d2-dd10d9ed338b")).toBe("https://bible-light.lovable.app/projection/live?remote=e184f0e8-a7a0-4c0d-83d2-dd10d9ed338b");
  });
  it("sends output-only data and makes bundled backgrounds reachable remotely", () => {
    const remote = remoteProjectionFrame({ ...frame, operatorSecret: "private" } as typeof frame);
    expect(remote.settings.bgUrl).toBe("https://bible-light.lovable.app/bg-bibleshow/bs-004.webp");
    expect(remote).not.toHaveProperty("operatorSecret");
    expect(remoteProjectionFrame({ ...frame, blackout: true, clearText: true }).blackout).toBe(true);
  });
  it("reads the current frame on arrival without requiring another verse change", async () => {
    vi.mocked(supabase.rpc).mockResolvedValueOnce({ data: { status: "live", viewerId: "e184f0e8-a7a0-4c0d-83d2-dd10d9ed338b", frame, revision: 7, updatedAt: new Date().toISOString() }, error: null } as never);
    const snapshot = await readRemoteProjection("LGT-AB12EF");
    expect(snapshot?.status === "live" ? snapshot.frame.reference : null).toBe("Jean 3:16");
  });
  it("serializes updates so a delayed old verse cannot replace the latest", async () => {
    let release: (() => void) | undefined;
    const first = new Promise<void>((resolve) => { release = resolve; });
    const sent: string[] = [];
    const writer = createProjectionPublisher(async (next) => { sent.push(next.reference); if (sent.length === 1) await first; }, vi.fn());
    writer.send(frame);
    writer.send({ ...frame, reference: "Jean 3:17" });
    writer.send({ ...frame, reference: "Jean 3:18" });
    expect(sent).toEqual(["Jean 3:16"]);
    release?.();
    await vi.waitFor(() => expect(sent).toEqual(["Jean 3:16", "Jean 3:18"]));
    writer.close();
    writer.send({ ...frame, reference: "Jean 3:19" });
    expect(sent).toHaveLength(2);
  });
});