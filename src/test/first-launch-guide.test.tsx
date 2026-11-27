import { cleanup, fireEvent, render, screen } from "@testing-library/react";
import { afterEach, beforeEach, describe, expect, it, vi } from "vitest";

let mobileFlag = false;

vi.mock("@tanstack/react-router", () => ({
  useLocation: () => ({ pathname: "/" }),
}));

vi.mock("@/lib/mobile-app", () => ({
  get isMobileApp() {
    return mobileFlag;
  },
}));

import { I18nProvider } from "@/i18n/I18nProvider";
import { ConsentBanner } from "@/components/layout/ConsentBanner";
import { FirstLaunchGuide, ReplayGuideButton } from "@/components/layout/FirstLaunchGuide";

function renderEntry() {
  return render(
    <I18nProvider>
      <ConsentBanner />
      <FirstLaunchGuide />
      <ReplayGuideButton />
    </I18nProvider>,
  );
}

describe("FirstLaunchGuide Android vs Web", () => {
  beforeEach(() => {
    localStorage.clear();
    mobileFlag = false;
  });

  afterEach(() => {
    cleanup();
  });

  it("opens immediately once on Android without consent banner and never reopens on next launch", () => {
    mobileFlag = true;
    const first = renderEntry();

    expect(screen.getByRole("dialog")).toBeInTheDocument();
    expect(screen.queryByRole("button", { name: /J'accepte|I agree/i })).not.toBeInTheDocument();
    expect(localStorage.getItem("biblelight_guide_seen")).toBe("1");

    // Simulate closing the app without clicking Skip or Done, then reopening
    first.unmount();
    renderEntry();

    expect(screen.queryByRole("dialog")).not.toBeInTheDocument();
  });

  it("allows replaying the guide from Profile on Android", () => {
    mobileFlag = true;
    localStorage.setItem("biblelight_guide_seen", "1");
    renderEntry();

    expect(screen.queryByRole("dialog")).not.toBeInTheDocument();
    fireEvent.click(screen.getByRole("button", { name: /Revoir le guide|Replay/i }));
    expect(screen.getByRole("dialog")).toBeInTheDocument();
  });

  it("waits for consent acceptance on Web before opening the guide", () => {
    mobileFlag = false;
    renderEntry();

    expect(screen.queryByRole("dialog")).not.toBeInTheDocument();
    const accept = screen.getByRole("button", { name: /J'accepte|I agree/i });
    fireEvent.click(accept);

    expect(screen.getByRole("dialog")).toBeInTheDocument();
  });
});