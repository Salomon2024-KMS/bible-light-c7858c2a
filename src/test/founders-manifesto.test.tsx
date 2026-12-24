import { act, cleanup, fireEvent, render, screen } from "@testing-library/react";
import { afterEach, beforeEach, describe, expect, it, vi } from "vitest";
import { I18nProvider } from "@/i18n/I18nProvider";
import { FoundersManifesto, ManifestoGate } from "@/components/layout/FoundersManifesto";
import { MANIFESTO_KEY } from "@/lib/manifesto";

beforeEach(() => {
  localStorage.clear();
  localStorage.setItem("bible-light.locale", "fr");
  document.documentElement.removeAttribute("data-splash-seen");
  Object.defineProperty(Element.prototype, "scrollTo", { configurable: true, value: vi.fn() });
});
afterEach(() => { cleanup(); vi.restoreAllMocks(); });

describe("Seven-page inaugural reading", () => {
  it("waits until the opening is finished, and accepts only at the final page", async () => {
    render(<I18nProvider><ManifestoGate /></I18nProvider>);
    expect(screen.queryByTestId("manifesto")).not.toBeInTheDocument();
    await act(async () => { document.documentElement.setAttribute("data-splash-seen", "1"); });
    expect(screen.getByText("Étape 1 / 7")).toBeInTheDocument();
    expect(screen.getByRole("button", { name: "Précédent" })).toBeDisabled();
    fireEvent.click(screen.getByRole("button", { name: "Suivant" }));
    expect(screen.getByRole("heading", { name: "Dr Myles Munroe" })).toBeInTheDocument();
    fireEvent.click(screen.getByRole("button", { name: "Précédent" }));
    expect(screen.getByText("Étape 1 / 7")).toBeInTheDocument();
    for (let index = 0; index < 6; index++) {
      expect(screen.queryByRole("button", { name: "Franchir le seuil & Commencer l’expérience" })).not.toBeInTheDocument();
      fireEvent.click(screen.getByRole("button", { name: "Suivant" }));
      expect(localStorage.getItem(MANIFESTO_KEY)).toBeNull();
    }
    expect(screen.getByText("Étape 7 / 7")).toBeInTheDocument();
    fireEvent.click(screen.getByRole("button", { name: "Franchir le seuil & Commencer l’expérience" }));
    expect(localStorage.getItem(MANIFESTO_KEY)).toBe("1");
    expect(screen.queryByTestId("manifesto")).not.toBeInTheDocument();
  });

  it("never reopens automatically after acceptance, but permits deliberate review", () => {
    localStorage.setItem(MANIFESTO_KEY, "1");
    document.documentElement.setAttribute("data-splash-seen", "1");
    const entry = render(<I18nProvider><ManifestoGate /></I18nProvider>);
    expect(screen.queryByTestId("manifesto")).not.toBeInTheDocument();
    entry.unmount();
    const close = vi.fn();
    render(<I18nProvider><FoundersManifesto review onDone={close} /></I18nProvider>);
    expect(screen.getByText("Étape 1 / 7")).toBeInTheDocument();
    fireEvent.click(screen.getByRole("button", { name: "Fermer le Manifeste" }));
    expect(close).toHaveBeenCalledOnce();
    expect(localStorage.getItem(MANIFESTO_KEY)).toBe("1");
  });
});