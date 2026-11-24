import type { TranslationKey } from "@/i18n/locales";
import { supabase } from "@/integrations/supabase/client";

export const SUGGESTIONS: TranslationKey[] = ["ai.s1", "ai.s2", "ai.s3", "ai.s4", "ai.s5", "ai.s6", "ai.s7", "ai.s8", "ai.s9"];

export async function createThread() {
  const { data, error } = await supabase.from("ai_threads").insert({}).select("id").single();
  if (error) throw error;
  return data.id as string;
}
