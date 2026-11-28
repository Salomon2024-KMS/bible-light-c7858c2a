import { describe, expect, it, vi } from "vitest";
import { readFileSync } from "node:fs";
import { resolve } from "node:path";
import { COMMENTARY_TRANSLATION_MODEL, parseTranslatedChunk, splitLongText } from "@/lib/commentary.functions";
import {
  buildTranslationBatches,
  readCommentaryLangMode,
  reassembleTranslatedSegments,
  saveCommentaryLangMode,
} from "@/lib/online-commentaries";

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

  it("splits oversized commentary paragraphs into bounded chunks on sentence boundaries", () => {
    const sentence = "In the beginning was the Word, and the Word was with God. ";
    const longText = sentence.repeat(120);
    const parts = splitLongText(longText, 1000);
    expect(parts.length).toBeGreaterThan(5);
    for (const p of parts) {
      expect(p.length).toBeLessThanOrEqual(1000);
    }
    expect(parts.join(" ").replace(/\s+/g, " ").trim()).toBe(longText.replace(/\s+/g, " ").trim());
  });

  it("batches and reassembles progressive translation segments without losing order", () => {
    const items = [
      { verse: 0, text: "Introduction text. ".repeat(30) },
      { verse: 1, text: "First verse commentary. ".repeat(40) },
      { verse: 2, text: "Short verse." },
    ];
    const { segments, batches } = buildTranslationBatches(items, 500);
    expect(batches.length).toBeGreaterThan(2);
    const translatedSegments = segments.map((s) => `FR:${s.text}`);
    const reassembled = reassembleTranslatedSegments(items, segments, translatedSegments);
    expect(reassembled).toHaveLength(3);
    expect(reassembled[0]?.verse).toBe(0);
    expect(reassembled[1]?.verse).toBe(1);
    expect(reassembled[2]?.text).toBe("FR:Short verse.");
  });

  it("defaults commentary language to original and persists french selection", () => {
    const store = new Map<string, string>();
    const storage = {
      getItem: (k: string) => store.get(k) ?? null,
      setItem: (k: string, v: string) => { store.set(k, v); },
    };
    expect(readCommentaryLangMode(storage)).toBe("original");
    saveCommentaryLangMode("fr", storage);
    expect(readCommentaryLangMode(storage)).toBe("fr");
    saveCommentaryLangMode("original", storage);
    expect(readCommentaryLangMode(storage)).toBe("original");
  });
});