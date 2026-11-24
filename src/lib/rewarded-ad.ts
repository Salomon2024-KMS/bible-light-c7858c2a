/** Rewarded ads: native AdMob inside the app; Google Ad Manager (GPT) on web if VITE_GAM_REWARDED_UNIT is set. */
import { nativeAdMob, nativeRewarded } from "./admob";
export const REWARDED_UNIT: string = import.meta.env["VITE_GAM_REWARDED_UNIT"] ?? "";

// eslint-disable-next-line @typescript-eslint/no-explicit-any
type Gpt = any;
declare global { interface Window { googletag?: Gpt } }

function loadGpt(): Promise<Gpt> {
  return new Promise((resolve, reject) => {
    if (typeof window === "undefined") return reject(new Error("ssr"));
    window.googletag = window.googletag ?? ({ cmd: [] } as unknown as Gpt);
    if (!document.querySelector("script[data-gpt]")) {
      const s = document.createElement("script");
      s.src = "https://securepubads.g.doubleclick.net/tag/js/gpt.js";
      s.async = true;
      s.setAttribute("data-gpt", "1");
      s.onerror = () => reject(new Error("gpt-blocked"));
      document.head.appendChild(s);
    }
    window.googletag.cmd.push(() => resolve(window.googletag!));
  });
}

/** True when a real ad source exists (native AdMob in the app, or a web unit). */
export function hasRealAds(): boolean {
  return !!nativeAdMob() || !!REWARDED_UNIT;
}

/** Resolves "granted" when the user earned the reward, "closed" if dismissed early, "unavailable" if no ad could show. */
export async function showRewardedAd(): Promise<"granted" | "closed" | "unavailable"> {
  if (nativeAdMob()) return nativeRewarded();
  if (!REWARDED_UNIT) return "unavailable";
  return showWebRewarded();
}

function showWebRewarded(): Promise<"granted" | "closed" | "unavailable"> {
  return loadGpt().then((g) => new Promise<"granted" | "closed" | "unavailable">((resolve) => {
    const slot = g.defineOutOfPageSlot(REWARDED_UNIT, g.enums.OutOfPageFormat.REWARDED);
    if (!slot) return resolve("unavailable");
    slot.addService(g.pubads());
    let granted = false;
    const timeout = setTimeout(() => { g.destroySlots([slot]); resolve("unavailable"); }, 8000);
    const pa = g.pubads();
    pa.addEventListener("rewardedSlotReady", (e: any) => { if (e.slot === slot) { clearTimeout(timeout); e.makeRewardedVisible(); } });
    pa.addEventListener("rewardedSlotGranted", (e: any) => { if (e.slot === slot) granted = true; });
    pa.addEventListener("rewardedSlotClosed", (e: any) => { if (e.slot === slot) { g.destroySlots([slot]); resolve(granted ? "granted" : "closed"); } });
    pa.addEventListener("slotRenderEnded", (e: any) => { if (e.slot === slot && e.isEmpty) { clearTimeout(timeout); g.destroySlots([slot]); resolve("unavailable"); } });
    g.enableServices();
    g.display(slot);
  })).catch(() => "unavailable" as const);
}
