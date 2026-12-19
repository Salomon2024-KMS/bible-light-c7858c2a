import { useState } from "react";
import { useQuery, useQueryClient } from "@tanstack/react-query";
import { toast } from "sonner";
import { Copy, LoaderCircle, LogOut, MessageCircle, MessageSquareText, MoreVertical, Pencil, Search, Share2, Video } from "lucide-react";
import { MessageBubble } from "@/components/community/MessageBubble";
import { UserAvatar } from "@/components/profile/UserAvatar";
import { AlertDialog, AlertDialogAction, AlertDialogCancel, AlertDialogContent, AlertDialogDescription, AlertDialogFooter, AlertDialogHeader, AlertDialogTitle } from "@/components/ui/alert-dialog";
import { Button } from "@/components/ui/button";
import { DropdownMenu, DropdownMenuContent, DropdownMenuItem, DropdownMenuTrigger } from "@/components/ui/dropdown-menu";
import { Input } from "@/components/ui/input";
import { Sheet, SheetContent, SheetDescription, SheetHeader, SheetTitle } from "@/components/ui/sheet";
import { Switch } from "@/components/ui/switch";
import { Tabs, TabsContent, TabsList, TabsTrigger } from "@/components/ui/tabs";
import { useI18n } from "@/i18n/I18nProvider";
import { supabase } from "@/integrations/supabase/client";
import type { Book } from "@/lib/bible";
import { canEditInfo, canModerate, listCommunityMembers, memberActions, type CommunityInfo, type CommunityMember, type CommunityMessage, type CommunityRole, type MemberAction } from "@/lib/community";

