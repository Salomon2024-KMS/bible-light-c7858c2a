import { useEffect, useMemo, useRef, useState } from "react";
import { Link, useNavigate } from "@tanstack/react-router";
import { useChat } from "@ai-sdk/react";
import { DefaultChatTransport } from "ai";
import { Sparkles, Send, Square } from "lucide-react";
import { toast } from "sonner";
import { supabase } from "@/integrations/supabase/client";
import { useAuth } from "@/hooks/useAuth";
import { useI18n } from "@/i18n/I18nProvider";
import { createThread } from "@/lib/ai-threads";
import { useAiSources } from "@/lib/ai-sources";
import { MessageResponse } from "@/components/ai-elements/message";
import { MessageSources } from "@/components/ai/MessageSources";
import { Shimmer } from "@/components/ai-elements/shimmer";

/** Inline "ask about this passage" box for the Bible reader, grounded by the RAG chat endpoint. */
export function AskPassage({ reference, translation }: { reference: string; translation: string }) {
  const { t } = useI18n();
  const { user } = useAuth();
  const navigate = useNavigate();
  const [text, setText] = useState("");
  const [ask, setAsk] = useState<{ threadId: string; q: string; key: number } | null>(null);
  const [creating, setCreating] = useState(false);

  // Reset when the passage changes.
  useEffect(() => setAsk(null), [reference]);

  const submit = async () => {
    const q = text.trim();
    if (!q) return;
    if (!user) return navigate({ to: "/auth" });
    setCreating(true);
    try {
      const threadId = await createThread();
      const full = `${t("askp.context")} ${reference} (${translation}). ${t("askp.instruction")}\n\n${q}`;
      setAsk({ threadId, q: full, key: Date.now() });
      setText("");
    } catch (e) {
      toast.error((e as Error).message);
    } finally {
      setCreating(false);
    }
  };

  return (
    <section className="card-premium mt-8 space-y-3 p-4">
      <h2 className="flex items-center gap-2 font-display text-lg">
        <Sparkles className="h-4 w-4 text-gold" /> {t("askp.title")} — {reference}
      </h2>
      <form
        onSubmit={(e) => {
          e.preventDefault();
          void submit();
        }}
        className="flex items-end gap-2"
      >
        <textarea
          value={text}
          onChange={(e) => setText(e.target.value)}
          rows={2}
          placeholder={t("askp.placeholder")}
          className="min-w-0 flex-1 resize-none rounded-xl border border-border bg-background px-3 py-2 text-sm outline-none focus:border-gold"
        />
        <button
          type="submit"
          disabled={creating || !text.trim()}
          aria-label={t("askp.send")}
          className="rounded-full bg-primary p-2.5 text-primary-foreground disabled:opacity-40"
        >
          <Send className="h-4 w-4" />
        </button>
      </form>
      {ask ? <Answer key={ask.key} threadId={ask.threadId} q={ask.q} /> : null}
      <p className="text-[11px] text-muted-foreground">{t("ai.disclaimer")}</p>
    </section>
  );
}

function Answer({ threadId, q }: { threadId: string; q: string }) {
  const { t, locale } = useI18n();
  const { sources } = useAiSources();
  const sourcesRef = useRef(sources);
  sourcesRef.current = sources;
  const sent = useRef(false);
  const transport = useMemo(
    () =>
      new DefaultChatTransport({
        api: "/api/chat",
        headers: async (): Promise<Record<string, string>> => {
          const { data } = await supabase.auth.getSession();
          const token = data.session?.access_token;
          return token ? { Authorization: `Bearer ${token}` } : {};
        },
        body: () => ({ threadId, locale, sources: sourcesRef.current }),
      }),
    [threadId, locale],
  );
  const { messages, sendMessage, status, stop } = useChat({
    id: threadId,
    transport,
    onError: (e) => toast.error(e.message || t("ai.error")),
  });
  useEffect(() => {
    if (sent.current) return;
    sent.current = true;
    sendMessage({ text: q });
  }, [q, sendMessage]);
  const busy = status === "submitted" || status === "streaming";
  const answer = messages.filter((m) => m.role === "assistant").at(-1);
  const body = answer?.parts.map((p) => (p.type === "text" ? p.text : "")).join("") ?? "";

  return (
    <div className="space-y-2 border-t border-border pt-3">
      {body ? <MessageResponse className="scripture-answer">{body}</MessageResponse> : busy ? <Shimmer className="text-sm">{t("ai.thinking")}</Shimmer> : null}
      {answer && !busy ? <MessageSources message={answer} /> : null}
      <div className="flex items-center gap-3 text-sm">
        {busy ? (
          <button type="button" onClick={stop} className="inline-flex items-center gap-1 text-muted-foreground">
            <Square className="h-3.5 w-3.5" /> {t("askp.stop")}
          </button>
        ) : null}
        <Link to="/ia/$threadId" params={{ threadId }} className="text-gold underline-offset-4 hover:underline">
          {t("askp.continue")}
        </Link>
      </div>
    </div>
  );
}
