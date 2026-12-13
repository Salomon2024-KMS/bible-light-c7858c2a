import { cleanup, render, screen } from "@testing-library/react";
import { afterEach, expect, it, vi } from "vitest";
import { LiveAudience } from "./LiveAudience";

vi.mock("@/i18n/I18nProvider", () => ({ useI18n: () => ({ t: (key: string) => key === "live.audienceOpen" ? "{n} connected" : key }) }));
afterEach(cleanup);
const members = [{ user_id: "one", display_name: "Fidèle", role: "viewer" }];
it("shows zero off-air even if an earlier audience response still contains people", () => {
  render(<LiveAudience members={members} onAir={false} hostName="Host" />);
  expect(screen.getByRole("button", { name: "0 connected" })).toBeDefined();
  expect(screen.queryByRole("button", { name: "1 connected" })).toBeNull();
});
it("counts the active audience when broadcasting without adding the host", () => {
  render(<LiveAudience members={members} onAir hostName="Host" />);
  expect(screen.getByRole("button", { name: "1 connected" })).toBeDefined();
  expect(screen.queryByRole("button", { name: "2 connected" })).toBeNull();
});