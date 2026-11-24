import { SavePlanButton } from "@/components/plan/SavePlanButton";
import { createFileRoute, Link } from "@tanstack/react-router";
import { useQuery } from "@tanstack/react-query";
import { useChat } from "@ai-sdk/react";
import { DefaultChatTransport, isToolUIPart, getToolName, type UIMessage } from "ai";
import { useEffect, useMemo, useRef, useState } from "react";
import { ChevronLeft, BookOpenText } from "lucide-react";
import { toast } from "sonner";
import { z } from "zod";
import { supabase } from "@/integrations/supabase/client";
import { useI18n } from "@/i18n/I18nProvider";
import type { TranslationKey } from "@/i18n/locales";
import { SUGGESTIONS } from "@/lib/ai-threads";
import { Conversation, ConversationContent, ConversationEmptyState, ConversationScrollButton } from "@/components/ai-elements/conversation";
import { Message, MessageContent, MessageResponse } from "@/components/ai-elements/message";
import { Reasoning, ReasoningContent, ReasoningTrigger } from "@/components/ai-elements/reasoning";
import { Tool, ToolContent, ToolHeader, ToolInput, ToolOutput } from "@/components/ai-elements/tool";
import { PromptInput, PromptInputFooter, PromptInputSubmit, PromptInputTextarea } from "@/components/ai-elements/prompt-input";
import { Shimmer } from "@/components/ai-elements/shimmer";
import { SourcesPicker } from "@/components/ai/SourcesPicker";
import { MessageSources } from "@/components/ai/MessageSources";
import { useAiSources } from "@/lib/ai-sources";

export const Route = createFileRoute("/ia_/$threadId")({
  staticData: { sitemap: false },
  ssr: false,
  validateSearch: z.object({ q: z.string().optional() }),
  head: () => ({
    meta: [
      { title: "Conversation — Assistant IA Bible Light" },
      { name: "description", content: "Conversation d'étude biblique avec réponses sourcées." },
      { property: "og:title", content: "Conversation — Assistant IA Bible Light" },
      { property: "og:description", content: "Réponses qui distinguent texte biblique, données linguistiques, sources et interprétation." },
      { name: "robots", content: "noindex" },
      { property: "og:type", content: "website" },
      { name: "twitter:card", content: "summary" },
    ],
  }),
  component: ThreadPage,
});

function ThreadPage() {
  const { threadId } = Route.useParams();
  const { t } = useI18n();
  const history = useQuery({
    queryKey: ["ai-messages", threadId],
    staleTime: Infinity,
    queryFn: async () => {
      const [{ data: th }, { data, error }] = await Promise.all([
        supabase.from("ai_threads").select("title").eq("id", threadId).maybeSingle(),
        supabase.from("ai_messages").select("msg_id,role,parts").eq("thread_id", threadId).order("created_at"),
      ]);
      if (error) throw error;
      return {
        title: th?.title ?? "",
        found: !!th,
        messages: (data ?? []).map((m) => ({ id: m.msg_id, role: m.role, parts: m.parts }) as UIMessage),
      };
    },
  });

  return (
    <div className="mx-auto flex h-[calc(100dvh-5rem)] w-full max-w-2xl flex-col px-3 pt-4">
      <header className="flex items-center gap-2 px-2 pb-2">
        <Link to="/ia" aria-label={t("common.back")} className="rounded-full p-2 hover:bg-accent">
          <ChevronLeft className="h-5 w-5" />
        </Link>
        <span className="grid h-8 w-8 place-items-center rounded-full bg-primary text-primary-foreground">
          <BookOpenText className="h-4 w-4" />
        </span>
        <h1 className="truncate font-display text-xl font-semibold">{history.data?.title || t("ai.title")}</h1>
      </header>
      <div className="hairline-gold" />
      {history.data ? (
        history.data.found ? (
          <ChatWindow key={threadId} threadId={threadId} initial={history.data.messages} />
        ) : (
          <p className="p-6 text-muted-foreground">{t("ai.empty_threads")}</p>
        )
      ) : (
        <p className="p-6 text-muted-foreground">{t("common.loading")}</p>
      )}
    </div>
  );
}

