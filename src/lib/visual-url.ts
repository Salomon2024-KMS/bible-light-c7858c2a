import { isMobileApp } from "@/lib/mobile-app";

/** Public site that serves every background picture to the Android app. */
export const VISUALS_ORIGIN = "https://bible-light.lovable.app";

const HOSTED_VISUAL = /^\/(?:bg-online|bg-bibleshow|bg-exclusive|__l5e\/assets-v1)\//;

/**
 * Background pictures are never packaged in the Android app (it keeps the download small
 * for Bible texts): there, catalog paths are loaded from the public site instead.
 */
export function hostedVisualUrl(url: string, installed: boolean): string {
  return installed && HOSTED_VISUAL.test(url) ? VISUALS_ORIGIN + url : url;
}

export const visualUrl = (url: string): string => hostedVisualUrl(url, isMobileApp);
