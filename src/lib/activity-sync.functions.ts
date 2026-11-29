import { createServerFn } from "@tanstack/react-start";
import { requireSupabaseAuth } from "@/integrations/supabase/auth-middleware";
import { activityEventSchema } from "./activity-policy";

export const syncActivityEvent = createServerFn({ method: "POST" })
  .middleware([requireSupabaseAuth])
  .inputValidator((input: unknown) => activityEventSchema.parse(input))
  .handler(async ({ data, context }) => {
    const { data: accepted, error } = await context.supabase.rpc("sync_activity_event", { event: data });
    if (error || accepted !== true) throw new Error("Activity synchronization unavailable");
    return { ok: true };
  });