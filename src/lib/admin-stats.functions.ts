import { createServerFn } from "@tanstack/react-start";
import { requireSupabaseAuth } from "@/integrations/supabase/auth-middleware";

export type AdminStats = {
  users: { total: number; new7: number; new30: number; active7: number; active30: number; disabled: number; admins: number; providers: Record<string, number> };
  signups: { day: string; n: number }[];
  ai: { day: string; n: number }[];
  aiTotals: { threads: number; messages: number; msgs7: number };
  content: Record<string, number>;
  reading: { minutes30: number; sessions30: number; readers30: number; topBooks: { book: number; name: string; n: number }[] };
  translations: { id: string; name: string; language: string; verses: number }[];
  topUsers: { email: string; n: number }[];
  generatedAt: string;
};

const DAY = 86400000;
const dayKey = (d: Date) => d.toISOString().slice(0, 10);
function series(dates: string[], days: number) {
  const map = new Map<string, number>();
  for (let i = days - 1; i >= 0; i--) map.set(dayKey(new Date(Date.now() - i * DAY)), 0);
  for (const d of dates) {
    const k = d.slice(0, 10);
    if (map.has(k)) map.set(k, (map.get(k) ?? 0) + 1);
  }
  return [...map].map(([day, n]) => ({ day, n }));
}

export const getAdminStats = createServerFn({ method: "GET" })
  .middleware([requireSupabaseAuth])
  .handler(async ({ context }): Promise<AdminStats> => {
    const { requirePerm } = await import("./admin-auth.server");
    await requirePerm(context, "users_view");
    const { supabaseAdmin: db } = await import("@/integrations/supabase/client.server");
    const now = Date.now();

    // Users
    const users: { id: string; email: string; created: string; last: string | null; banned: boolean; provider: string }[] = [];
    for (let page = 1; page <= 50; page++) {
      const { data, error } = await db.auth.admin.listUsers({ page, perPage: 200 });
      if (error) throw new Error(error.message);
      for (const u of data.users) {
        const b = (u as { banned_until?: string | null }).banned_until;
        users.push({ id: u.id, email: u.email ?? "", created: u.created_at, last: u.last_sign_in_at ?? null, banned: !!b && new Date(b).getTime() > now, provider: String(u.app_metadata?.["provider"] ?? "email") });
      }
      if (data.users.length < 200) break;
    }
    const since = (d: number) => now - d * DAY;
    const providers: Record<string, number> = {};
    for (const u of users) providers[u.provider] = (providers[u.provider] ?? 0) + 1;
    const { count: admins } = await db.from("user_roles").select("*", { count: "exact", head: true }).eq("role", "admin");

    const count = async (table: string, filter?: (q: any) => any) => {
      let q = (db.from as any)(table).select("*", { count: "exact", head: true });
      if (filter) q = filter(q);
      const { count: c } = await q;
      return c ?? 0;
    };

    const tables = ["notes", "bookmarks", "highlights", "journal_entries", "prayers", "memory_verses", "reading_plans"] as const;
    const [contentCounts, threads, messages, msgs7] = await Promise.all([
      Promise.all(tables.map((t) => count(t))),
      count("ai_threads"),
      count("ai_messages"),
      count("ai_messages", (q) => q.gte("created_at", new Date(since(7)).toISOString())),
    ]);
    const content: Record<string, number> = {};
    tables.forEach((t, i) => (content[t] = contentCounts[i] ?? 0));

    const { data: aiRows } = await db.from("ai_messages").select("created_at, user_id").eq("role", "user").gte("created_at", new Date(since(30)).toISOString()).limit(10000);
    const perUser = new Map<string, number>();
    for (const r of aiRows ?? []) perUser.set(r.user_id, (perUser.get(r.user_id) ?? 0) + 1);
    const emailOf = new Map(users.map((u) => [u.id, u.email]));
    const topUsers = [...perUser].sort((a, b) => b[1] - a[1]).slice(0, 5).map(([id, n]) => ({ email: emailOf.get(id) ?? "—", n }));

    const { data: logs } = await db.from("reading_log").select("book, seconds, user_id").gte("day", new Date(since(30)).toISOString().slice(0, 10)).limit(20000);
    const { data: books } = await db.from("books").select("num, name_fr");
    const bookName = new Map((books ?? []).map((b) => [b.num, b.name_fr]));
    const byBook = new Map<number, number>();
    let seconds = 0;
    const readers = new Set<string>();
    for (const l of logs ?? []) {
      seconds += l.seconds;
      readers.add(l.user_id);
      byBook.set(l.book, (byBook.get(l.book) ?? 0) + 1);
    }

    const { data: trs } = await db.from("translations").select("id, name, language").order("sort");
    const translations = await Promise.all(
      (trs ?? []).map(async (t) => ({ ...t, verses: await count("verses", (q) => q.eq("translation_id", t.id)) })),
    );

    return {
      users: {
        total: users.length,
        new7: users.filter((u) => new Date(u.created).getTime() > since(7)).length,
        new30: users.filter((u) => new Date(u.created).getTime() > since(30)).length,
        active7: users.filter((u) => u.last && new Date(u.last).getTime() > since(7)).length,
        active30: users.filter((u) => u.last && new Date(u.last).getTime() > since(30)).length,
        disabled: users.filter((u) => u.banned).length,
        admins: admins ?? 0,
        providers,
      },
      signups: series(users.map((u) => u.created), 30),
      ai: series((aiRows ?? []).map((r) => r.created_at), 30),
      aiTotals: { threads, messages, msgs7 },
      content,
      reading: {
        minutes30: Math.round(seconds / 60),
        sessions30: logs?.length ?? 0,
        readers30: readers.size,
        topBooks: [...byBook].sort((a, b) => b[1] - a[1]).slice(0, 5).map(([book, n]) => ({ book, name: bookName.get(book) ?? String(book), n })),
      },
      translations,
      topUsers,
      generatedAt: new Date().toISOString(),
    };
  });
