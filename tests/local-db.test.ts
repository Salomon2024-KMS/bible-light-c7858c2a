import { beforeEach, describe, expect, mock, test } from "bun:test";

let userId: string | null = null;
let fail = false;
const cloud = new Map<string, Record<string, unknown>[]>();
const storage = new Map<string, string>();
Object.assign(globalThis, { localStorage: {
  getItem: (key: string) => storage.get(key) ?? null,
  setItem: (key: string, value: string) => storage.set(key, value),
} });
mock.module("../src/integrations/supabase/client", () => ({ supabase: {
  auth: { getSession: async () => ({ data: { session: userId ? { user: { id: userId } } : null } }) },
  from: (table: string) => ({
    upsert: async (row: Record<string, unknown>, opts: { onConflict: string }) => {
      if (fail) return { error: new Error("offline") };
      if (table === "memory_verses" && "updated_at" in row) throw new Error("unknown column");
      const rows = cloud.get(table) ?? [];
      const fields = opts.onConflict.split(",");
      if (!rows.some((old) => fields.every((field) => old[field] === row[field]))) rows.push({ ...row });
      cloud.set(table, rows);
      return { error: null };
    },
    select: () => {
      const filters: Record<string, unknown> = {};
      const query = {
        eq: (key: string, value: unknown) => { filters[key] = value; return query; },
        order: async () => ({ data: fail ? null : (cloud.get(table) ?? []).filter((row) => Object.entries(filters).every(([k, v]) => row[k] === v)), error: fail ? new Error("offline") : null }),
      };
      return query;
    },
  }),
} }));
const { pInsert, pList, syncPersonalData } = await import("../src/lib/local-db");
beforeEach(() => { userId = null; fail = false; cloud.clear(); storage.clear(); });

describe("guest personal data transfer", () => {
  for (const table of ["journal_entries", "prayers", "memory_verses", "reading_plans"] as const) {
    test(`${table} remains visible after login and is imported once`, async () => {
      const row = await pInsert<{ id: string }>(table, { content: "Parcours conservé", book: 43, chapter: 3, verse: 16 });
      expect(await pList(table, { order: "created_at" })).toHaveLength(1);
      userId = "account-a";
      await Promise.all([syncPersonalData(), syncPersonalData()]);
      expect(await pList(table, { order: "created_at" })).toMatchObject([{ id: row.id, user_id: "account-a" }]);
      expect(cloud.get(table)).toHaveLength(1);
      expect(JSON.parse(storage.get(`bible-light.local.${table}`) ?? "[]")).toHaveLength(0);
    });
  }
  test("a failed transfer stays visible, retries, and is not imported into another account", async () => {
    await pInsert("journal_entries", { content: "Private guest entry" });
    userId = "account-a"; fail = true;
    expect(await pList("journal_entries", { order: "created_at" })).toHaveLength(1);
    userId = "account-b"; fail = false;
    expect(await pList("journal_entries", { order: "created_at" })).toHaveLength(0);
    userId = "account-a";
    expect(await pList("journal_entries", { order: "created_at" })).toHaveLength(1);
    expect(cloud.get("journal_entries")?.[0]?.user_id).toBe("account-a");
  });
  test("an already memorized verse keeps cloud progress without duplicating it", async () => {
    cloud.set("memory_verses", [{ id: "existing", user_id: "account-a", book: 43, chapter: 3, verse: 16, reps: 8 }]);
    await pInsert("memory_verses", { book: 43, chapter: 3, verse: 16, reps: 0 });
    userId = "account-a";
    await syncPersonalData();
    expect(cloud.get("memory_verses")).toMatchObject([{ id: "existing", reps: 8 }]);
    expect(cloud.get("memory_verses")).toHaveLength(1);
  });
});