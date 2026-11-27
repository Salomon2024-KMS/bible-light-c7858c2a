import { createServerFn } from "@tanstack/react-start";
import { z } from "zod";
import { requireSupabaseAuth } from "@/integrations/supabase/auth-middleware";
import type { Background } from "./backgrounds";

const cache = new Map<string, { at: number; items: Background[] }>();
const servedUnsplashIds = new Map<string, number>();
const TTL = 60 * 60 * 1000;
const MAX_SERVED_IDS = 5000;

function rememberUnsplashId(id: string) {
  const now = Date.now();
  if (servedUnsplashIds.size >= MAX_SERVED_IDS) {
    for (const [k, at] of servedUnsplashIds) {
      if (now - at > TTL) servedUnsplashIds.delete(k);
    }
    if (servedUnsplashIds.size >= MAX_SERVED_IDS) {
      const first = servedUnsplashIds.keys().next().value;
      if (first) servedUnsplashIds.delete(first);
    }
  }
  servedUnsplashIds.set(id, now);
}

async function pexels(q: string, page: number): Promise<Background[]> {
  const key = process.env['PEXELS_API_KEY'];
  if (!key) return [];
  const r = await fetch(`https://api.pexels.com/v1/search?query=${encodeURIComponent(q)}&per_page=30&page=${page}&orientation=portrait`, { headers: { Authorization: key } });
  if (!r.ok) return [];
  const j = (await r.json()) as { photos?: { id: number; photographer: string; photographer_url: string; src: { tiny: string; original: string } }[] };
  return (j.photos ?? []).map((p) => ({
    id: `px-${p.id}`,
    thumb: p.src.tiny,
    full: `${p.src.original}?auto=compress&cs=tinysrgb&w=1920&fm=webp`,
    source: "pexels" as const,
    author: p.photographer,
    authorUrl: p.photographer_url,
  }));
}

async function unsplash(q: string, page: number): Promise<Background[]> {
  const key = process.env['UNSPLASH_ACCESS_KEY'];
  if (!key) return [];
  const r = await fetch(`https://api.unsplash.com/search/photos?query=${encodeURIComponent(q)}&per_page=30&page=${page}&content_filter=high`, { headers: { Authorization: `Client-ID ${key}` } });
  if (!r.ok) return [];
  const j = (await r.json()) as { results?: { id: string; urls: { raw: string; thumb: string }; user: { name: string; links: { html: string } }; links: { download_location: string } }[] };
  return (j.results ?? []).map((p) => {
    rememberUnsplashId(p.id);
    return {
      id: `us-${p.id}`,
      thumb: p.urls.thumb,
      full: `${p.urls.raw}&w=1920&fm=webp&q=80`,
      source: "unsplash" as const,
      author: p.user.name,
      authorUrl: `${p.user.links.html}?utm_source=bible_light&utm_medium=referral`,
      downloadLocation: p.links.download_location,
    };
  });
}

export const searchBackgrounds = createServerFn({ method: "GET" })
  .inputValidator((d) => z.object({ q: z.string().min(1).max(100), page: z.number().int().min(1).max(50) }).parse(d))
  .handler(async ({ data }) => {
    const k = `${data.q}|${data.page}`;
    const hit = cache.get(k);
    if (hit && Date.now() - hit.at < TTL) return hit.items;
    const [a, b] = await Promise.all([pexels(data.q, data.page).catch(() => []), unsplash(data.q, data.page).catch(() => [])]);
    const items: Background[] = [];
    for (let i = 0; i < Math.max(a.length, b.length); i++) {
      const x = a[i]; if (x) items.push(x);
      const y = b[i]; if (y) items.push(y);
    }
    cache.set(k, { at: Date.now(), items });
    return items;
  });

/** Unsplash API guideline: trigger download tracking when a photo is used. */
export const trackUnsplash = createServerFn({ method: "POST" })
  .middleware([requireSupabaseAuth])
  .inputValidator((d) => z.object({ id: z.string().regex(/^[A-Za-z0-9_-]{1,64}$/) }).parse(d))
  .handler(async ({ data }) => {
    const servedAt = servedUnsplashIds.get(data.id);
    if (!servedAt || Date.now() - servedAt > TTL) {
      servedUnsplashIds.delete(data.id);
      return { ok: false };
    }
    servedUnsplashIds.delete(data.id);
    const key = process.env['UNSPLASH_ACCESS_KEY'];
    // Only photo IDs served by searchBackgrounds can trigger a one-time Unsplash download ping.
    if (key) await fetch(`https://api.unsplash.com/photos/${data.id}/download`, { headers: { Authorization: `Client-ID ${key}` } }).catch(() => undefined);
    return { ok: true };
  });
