import { useEffect, useRef, useState } from "react";
import { MessageCircle, Send, X } from "lucide-react";
import { toast } from "sonner";
import { Button } from "@/components/ui/button";
import { Input } from "@/components/ui/input";
import { useI18n } from "@/i18n/I18nProvider";
import { useLiveChat } from "@/lib/live-chat";
import { UserAvatar } from "@/components/profile/UserAvatar";

/** Floating live-chat bubble shared by the studio and the viewer page. */
export function LiveChat({ roomId, displayName, userId }: { roomId: string | null; displayName: string; userId?: string | undefined }) {
  const { t } = useI18n();
  const { messages, send, onAir } = useLiveChat(roomId);
  const [open, setOpen] = useState(false);
  const [text, setText] = useState("");
  const [seen, setSeen] = useState(0);
  const list = useRef<HTMLDivElement>(null);
  useEffect(() => { if (open) { setSeen(messages.length); list.current?.scrollTo({ top: list.current.scrollHeight }); } }, [open, messages.length]);
  useEffect(() => { setOpen(false); setText(""); setSeen(0); }, [roomId, onAir]);
  if (!roomId || !onAir) return null;
  const unread = Math.max(0, messages.length - seen);
  const submit = async (event: React.FormEvent) => {
    event.preventDefault();
    const body = text;
    setText("");
    try { await send(body, displayName); } catch { setText(body); toast.error(t("live.chatError")); }
  };
  return (
    <div className="fixed bottom-40 right-4 z-40 flex flex-col items-end gap-2">
      {open && (
        <section aria-label={t("live.chat")} className="flex h-96 w-[min(20rem,calc(100vw-2rem))] flex-col rounded-xl border border-border bg-card shadow-lg">
          <header className="flex items-center justify-between border-b border-border px-3 py-2">
            <h2 className="text-sm font-semibold">{t("live.chat")}</h2>
            <Button size="icon" variant="ghost" aria-label={t("live.chatClose")} onClick={() => setOpen(false)}><X /></Button>
          </header>
          <div ref={list} className="flex-1 space-y-3 overflow-y-auto px-3 py-2 text-sm">
            {messages.length === 0 && <p className="text-muted-foreground">{t("live.chatEmpty")}</p>}
            {messages.map((m) => (
              <article key={m.id} className="flex items-start gap-2.5">
                <UserAvatar src={m.avatar_url} name={m.display_name} size="sm" />
                <div className="min-w-0 flex-1 text-left">
                  <p className={`truncate text-xs font-bold ${m.user_id === userId ? "text-gold" : "text-foreground"}`}>{m.display_name}</p>
                  <p className="whitespace-pre-wrap break-words text-foreground/90">{m.body}</p>
                  <time dateTime={m.created_at} className="text-[11px] text-muted-foreground">{new Date(m.created_at).toLocaleTimeString([], { hour: "2-digit", minute: "2-digit" })}</time>
                </div>
              </article>
            ))}
          </div>
          <form onSubmit={submit} className="flex gap-2 border-t border-border p-2">
            <Input value={text} maxLength={500} onChange={(e) => setText(e.target.value)} placeholder={t("live.chatPlaceholder")} aria-label={t("live.chatPlaceholder")} />
            <Button type="submit" size="icon" disabled={!text.trim()} aria-label={t("live.chatSend")}><Send /></Button>
          </form>
        </section>
      )}
      <Button size="icon" className="relative size-12 rounded-full shadow-lg" aria-label={t("live.chat")} aria-expanded={open} onClick={() => setOpen((v) => !v)}>
        <MessageCircle />
        {!open && unread > 0 && <span className="absolute -right-1 -top-1 rounded-full bg-live px-1.5 text-[10px] font-bold text-live-foreground">{unread}</span>}
      </Button>
    </div>
  );
}
