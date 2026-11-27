import { z } from "zod";
import type { UIMessage } from "ai";

const userTurn = z.object({
  id: z.string().min(1).max(128),
  role: z.literal("user"),
  parts: z.array(z.object({ type: z.literal("text"), text: z.string().max(32000) }).strict()).min(1).max(32),
}).strict();

/** Client history is display-only. Only the final user text is accepted. */
export function parseChatSubmission(input: unknown) {
  const body = z.object({
    threadId: z.string().uuid(),
    messages: z.array(z.unknown()).min(1).max(200),
    locale: z.string().optional(),
    sources: z.unknown().optional(),
  }).parse(input);
  const last = userTurn.parse(body.messages.at(-1));
  if (!last.parts.some((part) => part.text.trim())) throw new Error("Bad request");
  return { ...body, last };
}

/** A retry can reuse only the identical, last persisted user turn. */
export function assembleChatHistory(history: UIMessage[], last: UIMessage): UIMessage[] {
  const existing = history.find((message) => message.id === last.id);
  if (existing) {
    if (existing.role !== "user" || history.at(-1)?.id !== last.id ||
        JSON.stringify(existing.parts) !== JSON.stringify(last.parts)) {
      throw new Error("Message conflict");
    }
    return history;
  }
  return [...history, last];
}