import { readFileSync } from "node:fs";
import { describe, expect, it } from "vitest";

describe("Profile account actions", () => {
  it("keeps sign-out only in the avatar menu and removes Documents from Profile", () => {
    const profile = readFileSync("src/routes/profil.tsx", "utf8");
    const shell = readFileSync("src/components/layout/DashboardShell.tsx", "utf8");
    expect(profile).not.toContain("signOut");
    expect(profile).not.toContain('"/documents"');
    expect(shell.match(/onSelect=\{signOut\}/g)).toHaveLength(1);
  });
});
