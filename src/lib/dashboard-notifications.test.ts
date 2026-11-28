import { describe, expect, it } from "vitest";
import { summarizeDashboardNotifications } from "./dashboard-notifications";
import type { ReadingPlan } from "./reading-plans";

const NOW = new Date("2026-11-28T15:00:00Z").getTime();

const makePlan = (id: string, completed: number[]): ReadingPlan => ({
  id,
  title: "Évangiles",
  thread_id: null,
  days: [
    { day: 1, passages: "Luc 5", theme: "Appel" },
    { day: 2, passages: "Luc 6", theme: "Béatitudes" },
  ],
  completed,
  updated_at: "2026-11-28T10:00:00Z",
});

describe("summarizeDashboardNotifications", () => {
  it("returns empty states and 0 pending when there are no plans or verses", () => {
    const res = summarizeDashboardNotifications([], [], NOW);
    expect(res).toEqual({
      plan: { status: "none" },
      memory: { status: "none" },
      pendingCount: 0,
    });
  });

  it("reports pending reading passage and due memory verses count", () => {
    const res = summarizeDashboardNotifications(
      [makePlan("p1", [1])],
      [
        { due_at: "2026-11-27T12:00:00Z" },
        { due_at: "2026-11-28T15:00:00Z" },
        { due_at: "2026-11-29T12:00:00Z" },
      ],
      NOW,
    );
    expect(res.plan).toEqual({ status: "pending", planId: "p1", passages: "Luc 6" });
    expect(res.memory).toEqual({ status: "due", count: 2 });
    expect(res.pendingCount).toBe(3);
  });

  it("clears the badge when all plans are completed and no verses are due", () => {
    const res = summarizeDashboardNotifications(
      [makePlan("p1", [1, 2])],
      [{ due_at: "2026-11-30T12:00:00Z" }],
      NOW,
    );
    expect(res.plan).toEqual({ status: "done" });
    expect(res.memory).toEqual({ status: "done" });
    expect(res.pendingCount).toBe(0);
  });
});