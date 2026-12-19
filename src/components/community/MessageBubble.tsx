import { HandHeart, MoreVertical } from "lucide-react";
import { DocumentMessage } from "@/components/community/DocumentMessage";
import { MediaMessage } from "@/components/community/MediaMessage";
import { VoiceMessage } from "@/components/community/VoiceMessage";
import { UserAvatar } from "@/components/profile/UserAvatar";
import { Button } from "@/components/ui/button";
import { DropdownMenu, DropdownMenuContent, DropdownMenuItem, DropdownMenuTrigger } from "@/components/ui/dropdown-menu";
import { useI18n } from "@/i18n/I18nProvider";
import { refLabel, stripTags, type Book } from "@/lib/bible";
import { canEditMessage, nameHue, parseVerseRef, type CommunityMessage } from "@/lib/community";

/** One message of the thread: who wrote it, when, and its text, prayer request, quoted verse or voice message. */
export function MessageBubble({ message, mine, books, onEdit, onOpened }: {
  message: CommunityMessage;
  mine: boolean;
  books: Book[] | undefined;
  onEdit?: ((message: CommunityMessage) => void) | undefined;
  onOpened?: ((id: string) => void) | undefined;
}) {
  const { t, locale } = useI18n();
  const verse = message.kind === "verse" ? parseVerseRef(message.ref) : null;
  const time = new Date(message.created_at).toLocaleTimeString([], { hour: "2-digit", minute: "2-digit" });
  const tone = message.kind === "prayer" ? "border border-gold bg-gold/10 text-foreground"
    : message.kind === "verse" ? "border border-border bg-card text-foreground"
    : mine ? "bg-primary text-primary-foreground" : "bg-muted text-foreground";
  const editable = Boolean(onEdit) && canEditMessage(message, mine ? message.user_id : undefined);
  return (
    <article className={`flex items-end gap-2 ${mine ? "flex-row-reverse" : ""}`}>
      {!mine && message.kind !== "audio" && <UserAvatar src={message.avatar_url} name={message.display_name} />}
      <div className={`min-w-0 max-w-[80%] rounded-2xl px-3 py-2 text-left ${tone}`}>
        {/* Each member keeps one colour, derived from their id, so names are told apart at a glance. */}
        {!mine && <p className="truncate text-xs font-bold" style={{ color: `hsl(${nameHue(message.user_id)} 62% 46%)` }}>{message.display_name}</p>}
        {message.kind === "prayer" && <p className="flex items-center gap-1 text-xs font-semibold text-gold"><HandHeart className="size-3.5" />{t("community.prayer")}</p>}
        {message.kind === "audio" ? <VoiceMessage message={message} mine={mine} onOpened={onOpened} /> : verse ? (
          <>
            <p className="scripture whitespace-pre-wrap break-words">{stripTags(message.body)}</p>
            <p className="mt-1 text-xs font-semibold text-gold">{refLabel(books, verse.book, verse.chapter, verse.verse, locale)} · {verse.translation.toUpperCase()}</p>
          </>
        ) : message.kind === "image" || message.kind === "video" || message.kind === "document" ? (
          <>
            {message.kind === "document" ? <DocumentMessage message={message} /> : <MediaMessage message={message} mine={mine} onOpened={onOpened} />}
            {message.body && <p className="mt-1 whitespace-pre-wrap break-words">{message.body}</p>}
          </>
        ) : <p className="whitespace-pre-wrap break-words">{message.body}</p>}
        <p className="mt-0.5 text-right text-[11px] opacity-70">
          {message.edited_at && <span>{t("community.edited")} · </span>}
          <time dateTime={message.created_at}>{time}</time>
        </p>
      </div>
      {editable && (
        <DropdownMenu>
          <DropdownMenuTrigger asChild>
            <Button size="icon" variant="ghost" className="size-8 shrink-0 self-center" aria-label={t("community.messageMenu")}><MoreVertical className="size-4" /></Button>
          </DropdownMenuTrigger>
          <DropdownMenuContent align="end">
            <DropdownMenuItem onSelect={() => onEdit?.(message)}>{t("community.editMessage")}</DropdownMenuItem>
          </DropdownMenuContent>
        </DropdownMenu>
      )}
    </article>
  );
}
