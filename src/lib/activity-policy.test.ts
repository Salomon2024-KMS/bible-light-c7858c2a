import { describe, expect, it } from "vitest";
import { activityEventSchema, activityPercentage, claimActivities, type QueuedActivity } from "./activity-policy";

describe("active user rankings", () => {
  it("scores the leader 100%, and activity at 90% and 80% proportionally", () => {
    expect(activityPercentage(1000, 1000)).toBe(100);
    expect(activityPercentage(900, 1000)).toBe(90);
    expect(activityPercentage(800, 1000)).toBe(80);
    expect(activityPercentage(0, 0)).toBe(0);
  });
  it("keeps offline event IDs and original dates when claiming an account", () => {
    const event: QueuedActivity = { id: "d535e285-a9bc-41ae-88c3-9c198e9d1c2a", day: "2026-11-28", kind: "dictionary", delta: 1, owner: null };
    const claimed = claimActivities([event], "account-a");
    expect(claimed).toEqual([{ ...event, owner: "account-a" }]);
    expect(claimActivities(claimed, "account-b")).toEqual(claimed);
  });
  it("rejects incomplete readings and accepts complete offline events", () => {
    const event = { id: "d535e285-a9bc-41ae-88c3-9c198e9d1c2a", day: "2026-11-28", kind: "reading", book: 43, chapter: 1 };
    expect(activityEventSchema.safeParse(event).success).toBe(false);
    expect(activityEventSchema.safeParse({ ...event, seconds: 60 }).success).toBe(true);
  });
});