/** The group's own page: picture, description, members, shared items and settings. */
export function GroupInfo({ open, onOpenChange, community, role, members, myId, messages, books, inviteUrl, inviteText, canStart, onPhoto, onStart, onSearch, onEdit, onLeave, onChanged, onOpened }: {
  open: boolean;
  onOpenChange: (open: boolean) => void;
  community: CommunityInfo;
  role: CommunityRole;
  members: number;
  myId: string;
  messages: CommunityMessage[];
  books: Book[] | undefined;
  inviteUrl: string;
  inviteText: string;
  canStart: boolean;
  onPhoto: () => void;
  onStart: () => void;
  onSearch: () => void;
  onEdit: () => void;
  onLeave: () => void;
  onChanged: () => Promise<void>;
  onOpened: (id: string) => void;
}) {
  const { t, locale } = useI18n();
  const qc = useQueryClient();
  const [more, setMore] = useState(false);
  const [filter, setFilter] = useState("");
  const [removing, setRemoving] = useState<CommunityMember | null>(null);
  const list = useQuery({ queryKey: ["community-members", community.id], enabled: open, queryFn: () => listCommunityMembers(community.id) });
  const moderator = canModerate(role);
  const shared = messages.filter((m) => m.kind !== "text");
  const needle = filter.trim().toLowerCase();
  const shown = (list.data ?? []).filter((m) => !needle || m.display_name.toLowerCase().includes(needle));

  const act = async (userId: string, action: MemberAction) => {
    await supabase.rpc("manage_community_member", { p_community: community.id, p_user: userId, p_action: action });
    void qc.invalidateQueries({ queryKey: ["community-members", community.id] });
    void onChanged();
  };
  const copy = () => void navigator.clipboard.writeText(inviteUrl).then(() => toast(t("community.inviteCopied"))).catch(() => {});
  const share = () => { if (navigator.share) void navigator.share({ text: inviteText }).catch(() => {}); else copy(); };
  const permit = async (post: boolean, edit: boolean) => {
    const { data, error } = await supabase.rpc("set_community_permissions", { p_community: community.id, p_only_admins_post: post, p_members_edit_info: edit });
    if (error || !data) { toast.error(t("community.permError")); return; }
    await onChanged();
  };
  const quick = "grid justify-items-center gap-1 rounded-xl border border-border bg-card px-2 py-3 text-xs font-medium transition-colors hover:border-primary focus-visible:outline-2 focus-visible:outline-primary";
  const row = "grid w-full grid-cols-[auto_minmax(0,1fr)] items-center gap-3 rounded-lg px-2 py-3 text-left text-sm transition-colors hover:bg-muted focus-visible:outline-2 focus-visible:outline-primary";

  return (
    <>
      <Sheet open={open} onOpenChange={onOpenChange}>
        <SheetContent side="right" className="w-full gap-0 overflow-y-auto p-0 sm:max-w-md">
          <SheetHeader className="items-center gap-2 px-4 pb-2 pt-10 text-center">
            <button type="button" onClick={onPhoto} aria-label={t("community.photoView")} className="rounded-full focus-visible:outline-2 focus-visible:outline-primary">
              <UserAvatar src={community.avatar} name={community.name} size="lg" />
            </button>
            <SheetTitle className="font-display text-2xl">{community.name}</SheetTitle>
            <SheetDescription>{t("community.group")} · {t("community.members").replace("{n}", String(members))}</SheetDescription>
            {community.description && (
              <div className="w-full text-sm">
                <p className={`whitespace-pre-wrap break-words ${more ? "" : "line-clamp-2"}`}>{community.description}</p>
                {community.description.length > 90 && (
                  <button type="button" className="font-semibold text-primary focus-visible:outline-2 focus-visible:outline-primary" onClick={() => setMore(!more)}>{t(more ? "community.seeLess" : "community.seeMore")}</button>
                )}
              </div>
            )}
          </SheetHeader>
          <div className={`grid gap-2 px-4 py-3 ${canStart ? "grid-cols-3" : "grid-cols-2"}`}>
            {canStart && <button type="button" className={quick} onClick={onStart}><Video className="size-5 text-call" />{t("community.startShort")}</button>}
            <button type="button" className={quick} onClick={share}><Share2 className="size-5" />{t("community.share")}</button>
            <button type="button" className={quick} onClick={onSearch}><Search className="size-5" />{t("community.search")}</button>
          </div>
          <Tabs defaultValue="members" className="px-4 pb-8">
            <TabsList className="grid w-full grid-cols-3">
              <TabsTrigger value="members">{t("community.membersTitle")}</TabsTrigger>
              <TabsTrigger value="media">{t("community.tabMedia")}</TabsTrigger>
              <TabsTrigger value="settings">{t("community.tabSettings")}</TabsTrigger>
            </TabsList>
            <TabsContent value="members" className="grid gap-2">
              <Input value={filter} onChange={(e) => setFilter(e.target.value)} placeholder={t("community.memberSearch")} aria-label={t("community.memberSearch")} />
              {list.isLoading ? <LoaderCircle className="mx-auto animate-spin" /> : (
                <ul className="grid gap-1">
                  {shown.map((m) => {
                    const actions = memberActions(role, m.role, m.user_id === myId);
                    return (
                      <li key={m.user_id} className="grid grid-cols-[auto_minmax(0,1fr)_auto] items-center gap-3 rounded-lg px-1 py-2">
                        <UserAvatar src={m.avatar_url} name={m.display_name} />
                        <span className="min-w-0">
                          <span className="block truncate font-medium">{m.display_name}{m.user_id === myId ? ` (${t("call.you")})` : ""}</span>
                          {m.role !== "member" && <span className="block text-xs text-gold">{t(m.role === "owner" ? "community.owner" : "community.moderator")}</span>}
                        </span>
                        {actions.length > 0 && (
                          <DropdownMenu>
                            <DropdownMenuTrigger asChild>
                              <Button size="icon" variant="ghost" aria-label={t("call.actions").replace("{name}", m.display_name)}><MoreVertical /></Button>
                            </DropdownMenuTrigger>
                            <DropdownMenuContent align="end">
                              {actions.includes("promote") && <DropdownMenuItem onSelect={() => void act(m.user_id, "promote")}>{t("community.promote")}</DropdownMenuItem>}
                              {actions.includes("demote") && <DropdownMenuItem onSelect={() => void act(m.user_id, "demote")}>{t("community.demote")}</DropdownMenuItem>}
                              {actions.includes("remove") && <DropdownMenuItem className="text-destructive" onSelect={() => setRemoving(m)}>{t("community.remove")}</DropdownMenuItem>}
                            </DropdownMenuContent>
                          </DropdownMenu>
                        )}
                      </li>
                    );
                  })}
                </ul>
              )}
            </TabsContent>
            <TabsContent value="media">
              <h3 className="mb-2 text-sm font-semibold">{t("community.mediaTitle")}</h3>
              {shared.length === 0 ? <p className="text-sm text-muted-foreground">{t("community.mediaEmpty")}</p> : (
                <div className="space-y-3">
                  {shared.map((m) => <MessageBubble key={m.id} message={m} mine={m.user_id === myId} books={books} onOpened={onOpened} />)}
                </div>
              )}
            </TabsContent>
            <TabsContent value="settings" className="grid gap-1">
              <h3 className="px-2 pt-1 text-sm font-semibold">{t("community.inviteLink")}</h3>
              <button type="button" className={row} onClick={copy}><Copy className="size-5" /><span className="min-w-0 truncate">{t("community.inviteCopy")}</span></button>
              <a className={row} href={`https://wa.me/?text=${encodeURIComponent(inviteText)}`} target="_blank" rel="noreferrer"><MessageCircle className="size-5" /><span className="min-w-0 truncate">{t("community.inviteWhatsapp")}</span></a>
              <a className={row} href={`sms:?&body=${encodeURIComponent(inviteText)}`}><MessageSquareText className="size-5" /><span className="min-w-0 truncate">{t("community.inviteSms")}</span></a>
              {moderator && (
                <>
                  <h3 className="px-2 pt-4 text-sm font-semibold">{t("community.perms")}</h3>
                  <label className="grid grid-cols-[minmax(0,1fr)_auto] items-center gap-3 px-2 py-3 text-sm">
                    <span>{t("community.permPost")}</span>
                    <Switch checked={Boolean(community.only_admins_post)} onCheckedChange={(on) => void permit(on, Boolean(community.members_edit_info))} />
                  </label>
                  <label className="grid grid-cols-[minmax(0,1fr)_auto] items-center gap-3 px-2 py-3 text-sm">
                    <span>{t("community.permEdit")}</span>
                    <Switch checked={Boolean(community.members_edit_info)} onCheckedChange={(on) => void permit(Boolean(community.only_admins_post), on)} />
                  </label>
                </>
              )}
              <div className="mt-3 grid gap-1 border-t border-border pt-3">
                {canEditInfo(role, community.members_edit_info) && <button type="button" className={row} onClick={onEdit}><Pencil className="size-5" /><span className="min-w-0 truncate">{t("community.edit")}</span></button>}
                {role !== "owner" && <button type="button" className={`${row} text-destructive`} onClick={onLeave}><LogOut className="size-5" /><span className="min-w-0 truncate">{t("community.leave")}</span></button>}
              </div>
              {community.created_at && (
                <p className="px-2 pt-3 text-xs text-muted-foreground">
                  {t("community.createdOn").replace("{date}", new Date(community.created_at).toLocaleDateString(locale, { day: "numeric", month: "long", year: "numeric" }))}
                </p>
              )}
            </TabsContent>
          </Tabs>
        </SheetContent>
      </Sheet>
      <AlertDialog open={Boolean(removing)} onOpenChange={(next) => { if (!next) setRemoving(null); }}>
        <AlertDialogContent>
          <AlertDialogHeader>
            <AlertDialogTitle>{t("community.remove")}</AlertDialogTitle>
            <AlertDialogDescription>{t("community.removeConfirm").replace("{name}", removing?.display_name ?? "")}</AlertDialogDescription>
          </AlertDialogHeader>
          <AlertDialogFooter>
            <AlertDialogCancel>{t("call.cancel")}</AlertDialogCancel>
            <AlertDialogAction onClick={() => { if (removing) void act(removing.user_id, "remove"); setRemoving(null); }}>{t("community.remove")}</AlertDialogAction>
          </AlertDialogFooter>
        </AlertDialogContent>
      </AlertDialog>
    </>
  );
}
