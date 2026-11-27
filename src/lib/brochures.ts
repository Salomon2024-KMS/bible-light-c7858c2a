import { queryOptions } from "@tanstack/react-query";
import { gunzipSync, strFromU8 } from "fflate";
import { kvGet, kvSet } from "@/lib/offline";

export type BrochureMeta = {
  c: string;
  y: number;
  t: string;
  e: string;
  d: string;
  l: string;
  p: number;
  s: "SHP" | "VGR";
};

export type BrochureParagraph = [number, string];
export type BrochureSort = "date-asc" | "date-desc" | "title-asc";

const INDEX_KV_KEY = "brochures_index_v1";
const yearKvKey = (year: number) => `brochures_year_${year}_v1`;
const REMOTE_BROCHURES_ORIGIN = "https://bible-light.lovable.app";

let indexPromise: Promise<BrochureMeta[]> | null = null;
const yearCache = new Map<number, Promise<Record<string, BrochureParagraph[]>>>();

export function normalizeSearch(value: string): string {
  return value
    .normalize("NFD")
    .replace(/[\u0300-\u036f]/g, "")
    .toLowerCase()
    .trim();
}

export function brochureYears(list: BrochureMeta[]): number[] {
  const years = new Set<number>();
  for (const item of list) years.add(item.y);
  return Array.from(years).sort((a, b) => a - b);
}

export function filterBrochures(
  list: BrochureMeta[],
  opts: { query?: string; year?: number | "all"; sort?: BrochureSort } = {},
): BrochureMeta[] {
  const q = normalizeSearch(opts.query ?? "");
  const year = opts.year ?? "all";
  const sort = opts.sort ?? "date-asc";

  const filtered = list.filter((b) => {
    if (year !== "all" && b.y !== year) return false;
    if (!q) return true;
    return (
      normalizeSearch(b.c).includes(q) ||
      normalizeSearch(b.t).includes(q) ||
      normalizeSearch(b.e).includes(q) ||
      normalizeSearch(b.l).includes(q) ||
      normalizeSearch(b.d).includes(q)
    );
  });

  const sorted = [...filtered];
  if (sort === "date-desc") {
    sorted.sort((a, b) => b.c.localeCompare(a.c));
  } else if (sort === "title-asc") {
    sorted.sort((a, b) => a.t.localeCompare(b.t, "fr", { sensitivity: "base" }));
  } else {
    sorted.sort((a, b) => a.c.localeCompare(b.c));
  }
  return sorted;
}

export function decodeBrochureBytes<T>(buf: Uint8Array): T {
  const isGzip = buf.length >= 2 && buf[0] === 0x1f && buf[1] === 0x8b;
  const text = isGzip ? strFromU8(gunzipSync(buf)) : strFromU8(buf);
  return JSON.parse(text) as T;
}

async function parseGzipJson<T>(res: Response): Promise<T> {
  const buf = new Uint8Array(await res.arrayBuffer());
  return decodeBrochureBytes<T>(buf);
}

async function fetchBrochureResource<T>(path: string, parse: (res: Response) => Promise<T>): Promise<T> {
  const candidates = [path];
  if (typeof window !== "undefined" && window.location.origin !== REMOTE_BROCHURES_ORIGIN) {
    candidates.push(`${REMOTE_BROCHURES_ORIGIN}${path}`);
  }
  let lastErr: unknown;
  for (const url of candidates) {
    try {
      const res = await fetch(url);
      if (!res.ok) throw new Error(`brochures ${url} ${res.status}`);
      return await parse(res);
    } catch (err) {
      lastErr = err;
    }
  }
  throw lastErr instanceof Error ? lastErr : new Error(`brochures ${path} failed`);
}

export async function loadBrochureIndex(): Promise<BrochureMeta[]> {
  if (!indexPromise) {
    indexPromise = (async () => {
      const cached = await kvGet<BrochureMeta[]>(INDEX_KV_KEY).catch(() => undefined);
      if (cached && cached.length > 0) return cached;
      const data = await fetchBrochureResource<BrochureMeta[]>("/brochures/index.json", async (res) => {
        const parsed = await parseGzipJson<BrochureMeta[]>(res);
        if (!Array.isArray(parsed) || parsed.length === 0) throw new Error("invalid brochures index");
        return parsed;
      });
      void kvSet(INDEX_KV_KEY, data).catch(() => {});
      return data;
    })().catch((err) => {
      indexPromise = null;
      throw err;
    });
  }
  return indexPromise;
}

export async function loadBrochureYear(year: number): Promise<Record<string, BrochureParagraph[]>> {
  const existing = yearCache.get(year);
  if (existing) return existing;
  const promise = (async () => {
    const cached = await kvGet<Record<string, BrochureParagraph[]>>(yearKvKey(year)).catch(() => undefined);
    if (cached && Object.keys(cached).length > 0) return cached;
    const data = await fetchBrochureResource<Record<string, BrochureParagraph[]>>(
      `/brochures/${year}.json.gz`,
      async (res) => {
        const parsed = await parseGzipJson<Record<string, BrochureParagraph[]>>(res);
        if (!parsed || typeof parsed !== "object" || Array.isArray(parsed)) throw new Error(`invalid brochures ${year}`);
        return parsed;
      },
    );
    void kvSet(yearKvKey(year), data).catch(() => {});
    return data;
  })().catch((err) => {
    yearCache.delete(year);
    throw err;
  });
  yearCache.set(year, promise);
  return promise;
}

export const brochureIndexQuery = () =>
  queryOptions({
    queryKey: ["brochures-index"],
    queryFn: loadBrochureIndex,
    staleTime: Infinity,
  });

export const brochureDetailQuery = (code: string) =>
  queryOptions({
    queryKey: ["brochure-detail", code],
    queryFn: async () => {
      const index = await loadBrochureIndex();
      const idx = index.findIndex((b) => b.c === code);
      if (idx < 0) return null;
      const meta = index[idx]!;
      const yearData = await loadBrochureYear(meta.y);
      const paragraphs = yearData[meta.c] ?? [];
      const prev = idx > 0 ? index[idx - 1] : undefined;
      const next = idx + 1 < index.length ? index[idx + 1] : undefined;
      return { meta, paragraphs, prev, next };
    },
    staleTime: Infinity,
  });