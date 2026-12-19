import { createFileRoute, Link, useNavigate } from "@tanstack/react-router";
import { useQuery, useQueryClient } from "@tanstack/react-query";
import { Fragment, useEffect, useRef, useState } from "react";
import { toast } from "sonner";
import { ArrowLeft, HandHeart, LoaderCircle, LogIn, Mic, MoreVertical, Paperclip, Pencil, Phone, Radio, Search, Send, Video, X } from "lucide-react";
import { AttachmentSheet } from "@/components/community/AttachmentSheet";
import { CommunityForm, type CommunityFormValues } from "@/components/community/CommunityForm";
import { FileComposer, type PickedFile } from "@/components/community/FileComposer";
import { GroupInfo } from "@/components/community/GroupInfo";
import { MessageBubble } from "@/components/community/MessageBubble";
import { PhotoViewer } from "@/components/community/PhotoViewer";
import { StartSessionSheet } from "@/components/community/StartSessionSheet";
import { VerseDialog } from "@/components/community/VerseDialog";
import { VoiceRecorder } from "@/components/community/VoiceRecorder";
import { UserAvatar } from "@/components/profile/UserAvatar";
import { AlertDialog, AlertDialogAction, AlertDialogCancel, AlertDialogContent, AlertDialogDescription, AlertDialogFooter, AlertDialogHeader, AlertDialogTitle } from "@/components/ui/alert-dialog";
import { Button } from "@/components/ui/button";
import { DropdownMenu, DropdownMenuContent, DropdownMenuItem, DropdownMenuSeparator, DropdownMenuTrigger } from "@/components/ui/dropdown-menu";
import { Input } from "@/components/ui/input";
import { useI18n } from "@/i18n/I18nProvider";
import { useAuth } from "@/hooks/useAuth";
import { useCommunity } from "@/hooks/useCommunity";
import { supabase } from "@/integrations/supabase/client";
import { booksQuery } from "@/lib/bible";
import { attachmentKind, canEditInfo, canModerate, canPost, canStartSession, communityInviteUrl, dayKind, FILE_LIMITS, fileTooBig, formatBytes, sameDay, type CommunityMessage } from "@/lib/community";

export const Route = createFileRoute("/communaute/$id")({
  staticData: { sitemap: false },
  head: () => ({ meta: [
    { title: "Communauté — Bible Light" },
    { name: "description", content: "Fil de discussion, appels vocaux et cultes en direct de votre communauté Bible Light." },
    { name: "robots", content: "noindex" },
    { property: "og:title", content: "Communauté — Bible Light" },
    { property: "og:description", content: "Discussion, appels vocaux et cultes en direct de votre communauté." },
    { property: "og:type", content: "website" },
    { name: "twitter:card", content: "summary" },
  ] }),
  component: CommunityRoom,
});

type Panel = "attach" | "start" | "info" | "photo" | "verse" | "edit" | "leave" | null;

