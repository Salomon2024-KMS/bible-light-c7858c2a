import { useEffect, useRef, useState } from "react";
import { MessageCircle, Mic, MoreVertical, Pencil, Radio, Send, X } from "lucide-react";
import { toast } from "sonner";
import { Button } from "@/components/ui/button";
import { DropdownMenu, DropdownMenuContent, DropdownMenuItem, DropdownMenuTrigger } from "@/components/ui/dropdown-menu";
import { Input } from "@/components/ui/input";
import { useI18n } from "@/i18n/I18nProvider";
import { canAirLiveVoice, canEditLiveMessage, isLiveVoice, LIVE_VOICE_BUCKET, LIVE_VOICE_MAX_SECONDS, useLiveChat, type LiveMessage } from "@/lib/live-chat";
import { UserAvatar } from "@/components/profile/UserAvatar";
import { VoiceMessage } from "@/components/community/VoiceMessage";
import { VoiceRecorder } from "@/components/community/VoiceRecorder";

/** Floating live-chat bubble shared by the studio and the viewer page. `onAirVoice` is given to the preacher only. */
export function LiveChat({ roomId, displayName, userId, onAirVoice }: {
  roomId: string | null; displayName: string; userId?: string | undefined;
  onAirVoice?: ((message: LiveMessage) => Promise<void>) | undefined;
}) {
  const { t } = useI18n();
  const { messages, send, edit, sendVoice, onAir } = useLiveChat(roomId);
  const [open, setOpen] = useState(false);
  const [text, setText] = useState("");
  const [seen, setSeen] = useState(0);
  const [editing, setEditing] = useState<LiveMessage | null>(null);
  const [recording, setRecording] = useState(false);
  const [airing, setAiring] = useState<string | null>(null);
  const list = useRef<HTMLDivElement>(null);
  const input = useRef<HTMLInputElement>(null);
  useEffect(() => { if (open) { setSeen(messages.length); list.current?.scrollTo({ top: list.current.scrollHeight }); } }, [open, messages.length]);
  useEffect(() => { setOpen(false); setText(""); setSeen(0); setEditing(null); setRecording(false); }, [roomId, onAir]);
  if (!roomId || !onAir) return null;
  const unread = Math.max(0, messages.length - seen);
  const stopEditing = () => { setEditing(null); setText(""); };
  const submit = async (event: React.FormEvent) => {
    event.preventDefault();
    const body = text.trim();
    if (!body) return;
    if (editing) {
      const target = editing;
      stopEditing();
      if (body === target.body) return;
      try { await edit(target.id, body); } catch { setEditing(target); setText(body); toast.error(t("live.chatEditError")); }
      return;
    }
    setText("");
    try { await send(body, displayName); } catch { setText(body); toast.error(t("live.chatError")); }
  };
  const air = async (message: LiveMessage) => {
    if (!onAirVoice || airing) return;
    setAiring(message.id);
    toast(t("live.chatAirVoiceOn"));
    try { await onAirVoice(message); } catch { toast.error(t("live.chatAirVoiceError")); } finally { setAiring(null); }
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
            {messages.map((m) => {
              const mine = m.user_id === userId;
              const voice = isLiveVoice(m);
              const canEdit = canEditLiveMessage(m, userId);
              const canAir = canAirLiveVoice(m, Boolean(onAirVoice));
              return (
                <article key={m.id} className="grid grid-cols-[auto_minmax(0,1fr)_auto] items-start gap-2.5" data-testid="live-chat-message">
                  {voice ? <span className="w-0" /> : <UserAvatar src={m.avatar_url} name={m.display_name} size="sm" />}
                  <div className="min-w-0 text-left">
                    <p className={`truncate text-xs font-bold ${mine ? "text-gold" : "text-foreground"}`}>{m.display_name}</p>
                    {voice ? (
                      <VoiceMessage bucket={LIVE_VOICE_BUCKET} mine={mine} message={{
                        id: m.id, user_id: m.user_id, display_name: m.display_name, avatar_url: m.avatar_url ?? null, kind: "audio",
                        body: "", ref: m.ref ?? null, created_at: m.created_at, meta: m.meta ?? null,
                      }} />
                    ) : <p className="whitespace-pre-wrap break-words text-foreground/90">{m.body}</p>}
                    <p className="text-[11px] text-muted-foreground">
                      <time dateTime={m.created_at}>{new Date(m.created_at).toLocaleTimeString([], { hour: "2-digit", minute: "2-digit" })}</time>
                      {m.edited_at && <span> · {t("live.chatEdited")}</span>}
                      {airing === m.id && <span className="ml-1 inline-flex items-center gap-1 font-semibold text-live"><span className="live-blink size-1.5 rounded-full bg-live" aria-hidden="true" />{t("live.onAir")}</span>}
                    </p>
                  </div>
                  {canEdit || canAir ? (
                    <DropdownMenu>
                      <DropdownMenuTrigger asChild>
                        <Button size="icon" variant="ghost" className="size-7 shrink-0" aria-label={t("live.chatMenu")}><MoreVertical className="size-4" /></Button>
                      </DropdownMenuTrigger>
                      <DropdownMenuContent align="end">
                        {canEdit && <DropdownMenuItem onSelect={() => { setRecording(false); setEditing(m); setText(m.body); setTimeout(() => input.current?.focus(), 0); }}><Pencil />{t("live.chatEdit")}</DropdownMenuItem>}
                        {canAir && <DropdownMenuItem disabled={Boolean(airing)} onSelect={() => void air(m)}><Radio className="text-live" />{t("live.chatAirVoice")}</DropdownMenuItem>}
                      </DropdownMenuContent>
                    </DropdownMenu>
                  ) : <span />}
                </article>
              );
            })}
          </div>
          {recording ? (
            <VoiceRecorder allowOnce={false} maxSeconds={LIVE_VOICE_MAX_SECONDS} onClose={() => setRecording(false)}
              onSend={(clip) => sendVoice({ blob: clip.blob, ext: clip.ext, seconds: clip.seconds, peaks: clip.peaks }, displayName)} />
          ) : (
            <div className="border-t border-border">
              {editing && (
                <div className="grid grid-cols-[auto_minmax(0,1fr)_auto] items-center gap-2 px-3 pt-2 text-xs">
                  <Pencil className="size-4 text-primary" />
                  <span className="min-w-0"><span className="block font-semibold text-primary">{t("live.chatEditing")}</span><span className="block truncate text-muted-foreground">{editing.body}</span></span>
                  <Button size="icon" variant="ghost" className="size-7" aria-label={t("live.chatEditCancel")} onClick={stopEditing}><X /></Button>
                </div>
              )}
              <form onSubmit={submit} className="flex gap-2 p-2">
                <Input ref={input} value={text} maxLength={500} onChange={(e) => setText(e.target.value)} placeholder={t("live.chatPlaceholder")} aria-label={t("live.chatPlaceholder")} />
                {text.trim() || editing
                  ? <Button type="submit" size="icon" disabled={!text.trim()} aria-label={t("live.chatSend")}><Send /></Button>
                  : <Button type="button" size="icon" className="bg-call text-call-foreground hover:bg-call/90" aria-label={t("live.chatVoice")} onClick={() => setRecording(true)}><Mic /></Button>}
              </form>
            </div>
          )}
        </section>
      )}
      <Button size="icon" className="relative size-12 rounded-full shadow-lg" aria-label={t("live.chat")} aria-expanded={open} onClick={() => setOpen((v) => !v)}>
        <MessageCircle />
        {!open && unread > 0 && <span className="absolute -right-1 -top-1 rounded-full bg-live px-1.5 text-[10px] font-bold text-live-foreground">{unread}</span>}
      </Button>
    </div>
  );
}
