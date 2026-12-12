import { describe, expect, it } from "vitest";
import { shouldApplyControl } from "./live-control";

describe("remote control room sync", () => {
  it("adopts a newer change from the other device", () => {
    expect(shouldApplyControl({ version: 5, updated_by: "regie" }, 4, "host")).toBe(true);
  });
  it("ignores its own echo and stale versions", () => {
    expect(shouldApplyControl({ version: 5, updated_by: "host" }, 4, "host")).toBe(false);
    expect(shouldApplyControl({ version: 3, updated_by: "regie" }, 4, "host")).toBe(false);
  });
});
