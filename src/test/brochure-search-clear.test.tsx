import { fireEvent, render, screen, waitFor } from "@testing-library/react";
import userEvent from "@testing-library/user-event";
import { QueryClient, QueryClientProvider } from "@tanstack/react-query";
import { readFileSync } from "node:fs";
import { resolve } from "node:path";
import { beforeEach, describe, expect, it, vi } from "vitest";

vi.mock("@tanstack/react-router", () => ({
  Link: ({ children }: { children?: React.ReactNode }) => <a href="#">{children}</a>,
}));

vi.mock("@/lib/brochures", () => {
  const index = [
    { c: "63-0324E", y: 1963, t: "The seventh seal", e: "The seventh seal", d: "1963-03-24", l: "Jeffersonville", p: 40, s: "SHP" },
    { c: "64-0101E", y: 1964, t: "A royal message", e: "A royal message", d: "1964-01-01", l: "Jeffersonville", p: 30, s: "SHP" },
  ];
  return {
    brochureIndexQuery: () => ({ queryKey: ["brochures-index"], queryFn: () => index }),
    brochureYears: (list: { y: number }[]) => Array.from(new Set(list.map((b) => b.y))).sort((a, b) => a - b),
    filterBrochures: (
      list: { t: string }[],
      opts: { query?: string } = {},
    ) => {
      const q = (opts.query ?? "").toLowerCase().trim();
      return q ? list.filter((b) => b.t.toLowerCase().includes(q)) : list;
    },
  };
});

import { I18nProvider } from "@/i18n/I18nProvider";
import { BrochureCatalog } from "@/components/manual/BrochureCatalog";

function renderCatalog() {
  const queryClient = new QueryClient();
  return render(
    <I18nProvider>
      <QueryClientProvider client={queryClient}>
        <BrochureCatalog />
      </QueryClientProvider>
    </I18nProvider>,
  );
}

async function openSearch(user: ReturnType<typeof userEvent.setup>) {
  const input = await screen.findByLabelText("Rechercher par titre, code (ex. 63-0324) ou ville…");
  await user.type(input, "seal");
  return input;
}

describe("Brochure search bar", () => {
  beforeEach(() => {
    localStorage.clear();
    // The jsdom browser language is English: pin the app language so labels
    // below can be asserted verbatim.
    localStorage.setItem("bible-light.locale", "fr");
  });

  it("uses a plain field so the browser adds no second clear button", async () => {
    renderCatalog();
    const input = await screen.findByLabelText("Rechercher par titre, code (ex. 63-0324) ou ville…");
    expect(input).toHaveAttribute("type", "text");
    expect(input).toHaveAttribute("inputmode", "search");
  });

  it("shows exactly one clear button while searching", async () => {
    const user = userEvent.setup();
    renderCatalog();
    await openSearch(user);
    await waitFor(() => expect(screen.getByText("63-0324E")).toBeInTheDocument());
    expect(screen.getAllByRole("button", { name: "Effacer la recherche" })).toHaveLength(1);
  });

  it("clears the typed text and keeps the field open and focused", async () => {
    const user = userEvent.setup();
    renderCatalog();
    const input = await openSearch(user);
    await waitFor(() => expect(screen.getByText("63-0324E")).toBeInTheDocument());

    const clear = screen.getByRole("button", { name: "Effacer la recherche" });
    await user.click(clear);

    expect(input).toHaveValue("");
    expect(input).toHaveFocus();
    expect(screen.getByText("63-0324E")).toBeInTheDocument();
    expect(screen.getByText("64-0101E")).toBeInTheDocument();
  });

  it("does not move focus out of the field even when the press itself is intercepted", async () => {
    renderCatalog();
    const input = await screen.findByLabelText("Rechercher par titre, code (ex. 63-0324) ou ville…");
    fireEvent.change(input, { target: { value: "seal" } });
    input.focus();

    const clear = await screen.findByRole("button", { name: "Effacer la recherche" });
    fireEvent.mouseDown(clear);
    fireEvent.click(clear);

    expect(input).toHaveValue("");
    expect(input).toHaveFocus();
  });

  it("keeps the global rule that hides the native browser cross", () => {
    const css = readFileSync(resolve(process.cwd(), "src/styles.css"), "utf8");
    expect(css).toMatch(/::-webkit-search-cancel-button\s*,/);
    expect(css).toMatch(/appearance:\s*none/);
  });
});
