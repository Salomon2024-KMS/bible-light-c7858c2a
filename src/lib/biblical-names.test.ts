import { describe, expect, it } from "vitest";
import { biblicalName, matchesBiblicalName } from "./biblical-names";

describe("French biblical names", () => {
  it("uses French names without altering English mode or unknown proper names", () => {
    expect(["Egypt", "Moses", "Solomon", "Jerusalem", "Jesus"].map((name) => biblicalName(name))).toEqual(["Égypte", "Moïse", "Salomon", "Jérusalem", "Jésus"]);
    expect(biblicalName("Moses", "en")).toBe("Moses");
    expect(biblicalName("Unknown proper name")).toBe("Unknown proper name");
  });
  it("searches French and English forms with or without accents", () => {
    for (const query of ["Égypte", "egypte", "Egypt", "  EGYPTE  "]) expect(matchesBiblicalName("Egypt", query)).toBe(true);
    for (const query of ["Moïse", "moise", "Moses"]) expect(matchesBiblicalName("Moses", query)).toBe(true);
    expect(matchesBiblicalName("Moses", "Salomon")).toBe(false);
    expect(matchesBiblicalName("Moses", "")).toBe(true);
  });
  it("preserves qualifiers and never applies partial-name replacements", () => {
    expect(biblicalName("Bethel (of Palestine)")).toBe("Béthel (Palestine)");
    expect(biblicalName("Antioch (Syria)")).toBe("Antioche (Syrie)");
    expect(biblicalName("Mount Zion")).toBe("Mont Sion");
    expect(biblicalName("Zion")).toBe("Sion");
    expect(biblicalName("Mount Zion unknown")).toBe("Mount Zion unknown");
  });
});