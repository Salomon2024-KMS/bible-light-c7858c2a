import { QueryClient } from "@tanstack/react-query";
import { createRouter, rootRouteId } from "@tanstack/react-router";
import { describe, expect, it } from "vitest";

import { routeTree } from "@/routeTree.gen";

// Match routes without running loaders or rendering: loaders may need a server or
// network the test run lacks, and jsdom never loads the stylesheets React waits on.
describe("App routing", () => {
  it.each(["study", "hymn", "song", "brochure"])("opens the %s Manual section independently of the hub", (category) => {
    const router = createRouter({ routeTree, context: { queryClient: new QueryClient() } });
    const matches = router.matchRoutes(`/manuel/section/${category}`);
    expect(matches.at(-1)?.routeId).toBe("/manuel_/section/$category");
    expect(matches.at(-1)?.params).toEqual({ category });
  });

  it("matches a brochure reader route by sermon code", () => {
    const router = createRouter({ routeTree, context: { queryClient: new QueryClient() } });
    const matches = router.matchRoutes("/manuel/brochure/63-0324E");
    expect(matches.at(-1)?.routeId).toBe("/manuel_/brochure/$code");
    expect(matches.at(-1)?.params).toEqual({ code: "63-0324E" });
  });

  it("matches a page for / instead of falling back to not found", () => {
    const router = createRouter({ routeTree, context: { queryClient: new QueryClient() } });

    const matches = router.matchRoutes("/");

    expect(matches.at(-1)?.routeId).not.toBe(rootRouteId);
  });

  it("matches /profil with overview and settings search tabs", () => {
    const router = createRouter({ routeTree, context: { queryClient: new QueryClient() } });
    const overview = router.matchRoutes("/profil", { tab: "overview" });
    const settings = router.matchRoutes("/profil", { tab: "settings" });
    expect(overview.at(-1)?.routeId).toBe("/profil");
    expect(overview.at(-1)?.search).toEqual({ tab: "overview" });
    expect(settings.at(-1)?.routeId).toBe("/profil");
    expect(settings.at(-1)?.search).toEqual({ tab: "settings" });
  });
});
