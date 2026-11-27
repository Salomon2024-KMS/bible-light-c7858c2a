import { describe, expect, it } from "vitest";
import { readFileSync } from "node:fs";
import { resolve } from "node:path";
import { decodeBrochureBytes, type BrochureParagraph } from "@/lib/brochures";

describe("Brochure offline gzip decoding", () => {
  it("decodes a bundled .json.gz brochure file without DecompressionStream", () => {
    const orig = (globalThis as { DecompressionStream?: unknown }).DecompressionStream;
    (globalThis as { DecompressionStream?: unknown }).DecompressionStream = undefined;
    try {
      const raw = readFileSync(resolve(process.cwd(), "public/brochures/1947.json.gz"));
      const parsed = decodeBrochureBytes<Record<string, BrochureParagraph[]>>(new Uint8Array(raw));
      expect(parsed["47-0412"]).toBeDefined();
      expect(parsed["47-0412"]!.length).toBeGreaterThan(50);
    } finally {
      (globalThis as { DecompressionStream?: unknown }).DecompressionStream = orig;
    }
  });

  it("decodes plain uncompressed JSON bytes", () => {
    const payload = new TextEncoder().encode(JSON.stringify({ "47-0412": [[1, "Bonjour"]] }));
    const parsed = decodeBrochureBytes<Record<string, BrochureParagraph[]>>(payload);
    expect(parsed["47-0412"]).toEqual([[1, "Bonjour"]]);
  });
});