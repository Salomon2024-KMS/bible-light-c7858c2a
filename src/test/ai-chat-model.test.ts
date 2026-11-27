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

  it("keeps natural conversational instructions with strict anti-hallucination rules", () => {
    const source = readFileSync(resolve(process.cwd(), "src/routes/api/chat.ts"), "utf8");
    expect(source).toContain("Ne cite JAMAIS un verset de mémoire.");
    expect(source).not.toContain("### ✨ Réponse générée par IA");
    expect(source).toContain("Adapte ton ton et ta structure à la question");
  });

  it("protects commentary fetches and accepts omitted optional verse parameters", () => {
    const toolsSource = readFileSync(resolve(process.cwd(), "src/lib/ai/bible-tools.server.ts"), "utf8");
    expect(toolsSource).toContain("AbortSignal.timeout(8000)");
    expect(toolsSource).toContain("verse_start: z.number().nullable().optional()");
    expect(toolsSource).toContain("verse: z.number().nullable().optional()");
  });
});