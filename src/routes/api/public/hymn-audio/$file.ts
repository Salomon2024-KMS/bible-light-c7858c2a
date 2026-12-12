import { createFileRoute } from "@tanstack/react-router";
import { deliverHymnAudio } from "@/lib/hymn-audio-delivery";

export const Route = createFileRoute("/api/public/hymn-audio/$file")({
  staticData: { sitemap: false },
  server: {
    handlers: {
      GET: async ({ params }) => {
        const { supabaseAdmin } = await import("@/integrations/supabase/client.server");
        return deliverHymnAudio(params.file, {
          isPublished: async (url) => {
            const { data, error } = await supabaseAdmin
              .from("manual_chapters")
              .select("id,manual_books!inner(published)")
              .eq("audio_url", url)
              .eq("manual_books.published", true)
              .limit(1)
              .maybeSingle();
            if (error) throw new Error("Unable to verify published hymn");
            return data !== null;
          },
          sign: async (path, seconds) => {
            const { data, error } = await supabaseAdmin.storage
              .from("hymn-audio")
              .createSignedUrl(path, seconds);
            return error ? null : data.signedUrl;
          },
        });
      },
      OPTIONS: () => new Response(null, {
        status: 204,
        headers: {
          "Access-Control-Allow-Origin": "*",
          "Access-Control-Allow-Methods": "GET, OPTIONS",
        },
      }),
    },
  },
});