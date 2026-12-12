/** Google Play Developer API (subscriptions v2) via a service account, WebCrypto only (workerd-safe). */
export const PLAY_PACKAGE = "com.biblelight.app";
export const PLAY_PRODUCT_ID = "premium_monthly";

const b64url = (buf: ArrayBuffer | Uint8Array | string) => {
  const bytes = typeof buf === "string" ? new TextEncoder().encode(buf) : new Uint8Array(buf as ArrayBuffer);
  let s = "";
  for (const b of bytes) s += String.fromCharCode(b);
  return btoa(s).replace(/\+/g, "-").replace(/\//g, "_").replace(/=+$/, "");
};

async function accessToken(): Promise<string> {
  const raw = process.env["GOOGLE_PLAY_SERVICE_ACCOUNT_JSON"];
  if (!raw) throw new Error("Google Play n'est pas encore relié (compte de service manquant).");
  const sa = JSON.parse(raw) as { client_email: string; private_key: string };
  const now = Math.floor(Date.now() / 1000);
  const head = b64url(JSON.stringify({ alg: "RS256", typ: "JWT" }));
  const claim = b64url(JSON.stringify({ iss: sa.client_email, scope: "https://www.googleapis.com/auth/androidpublisher", aud: "https://oauth2.googleapis.com/token", iat: now, exp: now + 3600 }));
  const pem = sa.private_key.replace(/-----[^-]+-----/g, "").replace(/\s+/g, "");
  const der = Uint8Array.from(atob(pem), (c) => c.charCodeAt(0));
  const key = await crypto.subtle.importKey("pkcs8", der, { name: "RSASSA-PKCS1-v1_5", hash: "SHA-256" }, false, ["sign"]);
  const sig = await crypto.subtle.sign("RSASSA-PKCS1-v1_5", key, new TextEncoder().encode(`${head}.${claim}`));
  const res = await fetch("https://oauth2.googleapis.com/token", {
    method: "POST",
    headers: { "content-type": "application/x-www-form-urlencoded" },
    body: new URLSearchParams({ grant_type: "urn:ietf:params:oauth:grant-type:jwt-bearer", assertion: `${head}.${claim}.${b64url(sig)}` }),
  });
  if (!res.ok) throw new Error(`Google OAuth ${res.status}`);
  return ((await res.json()) as { access_token: string }).access_token;
}

const base = `https://androidpublisher.googleapis.com/androidpublisher/v3/applications/${PLAY_PACKAGE}/purchases`;

export type PlayState = { status: "active" | "canceled" | "expired" | "pending" | "on_hold"; expiry: string | null; autoRenewing: boolean; productId: string | null; acknowledged: boolean; accountId: string | null };

export async function getPlaySubscription(token: string): Promise<PlayState> {
  const res = await fetch(`${base}/subscriptionsv2/tokens/${encodeURIComponent(token)}`, { headers: { authorization: `Bearer ${await accessToken()}` } });
  if (!res.ok) throw new Error(`Google Play ${res.status}`);
  const j = (await res.json()) as { externalAccountIdentifiers?: { obfuscatedExternalAccountId?: string }; subscriptionState?: string; acknowledgementState?: string; lineItems?: { productId?: string; expiryTime?: string; autoRenewingPlan?: { autoRenewEnabled?: boolean } }[] };
  const li = j.lineItems?.[0];
  const expiry = li?.expiryTime ?? null;
  const st = j.subscriptionState ?? "";
  const live = expiry ? new Date(expiry) > new Date() : false;
  const status: PlayState["status"] =
    st === "SUBSCRIPTION_STATE_ACTIVE" || st === "SUBSCRIPTION_STATE_IN_GRACE_PERIOD" ? "active"
    : st === "SUBSCRIPTION_STATE_CANCELED" ? (live ? "active" : "canceled")
    : st === "SUBSCRIPTION_STATE_PENDING" ? "pending"
    : st === "SUBSCRIPTION_STATE_ON_HOLD" || st === "SUBSCRIPTION_STATE_PAUSED" ? "on_hold"
    : "expired";
  return { status, expiry, autoRenewing: !!li?.autoRenewingPlan?.autoRenewEnabled, productId: li?.productId ?? null, acknowledged: j.acknowledgementState === "ACKNOWLEDGEMENT_STATE_ACKNOWLEDGED", accountId: j.externalAccountIdentifiers?.obfuscatedExternalAccountId ?? null };
}

async function call(path: string) {
  const res = await fetch(`${base}/subscriptions/${PLAY_PRODUCT_ID}/tokens/${path}`, { method: "POST", headers: { authorization: `Bearer ${await accessToken()}`, "content-type": "application/json" }, body: "{}" });
  if (!res.ok) throw new Error(`Google Play ${res.status}`);
}
export const acknowledgePlay = (token: string) => call(`${encodeURIComponent(token)}:acknowledge`);
/** Stops future renewals; access remains until the paid period ends. */
export const cancelPlay = (token: string) => call(`${encodeURIComponent(token)}:cancel`);
/** Ends access immediately (refund handled in Play Console). */
export const revokePlay = (token: string) => call(`${encodeURIComponent(token)}:revoke`);
