import { beforeEach, describe, expect, it, vi } from "vitest";
import { clearAuthReturn, getAuthReturn, rememberAuthReturn, safeAuthReturn } from "./auth-return";

beforeEach(() => { sessionStorage.clear(); vi.restoreAllMocks(); });

describe("authentication return destination", () => {
  it("restores the projection passage instead of the previous Bible reading", () => {
    rememberAuthReturn("/projection?t=pvi&b=43&c=1&v=9&share=true");
    expect(getAuthReturn()).toBe("/projection?t=pvi&b=43&c=1&v=9&share=true");
  });
  it("preserves another originating page, query and anchor", () => {
    rememberAuthReturn("/passage?t=ls1910&b=43&c=3&v=16#notes");
    expect(getAuthReturn()).toBe("/passage?t=ls1910&b=43&c=3&v=16#notes");
  });
  it("gives the current explicit destination priority over an old origin", () => {
    rememberAuthReturn("/profil");
    expect(getAuthReturn("/projection?b=43&c=3&v=17")).toBe("/projection?b=43&c=3&v=17");
  });
  it("rejects external redirects, auth loops and API destinations", () => {
    for (const value of ["https://evil.example", "//evil.example", "/\\evil.example", "/auth", "/auth?redirect=/profil", "/api/private", "/\nevil.example"]) {
      expect(safeAuthReturn(value)).toBeNull();
    }
  });
  it("clears the temporary return once authentication is complete", () => {
    rememberAuthReturn("/projection");
    clearAuthReturn();
    expect(getAuthReturn()).toBe("/bible");
  });
  it("does not restore an expired or corrupt OAuth destination", () => {
    vi.spyOn(Date, "now").mockReturnValue(1000);
    rememberAuthReturn("/projection");
    vi.spyOn(Date, "now").mockReturnValue(3601000);
    expect(getAuthReturn()).toBe("/bible");
    sessionStorage.setItem("bible-light.auth-return", "broken json");
    expect(getAuthReturn()).toBe("/bible");
  });
});