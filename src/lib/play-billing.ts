/** Client side Google Play Billing (cordova-plugin-purchase inside the Capacitor Android shell). */
import { adPlatform } from "./platform";

export const PLAY_PRODUCT_ID = "premium_monthly";
export const PLAY_STORE_URL = "https://play.google.com/store/apps/details?id=com.biblelight.app";
export const PLAY_MANAGE_URL = `https://play.google.com/store/account/subscriptions?sku=${PLAY_PRODUCT_ID}&package=com.biblelight.app`;

// eslint-disable-next-line @typescript-eslint/no-explicit-any
type Any = any;
declare global { interface Window { CdvPurchase?: Any } }

export const playBillingAvailable = () => adPlatform() === "android" && typeof window !== "undefined" && !!window.CdvPurchase;

let ready: Promise<Any> | null = null;
/** Registers the product once; onToken receives each approved purchase token for server verification. */
export function initPlay(onToken: (token: string) => Promise<void>) {
  if (ready) return ready;
  ready = (async () => {
    const C = window.CdvPurchase;
    const store = C.store;
    store.register([{ id: PLAY_PRODUCT_ID, type: C.ProductType.PAID_SUBSCRIPTION, platform: C.Platform.GOOGLE_PLAY }]);
    store.when().approved(async (tx: Any) => {
      const token = tx.purchaseId ?? tx.nativePurchase?.purchaseToken;
      if (token) { await onToken(token); tx.finish(); }
    });
    await store.initialize([C.Platform.GOOGLE_PLAY]);
    return store;
  })();
  return ready;
}

/** accountId ties the purchase to the signed-in account (Play obfuscatedAccountId), checked server-side. */
export async function buyPremium(onToken: (token: string) => Promise<void>, accountId?: string) {
  const store = await initPlay(onToken);
  if (accountId) store.applicationUsername = accountId;
  const offer = store.get(PLAY_PRODUCT_ID)?.getOffer();
  if (!offer) throw new Error("Abonnement introuvable sur Google Play.");
  const err = await offer.order();
  if (err && err.code !== window.CdvPurchase.ErrorCode.PAYMENT_CANCELLED) throw new Error(err.message);
}

export async function restorePremium(onToken: (token: string) => Promise<void>, accountId?: string) {
  const store = await initPlay(onToken);
  if (accountId) store.applicationUsername = accountId;
  await store.restorePurchases();
}
