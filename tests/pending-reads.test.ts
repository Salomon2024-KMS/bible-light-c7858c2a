import { describe, expect, it, mock } from "bun:test";
mock.module("@/integrations/supabase/client", () => ({ supabase: {} }));
import { mergePending } from "../src/lib/personal";

describe("lectures hors ligne", () => {
  it("additionne le temps d'un même chapitre le même jour", () => {
    const r = mergePending([{ day: "2026-10-25", book: 1, chapter: 1, seconds: 30 }], { day: "2026-10-25", book: 1, chapter: 1, seconds: 20 });
    expect(r).toEqual([{ day: "2026-10-25", book: 1, chapter: 1, seconds: 50 }]);
  });
  it("garde séparés deux chapitres différents", () => {
    expect(mergePending([{ day: "2026-10-25", book: 1, chapter: 1, seconds: 30 }], { day: "2026-10-25", book: 1, chapter: 2, seconds: 20 })).toHaveLength(2);
  });
});
