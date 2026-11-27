import { describe, expect, it, vi } from "vitest";
import { readFileSync } from "node:fs";
import { resolve } from "node:path";
import { COMMENTARY_TRANSLATION_MODEL, parseTranslatedChunk } from "@/lib/commentary.functions";

describe("commentary fast loading & translation", () => {
  it("uses fast Gemini Flash via chat completions without slow reasoning", () => {
    expect(COMMENTARY_TRANSLATION_MODEL).toBe("google/gemini-3.8-flash");
    const src = readFileSync(resolve(process.cwd(), "src/lib/commentary.functions.ts"), "utf-8");
    expect(src).toContain("/v1/chat/completions");
    expect(src).not.toContain("openai/gpt-6-astra");
    expect(src).not.toContain("reasoning:");
  });

  it("safely parses valid JSON chunks and returns null on truncated JSON", () => {
    const ok = parseTranslatedChunk('[{"verse":1,"text":"Au commencement"}]', 1);
    expect(ok).toEqual([{ verse: 1, text: "Au commencement" }]);

    const truncated = parseTranslatedChunk('[{"verse":1,"text":"Au commen', 1);
    expect(truncated).toBeNull();

    const wrongLen = parseTranslatedChunk('[{"verse":1,"text":"A"}]', 2);
    expect(wrongLen).toBeNull();
  });

  it("loads bundled local commentary immediately without waiting on server", async () => {
    const { loadCommentary } = await import("@/lib/commentary-local");
    const payload = JSON.stringify({ "1": [[1, "In the beginning."]] });
    const fetchMock = vi.spyOn(globalThis, "fetch").mockResolvedValueOnce(
      new Response(payload, { status: 200, headers: { "Content-Type": "application/json" } }),
    );
    const serverMock = vi.fn().mockResolvedValue(null);

    const result = await loadCommentary(serverMock, {
      id: "matthew-henry",
      book: 43,
      chapter: 1,
      locale: "fr",
    });

    expect(result?.items).toEqual([{ verse: 1, text: "In the beginning." }]);
    expect(serverMock).not.toHaveBeenCalled();
    fetchMock.mockRestore();
  });
});