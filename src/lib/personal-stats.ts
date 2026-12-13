export type ReadActivity = { day: string; book: number; chapter: number; seconds: number };

/** Group actual readings by UTC day and passage, retaining all recorded durations. */
export function summarizeReadings(rows: ReadActivity[], today = new Date().toISOString().slice(0, 10)) {
  const grouped = new Map<string, ReadActivity>();
  for (const row of rows) {
    const key = `${row.day}:${row.book}:${row.chapter}`;
    const previous = grouped.get(key);
    grouped.set(key, { ...row, seconds: (previous?.seconds ?? 0) + row.seconds });
  }
  const readings = [...grouped.values()].sort((a, b) => b.day.localeCompare(a.day) || a.book - b.book || a.chapter - b.chapter);
  const days = [...new Set(readings.map((r) => r.day))].sort();
  let record = 0;
  let run = 0;
  let previous = "";
  for (const day of days) {
    const distance = (Date.parse(`${day}T00:00:00Z`) - Date.parse(`${previous}T00:00:00Z`)) / 86400000;
    run = distance === 1 ? run + 1 : 1;
    record = Math.max(record, run);
    previous = day;
  }
  const seconds = rows.reduce((total, row) => total + row.seconds, 0);
  const week = Array.from({ length: 7 }, (_, i) => {
    const day = new Date(Date.parse(`${today}T00:00:00Z`) - (6 - i) * 86400000).toISOString().slice(0, 10);
    return { day, seconds: rows.filter((r) => r.day === day).reduce((total, r) => total + r.seconds, 0) };
  });
  return { readings, week, record, seconds, activeDays: days.length, averageSeconds: days.length ? seconds / days.length : 0,
    chapters: new Set(rows.map((r) => `${r.book}:${r.chapter}`)).size };
}

/** Fail rather than showing false zeroes, and do not silently truncate personal histories. */
export async function readAllActivity<T>(page: (from: number, to: number) => PromiseLike<{ data: T[] | null; error: unknown }>): Promise<T[]> {
  const rows: T[] = [];
  for (let from = 0; ; from += 1000) {
    const result = await page(from, from + 999);
    if (result.error) throw result.error;
    const batch = result.data ?? [];
    rows.push(...batch);
    if (batch.length < 1000) return rows;
  }
}