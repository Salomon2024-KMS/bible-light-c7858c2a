import { z } from "zod";
import { PROJECTION_FONTS } from "./projection-fonts";

export const projectionFrameSchema = z.object({
  text: z.string(),
  secondText: z.string(),
  reference: z.string(),
  translation: z.string(),
  secondTranslation: z.string(),
  blackout: z.boolean(),
  clearText: z.boolean(),
  settings: z.object({
    bgId: z.string(),
    bgUrl: z.string(),
    overlay: z.number().min(0).max(0.9),
    blur: z.number().min(0).max(16),
    fontSize: z.number().min(22).max(96),
    textColor: z
      .string()
      .regex(/^#[0-9a-f]{6}$/i)
      .optional(),
    font: z.enum(PROJECTION_FONTS),
    align: z.enum(["center", "left"]),
    showRef: z.boolean(),
    secondTr: z.string(),
    layout: z.enum(["full", "lower-third"]).default("full"),
  }),
});
export type ProjectionFrame = z.infer<typeof projectionFrameSchema>;
const messageSchema = z.discriminatedUnion("type", [
  z.object({ type: z.literal("frame"), frame: projectionFrameSchema }),
  z.object({ type: z.literal("ready") }),
  z.object({ type: z.literal("ping") }),
]);
type Message = z.infer<typeof messageSchema>;

/** One same-origin channel per operator window; no server or account is needed. */
export function openProjectionChannel(session: string, receive: (message: Message) => void) {
  const key = `bible-light.projection.live.${session}`;
  const channel = typeof BroadcastChannel === "undefined" ? null : new BroadcastChannel(key);
  const accept = (data: unknown) => {
    const result = messageSchema.safeParse(data);
    if (result.success) receive(result.data);
  };
  if (channel) channel.onmessage = (event) => accept(event.data);
  const onStorage = (event: StorageEvent) => {
    if (!channel && event.key === key && event.newValue) {
      try {
        accept(JSON.parse(event.newValue).message);
      } catch {
        /* Invalid local data is ignored. */
      }
    }
  };
  window.addEventListener("storage", onStorage);
  return {
    send(message: Message) {
      if (channel) channel.postMessage(message);
      else {
        try {
          localStorage.setItem(key, JSON.stringify({ message, nonce: crypto.randomUUID() }));
        } catch {
          /* Storage can be unavailable in private browsing. */
        }
      }
    },
    close() {
      channel?.close();
      window.removeEventListener("storage", onStorage);
    },
  };
}
