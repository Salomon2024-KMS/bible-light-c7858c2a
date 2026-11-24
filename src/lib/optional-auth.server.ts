import { getRequest } from "@tanstack/react-start/server";
import { createClient } from "@supabase/supabase-js";

/** Returns the signed-in user id from the request bearer token, or null when absent/invalid. */
export async function getOptionalUserId(): Promise<string | null> {
  const auth = getRequest()?.headers.get("authorization");
  const token = auth?.startsWith("Bearer ") ? auth.slice(7) : "";
  if (!token || token.split(".").length !== 3) return null;
  const url = process.env["SUPABASE_URL"];
  const key = process.env["SUPABASE_PUBLISHABLE_KEY"];
  if (!url || !key) return null;
  const sb = createClient(url, key, { auth: { storage: undefined, persistSession: false, autoRefreshToken: false } });
  const { data, error } = await sb.auth.getClaims(token);
  return error || !data?.claims?.sub ? null : data.claims.sub;
}
