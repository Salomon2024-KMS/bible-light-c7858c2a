/** Response hardening without restricting scripts, streaming, or native OAuth. */
export function hardenResponse(response: Response, requestUrl: string): Response {
  const headers = new Headers(response.headers);
  headers.set("X-Content-Type-Options", "nosniff");
  headers.set("Referrer-Policy", "strict-origin-when-cross-origin");
  // Public background pictures are drawn on canvases by the installed apps (another origin).
  if (/^\/bg-(?:online|bibleshow|exclusive)\//.test(new URL(requestUrl).pathname)) {
    headers.set("Access-Control-Allow-Origin", "*");
  }
  // Only the public site is denied framing: the editor needs its preview iframe.
  if (new URL(requestUrl).hostname === "bible-light.lovable.app") {
    headers.set("X-Frame-Options", "DENY");
    const existing = headers.get("Content-Security-Policy");
    const framePolicy = "frame-ancestors 'none'";
    headers.set("Content-Security-Policy", existing ? `${existing}, ${framePolicy}` : framePolicy);
  }
  return new Response(response.body, {
    status: response.status,
    statusText: response.statusText,
    headers,
  });
}