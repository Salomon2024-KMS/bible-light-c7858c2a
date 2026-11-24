/** AdMob identifiers (public, safe in code). Used by the native app shell (Capacitor AdMob plugin). */
export const ADMOB = {
  android: {
    appId: "ca-app-pub-6810358487629351~3382221048",
    interstitial: "ca-app-pub-6810358487629351/3897226366",
    rewarded: "ca-app-pub-6810358487629351/2869059034",
    appOpen: "ca-app-pub-6810358487629351/8281078528",
  },
} as const;

// eslint-disable-next-line @typescript-eslint/no-explicit-any
type AnyPlugin = any;
declare global { interface Window { Capacitor?: AnyPlugin } }

export type AdPlatform = "android" | "web";

export function adPlatform(): AdPlatform {
  if (typeof window === "undefined") return "web";
  const p = window.Capacitor?.getPlatform?.();
  return p === "android" ? p : "web";
}

/** Native AdMob plugin when running inside the packaged app; null on the web. */
export function nativeAdMob(): AnyPlugin | null {
  if (adPlatform() === "web") return null;
  return window.Capacitor?.Plugins?.AdMob ?? null;
}

let initDone = false;
async function init(ad: AnyPlugin) {
  if (initDone) return;
  await ad.initialize?.({});
  initDone = true;
}

/** Shows a native rewarded ad. */
export async function nativeRewarded(): Promise<"granted" | "closed" | "unavailable"> {
  const ad = nativeAdMob();
  const plat = adPlatform();
  if (!ad || plat === "web") return "unavailable";
  try {
    await init(ad);
    await ad.prepareRewardVideoAd({ adId: ADMOB[plat].rewarded });
    const reward = await ad.showRewardVideoAd();
    return reward ? "granted" : "closed";
  } catch {
    return "unavailable";
  }
}

/** Shows a native interstitial; resolves true when shown. */
export async function nativeInterstitial(): Promise<boolean> {
  const ad = nativeAdMob();
  const plat = adPlatform();
  if (!ad || plat === "web") return false;
  try {
    await init(ad);
    await ad.prepareInterstitial({ adId: ADMOB[plat].interstitial });
    await ad.showInterstitial();
    return true;
  } catch {
    return false;
  }
}

/** Shows the App Open ad at launch (Android app only); resolves true when shown. */
export async function nativeAppOpen(): Promise<boolean> {
  const ad = nativeAdMob();
  const plat = adPlatform();
  if (!ad || plat === "web" || typeof ad.prepareAppOpen !== "function" || typeof ad.showAppOpen !== "function") return false;
  try {
    await init(ad);
    await ad.prepareAppOpen({ adId: ADMOB[plat].appOpen });
    await ad.showAppOpen();
    return true;
  } catch {
    return false;
  }
}
