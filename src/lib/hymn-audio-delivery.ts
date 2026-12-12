/** Stable public playback addresses for published hymns; storage remains private. */
export const HYMN_AUDIO_BASE = "https://bible-light.lovable.app/api/public/hymn-audio/";

export function hymnPlaybackSource(src: string, bundled: boolean): string {
  return !bundled && src.startsWith(HYMN_AUDIO_BASE)
    ? `/api/public/hymn-audio/${src.slice(HYMN_AUDIO_BASE.length)}`
    : src;
}

type Delivery = {
  isPublished: (url: string) => Promise<boolean>;
  sign: (path: string, seconds: number) => Promise<string | null>;
};

export async function deliverHymnAudio(file: string, delivery: Delivery): Promise<Response> {
  const headers = { "Cache-Control": "no-store", "Access-Control-Allow-Origin": "*" };
  if (!/^[A-Za-z0-9_-]{10,80}\.(m4a|mp3)$/.test(file)) {
    return new Response(null, { status: 404, headers });
  }
  if (!(await delivery.isPublished(HYMN_AUDIO_BASE + file))) {
    return new Response(null, { status: 404, headers });
  }
  const url = await delivery.sign(`drive-20261212/${file}`, 60);
  if (!url) return new Response(null, { status: 503, headers });
  return new Response(null, { status: 302, headers: { ...headers, Location: url } });
}