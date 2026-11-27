import { readFileSync } from "node:fs";
import { resolve } from "node:path";
import { describe, expect, it } from "vitest";

describe("Light AI chat Gemini configuration", () => {
  it("uses google/gemini-3.8-flash on chat-completions via Lovable AI Gateway", () => {
    const source = readFileSync(resolve(process.cwd(), "src/routes/api/chat.ts"), "utf8");
    expect(source).toContain('const MODEL = "google/gemini-3.8-flash";');
    expect(source).toContain("model: provider.chat(MODEL)");
    expect(source).not.toContain("provider.responses(MODEL)");
    expect(source).not.toContain("forceReasoning");
  });
});