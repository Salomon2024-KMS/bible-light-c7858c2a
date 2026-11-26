import { describe, expect, it } from "vitest";
import { ANDROID_OAUTH_REDIRECT, getGoogleRedirectTo, parseOAuthCallbackUrl } from "./google-auth";

describe("google-auth", () => {
  it("uses the Android deep link when running in the mobile app", () => {
    expect(getGoogleRedirectTo(true, "https://localhost")).toBe(ANDROID_OAUTH_REDIRECT);
    expect(getGoogleRedirectTo(true, "https://bible-light.lovable.app")).toBe("app.biblelight.app://auth");
  });

  it("uses the current web origin /auth when running on the web", () => {
    expect(getGoogleRedirectTo(false, "https://bible-light.lovable.app")).toBe("https://bible-light.lovable.app/auth");
    expect(getGoogleRedirectTo(false, "https://bible-light.lovable.app/")).toBe("https://bible-light.lovable.app/auth");
  });

  it("parses PKCE code from Android deep link callback", () => {
    expect(parseOAuthCallbackUrl("app.biblelight.app://auth?code=abc-123")).toEqual({
      kind: "code",
      code: "abc-123",
    });
  });

  it("parses implicit access and refresh tokens from URL hash", () => {
    expect(parseOAuthCallbackUrl("app.biblelight.app://auth#access_token=tok1&refresh_token=ref2&token_type=bearer")).toEqual({
      kind: "tokens",
      accessToken: "tok1",
      refreshToken: "ref2",
    });
  });

  it("parses OAuth error description from hash or query", () => {
    expect(parseOAuthCallbackUrl("https://bible-light.lovable.app/auth#error=access_denied&error_description=User+cancelled")).toEqual({
      kind: "error",
      message: "User cancelled",
    });
  });

  it("returns null for ordinary URLs without OAuth parameters", () => {
    expect(parseOAuthCallbackUrl("https://bible-light.lovable.app/auth")).toBeNull();
  });
});