function ChatWindow({ threadId, initial }: { threadId: string; initial: UIMessage[] }) {
  const { t, locale } = useI18n();
  const { q } = Route.useSearch();
  const navigate = Route.useNavigate();
  const sentQ = useRef(false);
  const { sources, setSources } = useAiSources();
  const sourcesRef = useRef(sources);
  sourcesRef.current = sources;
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
  const [online, setOnline] = useState(true);
  useEffect(() => {
    const update = () => setOnline(navigator.onLine);
    update();
    window.addEventListener("online", update);
    window.addEventListener("offline", update);
    return () => {
      window.removeEventListener("online", update);
      window.removeEventListener("offline", update);
    };
  }, []);
  const { messages, sendMessage: rawSend, status, stop } = useChat({
    id: threadId,
    messages: initial,
    transport,
    onError: (e) => toast.error(!navigator.onLine || /failed to fetch|network/i.test(e.message) ? t("ai.offline") : e.message || t("ai.error")),
  });
  const sendMessage = (m: { text: string }) => {
    if (!navigator.onLine) { toast.error(t("ai.offline")); return; }
    void rawSend(m);
  };
  const busy = status === "submitted" || status === "streaming";


  useEffect(() => {
    if (q && !sentQ.current && initial.length === 0) {
      sentQ.current = true;
      sendMessage({ text: q });
      navigate({ search: {}, replace: true });
    }
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [q, initial.length, navigate]);

  return (
    <>
      <Conversation className="flex-1">
        <ConversationContent>
          {messages.length === 0 ? (
            <ConversationEmptyState title={t("ai.title")} description={t("ai.disclaimer")}>
              <div className="mt-4 flex flex-wrap justify-center gap-2">
                {SUGGESTIONS.slice(0, 5).map((k: TranslationKey) => (
                  <button key={k} onClick={() => sendMessage({ text: t(k) })} className="rounded-full border border-border bg-card px-3 py-1.5 text-sm hover:border-gold">
                    {t(k)}
                  </button>
                ))}
              </div>
            </ConversationEmptyState>
          ) : (
            messages.map((m, mi) => (
              <Message key={m.id} from={m.role}>
                <MessageContent className={m.role === "user" ? "bg-primary text-primary-foreground" : "bg-transparent"}>
                  {m.parts.map((p, i) => {
                    if (p.type === "text")
                      return m.role === "user" ? <p key={i}>{p.text}</p> : <MessageResponse key={i} className="scripture-answer">{p.text}</MessageResponse>;
                    if (p.type === "reasoning")
                      return (
                        <Reasoning key={i} isStreaming={busy && mi === messages.length - 1 && i === m.parts.length - 1}>
                          <ReasoningTrigger />
                          <ReasoningContent>{p.text}</ReasoningContent>
                        </Reasoning>
                      );
                    if (isToolUIPart(p)) {
                      const name = getToolName(p);
                      return (
                        <Tool key={i} defaultOpen={false}>
                          <ToolHeader type={p.type as never} state={p.state} title={t(`ai.tool.${name}` as TranslationKey)} />
                          <ToolContent>
                            <ToolInput input={p.input} />
                            <ToolOutput output={p.state === "output-available" ? p.output : undefined} errorText={p.state === "output-error" ? p.errorText : undefined} />
                          </ToolContent>
                        </Tool>
                      );
                    }
                    return null;
                  })}
                  {m.role === "assistant" && !(busy && mi === messages.length - 1) ? <MessageSources message={m} /> : null}
                  {m.role === "assistant" && !(busy && mi === messages.length - 1) ? (
                    <SavePlanButton
                      threadId={threadId}
                      title={`${t("plan.title")} — ${new Date().toLocaleDateString(locale)}`}
                      text={m.parts.map((p) => (p.type === "text" ? p.text : "")).join("\n")}
                    />
                  ) : null}
                </MessageContent>
              </Message>
            ))
          )}
          {status === "submitted" ? <Shimmer className="px-2 text-sm">{t("ai.thinking")}</Shimmer> : null}
        </ConversationContent>
        <ConversationScrollButton />
      </Conversation>
      <div className="pb-3 pt-2">
        {!online ? <p role="status" className="mb-2 rounded-xl border border-border bg-card px-3 py-2 text-center text-sm text-muted-foreground">{t("ai.offline")}</p> : null}
        <PromptInput
          onSubmit={(msg) => {
            if (!msg.text?.trim() || busy) return;
            sendMessage({ text: msg.text });
          }}
        >
          <PromptInputTextarea autoFocus placeholder={t("ai.placeholder")} />
          <PromptInputFooter className="justify-between">
            <SourcesPicker sources={sources} onChange={setSources} />
            <PromptInputSubmit status={status} onStop={stop} />
          </PromptInputFooter>
        </PromptInput>
        <p className="mt-1.5 px-2 text-center text-[11px] text-muted-foreground">{t("ai.disclaimer")}</p>
      </div>
    </>
  );
}
