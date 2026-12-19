import { nextDay, type ReadingPlan } from "@/lib/reading-plans";
import type { MemoryVerse } from "@/lib/personal";

export type PlanNotification =
  | { status: "pending"; planId: string; passages: string }
  | { status: "done" }
  | { status: "none" };

export type MemoryNotification =
  | { status: "due"; count: number }
  | { status: "done" }
  | { status: "none" };

export type DashboardNotifications = {
  plan: PlanNotification;
  memory: MemoryNotification;
  pendingCount: number;
};

export function dashboardNotificationIndicator(
  lives: readonly { status: string }[] | undefined,
  pendingCount: number,
): "live" | "gold" | "none" {
  if (lives?.some((live) => live.status === "live")) return "live";
  return pendingCount > 0 ? "gold" : "none";
}

export function summarizeDashboardNotifications(
  plans: ReadingPlan[] | undefined,
  verses: Pick<MemoryVerse, "due_at">[] | undefined,
  now = Date.now(),
): DashboardNotifications {
  const list = plans ?? [];
  let plan: PlanNotification = { status: "none" };
  if (list.length > 0) {
    let pending: PlanNotification | null = null;
    for (const p of list) {
      const next = nextDay(p);
      if (next) {
        pending = { status: "pending", planId: p.id, passages: next.passages };
        break;
      }
    }
    plan = pending ?? { status: "done" };
  }

  const memList = verses ?? [];
  let memory: MemoryNotification = { status: "none" };
  if (memList.length > 0) {
    const dueCount = memList.filter((m) => new Date(m.due_at).getTime() <= now).length;
    memory = dueCount > 0 ? { status: "due", count: dueCount } : { status: "done" };
  }

  const pendingCount = (plan.status === "pending" ? 1 : 0) + (memory.status === "due" ? memory.count : 0);
  return { plan, memory, pendingCount };
}