import { describe, expect, it } from "vitest";
import { hardenResponse } from "@/lib/security-headers";

describe("public site response security", () => {
  it("denies embedding the public site in another website", () => {
    const response = hardenResponse(new Response("ok"), "https://bible-light.lovable.app/profil");
    expect(response.headers.get("X-Frame-Options")).toBe("DENY");
    expect(response.headers.get("Content-Security-Policy")).toBe("frame-ancestors 'none'");
  });
  it("prevents browsers from guessing a response MIME type", () => {
    expect(hardenResponse(new Response(), "https://bible-light.lovable.app/").headers.get("X-Content-Type-Options")).toBe("nosniff");
  });
  it("does not expose paths in cross-origin referrers", () => {
    expect(hardenResponse(new Response(), "https://bible-light.lovable.app/").headers.get("Referrer-Policy")).toBe("strict-origin-when-cross-origin");
  });
  it("preserves editor framing on previews and localhost", () => {
    for (const host of ["id-preview--example.lovable.app", "id-preview-6--example.lovable.app", "localhost:8080"]) {
      const response = hardenResponse(new Response(), `http://${host}/`);
      expect(response.headers.has("X-Frame-Options")).toBe(false);
      expect(response.headers.has("Content-Security-Policy")).toBe(false);
    }
  });
  it("preserves auth failures, CORS, existing policies and response body", async () => {
    const response = hardenResponse(new Response("Unauthorized", { status: 401, headers: {
      "Access-Control-Allow-Origin": "*", "Content-Security-Policy": "object-src 'none'",
    } }), "https://bible-light.lovable.app/api/chat");
    expect(response.status).toBe(401);
    expect(response.headers.get("Access-Control-Allow-Origin")).toBe("*");
    expect(response.headers.get("Content-Security-Policy")).toBe("object-src 'none', frame-ancestors 'none'");
    expect(await response.text()).toBe("Unauthorized");
  });
});
describe("background pictures for the installed apps", () => {
  it("lets other origins draw public background pictures, and nothing else", () => {
    for (const path of ["/bg-online/on-001.webp", "/bg-bibleshow/bs-004.webp", "/bg-exclusive/light.jpg"]) {
      expect(hardenResponse(new Response(), `https://bible-light.lovable.app${path}`).headers.get("Access-Control-Allow-Origin")).toBe("*");
    }
    for (const path of ["/", "/profil", "/api/chat", "/data/bibles/bjc.json"]) {
      expect(hardenResponse(new Response(), `https://bible-light.lovable.app${path}`).headers.get("Access-Control-Allow-Origin")).toBeNull();
    }
  });
});