function CommunityRoom() {
  const { t, locale } = useI18n();
  const { id } = Route.useParams();
  const { user, ready } = useAuth();
  const navigate = useNavigate();
  const qc = useQueryClient();
  const { state, missing, send, sendVerse, edit, sendVoice, sendFile, markOpened, reload } = useCommunity(id, user?.id);
  const books = useQuery(booksQuery).data;
  const [text, setText] = useState("");
  const [prayer, setPrayer] = useState(false);
  const [panel, setPanel] = useState<Panel>(null);
  const [editing, setEditing] = useState<CommunityMessage | null>(null);
  const [recording, setRecording] = useState(false);
  const [picked, setPicked] = useState<PickedFile | null>(null);
  const [search, setSearch] = useState<string | null>(null);
  const thread = useRef<HTMLDivElement>(null);
  const input = useRef<HTMLInputElement>(null);
  const count = state?.messages.length ?? 0;
  useEffect(() => { thread.current?.scrollTo({ top: thread.current.scrollHeight }); }, [count]);
  const toggle = (name: Exclude<Panel, null>) => (open: boolean) => setPanel(open ? name : null);

  if (!state || !user) {
    return (
      <div className="mx-auto max-w-md px-4 pb-28 pt-10 text-center">
        <h1 className="font-display text-2xl font-semibold">{t("community.title")}</h1>
        {ready && !user ? (
          <>
            <p className="mt-4 text-muted-foreground">{t("community.signIn")}</p>
            <Button asChild className="mt-4"><Link to="/auth" search={{ redirect: `/communaute/${id}` }}><LogIn />{t("common.signin")}</Link></Button>
          </>
        ) : missing ? (
          <div className="mt-6 space-y-4">
            <p role="status">{t("community.missing")}</p>
            <Button asChild><Link to="/communaute">{t("community.back")}</Link></Button>
          </div>
        ) : <LoaderCircle className="mx-auto mt-6 animate-spin" />}
      </div>
    );
  }

  const { community, role, session } = state;
  const moderator = canModerate(role);
  const writable = canPost(role, community.only_admins_post);
  const url = communityInviteUrl(community.invite_code);
  const inviteText = `${t("community.inviteText").replace("{name}", community.name)}\n${url}`;
  const membersLabel = t("community.members").replace("{n}", String(state.members));
  const needle = (search ?? "").trim().toLowerCase();
  const visible = needle
    ? state.messages.filter((m) => m.kind !== "audio" && (m.body.toLowerCase().includes(needle) || (m.meta?.name ?? "").toLowerCase().includes(needle) || m.display_name.toLowerCase().includes(needle)))
    : state.messages;
  const dayLabel = (iso: string) => {
    const kind = dayKind(iso);
    return kind === "date" ? new Date(iso).toLocaleDateString(locale, { day: "numeric", month: "long", year: "numeric" }) : t(kind === "today" ? "community.today" : "community.yesterday");
  };

  const pickFile = (file: File, asDocument: boolean) => {
    const kind = asDocument ? "document" : attachmentKind(file.type);
    // Photos are shrunk before sending, so only videos and documents are held to their size limit here.
    if (kind !== "image" && fileTooBig(kind, file.size)) { toast.error(t("community.fileTooBig").replace("{max}", formatBytes(FILE_LIMITS[kind], locale))); return; }
    setPicked({ file, kind });
  };
  const stopEditing = () => { setEditing(null); setText(""); };
  const startEditing = (message: CommunityMessage) => { setEditing(message); setPrayer(false); setText(message.body); input.current?.focus(); };
  const submit = async (event: React.FormEvent) => {
    event.preventDefault();
    const body = text.trim();
    if (!body) return;
    if (editing) {
      const target = editing;
      stopEditing();
      if (body === target.body) return;
      try { await edit(target.id, body); } catch { setEditing(target); setText(body); toast.error(t("community.editError")); }
      return;
    }
    setText("");
    try { await send(prayer ? "prayer" : "text", body); setPrayer(false); }
    catch { setText(body); toast.error(t("community.sendError")); }
  };
  const save = async (values: CommunityFormValues) => {
    const { data, error } = await supabase.rpc("update_community", {
      p_community: community.id, p_name: values.name, p_description: values.description,
      // Unchanged pictures are not sent again; an empty value removes the picture.
      p_avatar: (values.avatarChanged ? values.avatar ?? "" : null) as unknown as string,
      ...(values.avatarChanged && values.photo ? { p_photo: values.photo } : {}),
    });
    if (error || !data) throw error ?? new Error("update");
    await reload();
    void qc.invalidateQueries({ queryKey: ["my-communities"] });
    void qc.invalidateQueries({ queryKey: ["community-photo", community.id] });
  };
  const leave = async () => {
    await supabase.rpc("leave_community", { p_community: community.id });
    void qc.invalidateQueries({ queryKey: ["my-communities"] });
    void navigate({ to: "/communaute" });
  };

  return (
    <div className="mx-auto flex h-dvh w-full max-w-2xl flex-col pb-20">
      <header className="grid grid-cols-[auto_auto_minmax(0,1fr)_auto] items-center gap-2 border-b border-border px-3 py-2">
        <Button asChild size="icon" variant="ghost" aria-label={t("community.back")}><Link to="/communaute"><ArrowLeft /></Link></Button>
        <button type="button" onClick={() => setPanel("photo")} aria-label={t("community.photoView")} className="rounded-full focus-visible:outline-2 focus-visible:outline-primary">
          <UserAvatar src={community.avatar} name={community.name} size="md" />
        </button>
        <button type="button" onClick={() => setPanel("info")} aria-label={`${t("community.info")} : ${community.name}`} className="min-w-0 rounded-lg text-left focus-visible:outline-2 focus-visible:outline-primary">
          <span className="block truncate font-display text-lg font-semibold">{community.name}</span>
          <span className="block truncate text-xs text-muted-foreground">{membersLabel}</span>
        </button>
        <span className="flex shrink-0 items-center gap-1">
          {canStartSession(role, "voice") && !session && <Button size="sm" onClick={() => setPanel("start")}><Video />{t("community.startShort")}</Button>}
          <DropdownMenu>
            <DropdownMenuTrigger asChild><Button size="icon" variant="ghost" aria-label={t("community.menu")}><MoreVertical /></Button></DropdownMenuTrigger>
            <DropdownMenuContent align="end">
              <DropdownMenuItem onSelect={() => setPanel("info")}>{t("community.info")}</DropdownMenuItem>
              <DropdownMenuItem onSelect={() => setSearch("")}>{t("community.search")}</DropdownMenuItem>
              <DropdownMenuSeparator />
              <DropdownMenuItem onSelect={() => void navigator.clipboard.writeText(url).then(() => toast(t("community.inviteCopied"))).catch(() => {})}>{t("community.inviteCopy")}</DropdownMenuItem>
              <DropdownMenuItem asChild><a href={`https://wa.me/?text=${encodeURIComponent(inviteText)}`} target="_blank" rel="noreferrer">{t("community.inviteWhatsapp")}</a></DropdownMenuItem>
              <DropdownMenuItem asChild><a href={`sms:?&body=${encodeURIComponent(inviteText)}`}>{t("community.inviteSms")}</a></DropdownMenuItem>
              {(canEditInfo(role, community.members_edit_info) || role !== "owner") && <DropdownMenuSeparator />}
              {canEditInfo(role, community.members_edit_info) && <DropdownMenuItem onSelect={() => setPanel("edit")}>{t("community.edit")}</DropdownMenuItem>}
              {role !== "owner" && <DropdownMenuItem className="text-destructive" onSelect={() => setPanel("leave")}>{t("community.leave")}</DropdownMenuItem>}
            </DropdownMenuContent>
          </DropdownMenu>
        </span>
      </header>

      {search !== null && (
        <div className="grid grid-cols-[auto_minmax(0,1fr)_auto] items-center gap-2 border-b border-border px-3 py-2">
          <Search className="size-4 text-muted-foreground" />
          <Input autoFocus value={search} onChange={(e) => setSearch(e.target.value)} placeholder={t("community.searchPlaceholder")} aria-label={t("community.searchPlaceholder")} />
          <Button size="icon" variant="ghost" aria-label={t("community.searchClose")} onClick={() => setSearch(null)}><X /></Button>
        </div>
      )}

      {session && (
        <div role="status" className={`grid grid-cols-[auto_minmax(0,1fr)_auto] items-center gap-3 border-b px-4 py-2.5 ${session.kind === "voice" ? "border-call bg-call/10" : "border-live bg-live/10"}`}>
          {session.kind === "voice"
            ? <span className="grid size-10 place-items-center rounded-full bg-call text-call-foreground"><Phone className="size-5" /></span>
            : <Radio className="size-5 text-live" />}
          <span className="min-w-0">
            <span className="block truncate text-sm font-semibold">{t(session.kind === "voice" ? "community.callNow" : "community.liveNow")}</span>
            <span className="block truncate text-xs text-muted-foreground">{t(session.kind === "voice" ? "community.callPeople" : "community.connected").replace("{n}", String(session.people))}</span>
          </span>
          {session.kind === "voice" ? (
            <Button asChild size="sm" className="rounded-full bg-call px-5 text-call-foreground hover:bg-call/90"><Link to="/appels/$code" params={{ code: session.code }}>{t("community.join")}</Link></Button>
          ) : session.started_by === user.id ? (
            <Button asChild size="sm"><Link to="/projection/studio">{t("community.openStudio")}</Link></Button>
          ) : (
            <Button asChild size="sm"><Link to="/live/$code" params={{ code: session.code }}>{t("community.join")}</Link></Button>
          )}
        </div>
      )}

      <div ref={thread} className="flex-1 space-y-3 overflow-y-auto px-4 py-3" aria-live="polite">
        {count === 0 && <p className="pt-8 text-center text-sm text-muted-foreground">{t("community.empty")}</p>}
        {count > 0 && visible.length === 0 && <p className="pt-8 text-center text-sm text-muted-foreground">{t("community.searchNone")}</p>}
        {visible.map((m, index) => {
          const before = visible[index - 1];
          return (
            <Fragment key={m.id}>
              {(!before || !sameDay(before.created_at, m.created_at)) && (
                <p className="mx-auto w-fit rounded-full bg-muted px-3 py-1 text-xs font-medium text-muted-foreground">{dayLabel(m.created_at)}</p>
              )}
              <MessageBubble message={m} mine={m.user_id === user.id} books={books} onEdit={startEditing} onOpened={markOpened} />
            </Fragment>
          );
        })}
      </div>

      {!writable ? (
        <p role="status" className="border-t border-border px-4 py-3 text-center text-sm text-muted-foreground">{t("community.adminsOnly")}</p>
      ) : recording ? (
        <VoiceRecorder onSend={sendVoice} onClose={() => setRecording(false)} />
      ) : (
        <div className="border-t border-border">
          {editing && (
            <div className="grid grid-cols-[auto_minmax(0,1fr)_auto] items-center gap-2 px-4 pt-2 text-sm">
              <Pencil className="size-4 text-primary" />
              <span className="min-w-0"><span className="block font-semibold text-primary">{t("community.editing")}</span><span className="block truncate text-muted-foreground">{editing.body}</span></span>
              <Button size="icon" variant="ghost" aria-label={t("community.editCancel")} onClick={stopEditing}><X /></Button>
            </div>
          )}
          <form onSubmit={submit} className="grid grid-cols-[minmax(0,1fr)_auto] items-center gap-2 px-3 py-2">
            <div className="grid grid-cols-[auto_minmax(0,1fr)_auto] items-center rounded-full border border-border bg-card pl-1 pr-1">
              {prayer
                ? <Button type="button" size="icon" variant="ghost" className="rounded-full text-gold" aria-pressed="true" aria-label={t("community.prayerToggle")} onClick={() => setPrayer(false)}><HandHeart /></Button>
                : <span className="w-3" />}
              <Input ref={input} value={text} maxLength={1000} onChange={(e) => setText(e.target.value)} className="border-0 bg-transparent px-1 shadow-none focus-visible:ring-0"
                placeholder={prayer ? t("community.prayer") : t("community.messagePlaceholder")} aria-label={t("community.messagePlaceholder")} />
              {!editing && (
                <Button type="button" size="icon" variant="ghost" className="rounded-full" aria-label={t("community.attach")} onClick={() => setPanel("attach")}><Paperclip /></Button>
              )}
            </div>
            {text.trim() || editing
              ? <Button type="submit" size="icon" className="size-11 rounded-full bg-call text-call-foreground hover:bg-call/90" disabled={!text.trim()} aria-label={t("community.send")}><Send /></Button>
              : <Button type="button" size="icon" className="size-11 rounded-full bg-call text-call-foreground hover:bg-call/90" aria-label={t("community.voiceRecord")} onClick={() => setRecording(true)}><Mic /></Button>}
          </form>
        </div>
      )}

      <AttachmentSheet open={panel === "attach"} onOpenChange={toggle("attach")} onFile={pickFile}
        onVerse={() => setPanel("verse")} onPrayer={() => { setPrayer(true); input.current?.focus(); }} />
      <FileComposer picked={picked} onClose={() => setPicked(null)} onSend={sendFile} />
      <StartSessionSheet open={panel === "start"} onOpenChange={toggle("start")} community={community} user={user} canStartLive={canStartSession(role, "live")} />
      <GroupInfo open={panel === "info"} onOpenChange={toggle("info")} community={community} role={role} members={state.members} myId={user.id}
        messages={state.messages} books={books} inviteUrl={url} inviteText={inviteText} canStart={canStartSession(role, "voice") && !session}
        onPhoto={() => setPanel("photo")} onStart={() => setPanel("start")} onSearch={() => { setPanel(null); setSearch(""); }}
        onEdit={() => setPanel("edit")} onLeave={() => setPanel("leave")} onChanged={reload} onOpened={markOpened} />
      <PhotoViewer open={panel === "photo"} onOpenChange={toggle("photo")} community={community} />
      <VerseDialog open={panel === "verse"} onOpenChange={toggle("verse")} books={books} onShare={sendVerse} />
      <CommunityForm open={panel === "edit"} onOpenChange={toggle("edit")} title={t("community.edit")} initial={community} onSubmit={save} />
      <AlertDialog open={panel === "leave"} onOpenChange={toggle("leave")}>
        <AlertDialogContent>
          <AlertDialogHeader>
            <AlertDialogTitle>{t("community.leave")}</AlertDialogTitle>
            <AlertDialogDescription>{t("community.leaveConfirm").replace("{name}", community.name)}</AlertDialogDescription>
          </AlertDialogHeader>
          <AlertDialogFooter>
            <AlertDialogCancel>{t("call.cancel")}</AlertDialogCancel>
            <AlertDialogAction onClick={() => void leave()}>{t("community.leave")}</AlertDialogAction>
          </AlertDialogFooter>
        </AlertDialogContent>
      </AlertDialog>
    </div>
  );
}
