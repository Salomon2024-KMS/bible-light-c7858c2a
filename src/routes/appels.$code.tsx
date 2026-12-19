import { createFileRoute, Link, useNavigate } from "@tanstack/react-router";
import { useEffect, useRef, useState } from "react";
import { toast } from "sonner";
import { Hand, LoaderCircle, LogIn, Mic, MicOff, MoreVertical, Music, PhoneOff, Share2, UserX, VolumeX, Volume2 } from "lucide-react";
import { Button } from "@/components/ui/button";
import { DropdownMenu, DropdownMenuContent, DropdownMenuItem, DropdownMenuTrigger } from "@/components/ui/dropdown-menu";
import { AlertDialog, AlertDialogAction, AlertDialogCancel, AlertDialogContent, AlertDialogDescription, AlertDialogFooter, AlertDialogHeader, AlertDialogTitle } from "@/components/ui/alert-dialog";
import { UserAvatar } from "@/components/profile/UserAvatar";
import { useI18n } from "@/i18n/I18nProvider";
import { useAuth } from "@/hooks/useAuth";
import { useGroupCall } from "@/hooks/useGroupCall";
import { MusicMenu } from "@/components/live/MusicMenu";
import { useAudioBus } from "@/lib/live-audio-bus";
import { CALL_CAPACITY, callExit, callShareUrl, canOpenMic, moderationChoices, newlyRaisedHands, orderParticipants, type CallParticipant } from "@/lib/group-call";

export const Route = createFileRoute("/appels/$code")({
  staticData: { sitemap: false },
  head: () => ({ meta: [
    { title: "Réunion vocale — Bible Light" },
    { name: "description", content: "Rejoignez une réunion vocale de groupe sur Bible Light." },
    { name: "robots", content: "noindex" },
    { property: "og:title", content: "Réunion vocale — Bible Light" },
    { property: "og:description", content: "Réunion vocale de groupe sur Bible Light." },
    { property: "og:type", content: "website" },
    { name: "twitter:card", content: "summary" },
  ] }),
  component: CallRoom,
});

function CallRoom() {
  const { t } = useI18n();
  const { code } = Route.useParams();
  const { user, ready } = useAuth();
  const navigate = useNavigate();
  const music = useAudioBus();
  const { phase, call, me, speaking, micError, community, join, leave, toggleMic, toggleHand, moderate } = useGroupCall(code, user, music.state.stream, music.state.playing);
  const [kicking, setKicking] = useState<CallParticipant | null>(null);
  const announced = useRef(new Set<string>());
  const isHost = me?.role === "host";
  const ending = useRef(false);
  const exit = callExit(community);
  const hangUp = () => { void leave().finally(() => { void navigate({ ...exit, replace: true }); }); };
  const endForAll = () => { ending.current = true; void moderate("end"); };

  // The moderator hears about each new raised hand once, by name.
  useEffect(() => {
    if (!call || !isHost) return;
    for (const p of newlyRaisedHands(announced.current, call.participants)) toast(t("call.asks").replace("{name}", p.display_name));
    announced.current = new Set(call.participants.filter((p) => p.hand_raised_at).map((p) => p.user_id));
  }, [call, isHost, t]);

  const title = call?.title ?? t("call.room");
  const closed = phase === "missing" || phase === "full" || phase === "ended" || phase === "removed";
  const message = phase === "full" ? t("call.full").replace("{n}", String(CALL_CAPACITY))
    : phase === "ended" ? t("call.ended") : phase === "removed" ? t("call.removed") : t("call.missing");

  // Once the call is over, members go back to their community's discussion, and whoever ended a meeting leaves its screen.
  useEffect(() => {
    if (phase !== "ended" && phase !== "removed") return;
    if (!community && !ending.current) return;
    toast(phase === "removed" ? t("call.removed") : t("call.ended"));
    void navigate({ ...callExit(community), replace: true });
  }, [phase, community, navigate, t]);

  if (!call || !me) {
    return (
      <div className="mx-auto max-w-md px-4 pb-28 pt-10 text-center">
        <h1 className="font-display text-2xl font-semibold">{title}</h1>
        <p className="mt-2 font-semibold tracking-wider">{code.toUpperCase()}</p>
        {closed ? (
          <div className="mt-6 space-y-4">
            <p role="status">{message}</p>
            <Button asChild><Link to="/appels">{t("call.backList")}</Link></Button>
          </div>
        ) : ready && !user ? (
          <Button asChild className="mt-6"><Link to="/auth" search={{ redirect: `/appels/${code}` }}><LogIn />{t("projection.remoteSignIn")}</Link></Button>
        ) : !ready || phase === "joining" || phase === "joined" ? (
          <LoaderCircle className="mx-auto mt-6 animate-spin" />
        ) : (
          <div className="mt-6 space-y-3">
            <Button size="lg" onClick={() => void join()}>{t("call.enter")}</Button>
            <p className="text-sm text-muted-foreground">{t("call.enterHint")}</p>
          </div>
        )}
      </div>
    );
  }

  const people = orderParticipants(call.participants);
  const hands = people.filter((p) => p.hand_raised_at);
  const mayTalk = canOpenMic(me, call.muted_all);
  const canEnd = call.can_end ?? isHost;
  const url = callShareUrl(call.code);
  const shareText = `${call.title} — ${t("call.code")} : ${call.code}`;

  return (
    <div className="mx-auto w-full max-w-3xl px-4 pb-44 pt-6">
      <header className="grid grid-cols-[minmax(0,1fr)_auto] items-start gap-3">
        <div className="min-w-0">
          <h1 className="truncate font-display text-2xl font-semibold">{call.title}</h1>
          <p className="text-sm text-muted-foreground">{t("call.code")} : <span className="font-semibold tracking-wider text-foreground">{call.code}</span> · {t("call.people").replace("{n}", String(people.length))}</p>
        </div>
        {isHost && (
          <Button size="sm" variant={call.muted_all ? "default" : "outline"} onClick={() => void moderate(call.muted_all ? "open_all" : "mute_all")}>
            {call.muted_all ? <Volume2 /> : <VolumeX />}{call.muted_all ? t("call.openAll") : t("call.muteAll")}
          </Button>
        )}
      </header>

      {call.muted_all && !isHost && <p className="mt-3 rounded-lg bg-muted px-3 py-2 text-sm" role="status">{t("call.mutedAll")}</p>}
      {micError && <p className="mt-3 rounded-lg bg-destructive/10 px-3 py-2 text-sm text-destructive" role="alert">{t("call.micError")}</p>}

      {isHost && hands.length > 0 && (
        <ul className="mt-4 grid gap-2" aria-live="polite">
          {hands.map((p) => (
            <li key={p.user_id} className="grid grid-cols-[minmax(0,1fr)_auto] items-center gap-2 rounded-xl border border-gold bg-gold/10 p-3 sm:flex sm:justify-between">
              <span className="flex min-w-0 items-center gap-2 font-medium"><Hand className="size-5 shrink-0 text-gold" /><span className="truncate">{t("call.asks").replace("{name}", p.display_name)}</span></span>
              <span className="flex shrink-0 gap-2">
                <Button size="sm" onClick={() => void moderate("grant", p.user_id)}>{t("call.grant")}</Button>
                <Button size="sm" variant="outline" onClick={() => void moderate("lower", p.user_id)}>{t("call.handLower")}</Button>
              </span>
            </li>
          ))}
        </ul>
      )}

      <ul className="mt-5 grid grid-cols-2 gap-3 sm:grid-cols-3 md:grid-cols-4">
        {people.map((p) => {
          const talking = p.mic_on && speaking.includes(p.user_id);
          const choices = isHost ? moderationChoices(p, call.muted_all) : [];
          return (
            <li key={p.user_id} data-testid={`call-tile-${p.user_id}`} className={`relative flex flex-col items-center gap-2 rounded-2xl border bg-card p-4 text-center transition-shadow ${p.hand_raised_at ? "border-gold" : "border-border"} ${talking ? "ring-3 ring-gold" : ""}`}>
              {p.hand_raised_at && <span className="absolute left-2 top-2 rounded-full bg-gold p-1 text-gold-foreground" title={t("call.handUp")}><Hand className="size-4" aria-label={t("call.handUp")} /></span>}
              {choices.length > 0 && (
                <DropdownMenu>
                  <DropdownMenuTrigger asChild>
                    <Button size="icon" variant="ghost" className="absolute right-1 top-1 size-8" aria-label={t("call.actions").replace("{name}", p.display_name)}><MoreVertical /></Button>
                  </DropdownMenuTrigger>
                  <DropdownMenuContent align="end">
                    {choices.includes("grant") && <DropdownMenuItem onSelect={() => void moderate("grant", p.user_id)}><Mic />{t("call.grant")}</DropdownMenuItem>}
                    {choices.includes("lower") && <DropdownMenuItem onSelect={() => void moderate("lower", p.user_id)}><Hand />{t("call.handLower")}</DropdownMenuItem>}
                    {choices.includes("revoke") && <DropdownMenuItem onSelect={() => void moderate("revoke", p.user_id)}><MicOff />{t("call.mute")}</DropdownMenuItem>}
                    <DropdownMenuItem className="text-destructive" onSelect={() => setKicking(p)}><UserX />{t("call.kick")}</DropdownMenuItem>
                  </DropdownMenuContent>
                </DropdownMenu>
              )}
              <UserAvatar src={p.avatar_url} name={p.display_name} size="lg" />
              <span className="w-full truncate text-sm font-semibold">{p.display_name}{p.user_id === me.user_id ? ` (${t("call.you")})` : ""}</span>
              <span className="flex items-center gap-1 text-xs text-muted-foreground">
                {p.mic_on ? <Mic className="size-4 text-gold" aria-label={t("call.micOpen")} /> : <MicOff className="size-4" aria-label={t("call.micClosed")} />}
                {p.music_on && <Music className="size-4 text-gold" aria-label={t("music.button")} />}
                {p.role === "host" && t("call.moderator")}
              </span>
            </li>
          );
        })}
      </ul>

      <div className="fixed inset-x-0 bottom-20 z-30 mx-auto flex w-fit max-w-[calc(100%-1rem)] items-center gap-2 rounded-full border border-border bg-card/95 p-2 shadow-lg backdrop-blur-xl">
        <Button size="icon" className="size-12 rounded-full" variant={me.mic_on ? "default" : "outline"} aria-pressed={me.mic_on} aria-label={me.mic_on ? t("call.micOn") : t("call.micOff")}
          onClick={() => { if (!me.mic_on && !mayTalk) toast(t("call.micLocked")); else toggleMic(); }}>
          {me.mic_on ? <Mic /> : <MicOff />}
        </Button>
        {!isHost && (
          <Button size="icon" className="size-12 rounded-full" variant={me.hand_raised_at ? "default" : "outline"} aria-pressed={Boolean(me.hand_raised_at)} aria-label={me.hand_raised_at ? t("call.handLower") : t("call.handRaise")} onClick={toggleHand}><Hand /></Button>
        )}
        {isHost && <MusicMenu bus={music.bus} state={music.state} compact />}
        <DropdownMenu>
          <DropdownMenuTrigger asChild><Button size="icon" variant="outline" className="size-12 rounded-full" aria-label={t("call.share")}><Share2 /></Button></DropdownMenuTrigger>
          <DropdownMenuContent align="center" side="top">
            <DropdownMenuItem onSelect={() => void navigator.clipboard.writeText(url).then(() => toast(t("call.copied"))).catch(() => {})}>{t("call.copy")}</DropdownMenuItem>
            <DropdownMenuItem asChild><a href={`https://wa.me/?text=${encodeURIComponent(`${shareText}\n${url}`)}`} target="_blank" rel="noreferrer">{t("call.whatsapp")}</a></DropdownMenuItem>
          </DropdownMenuContent>
        </DropdownMenu>
        {isHost && canEnd ? (
          <Button variant="destructive" className="h-12 rounded-full" onClick={endForAll}><PhoneOff />{t("call.end")}</Button>
        ) : canEnd ? (
          <DropdownMenu>
            <DropdownMenuTrigger asChild><Button variant="destructive" className="h-12 rounded-full"><PhoneOff />{t("call.leave")}</Button></DropdownMenuTrigger>
            <DropdownMenuContent align="end" side="top">
              <DropdownMenuItem onSelect={hangUp}>{t("call.leave")}</DropdownMenuItem>
              <DropdownMenuItem className="text-destructive" onSelect={endForAll}>{t("call.end")}</DropdownMenuItem>
            </DropdownMenuContent>
          </DropdownMenu>
        ) : (
          <Button variant="destructive" className="h-12 rounded-full" onClick={hangUp}><PhoneOff />{t("call.leave")}</Button>
        )}
      </div>

      <AlertDialog open={Boolean(kicking)} onOpenChange={(open) => { if (!open) setKicking(null); }}>
        <AlertDialogContent>
          <AlertDialogHeader>
            <AlertDialogTitle>{t("call.kick")}</AlertDialogTitle>
            <AlertDialogDescription>{t("call.kickConfirm").replace("{name}", kicking?.display_name ?? "")}</AlertDialogDescription>
          </AlertDialogHeader>
          <AlertDialogFooter>
            <AlertDialogCancel>{t("call.cancel")}</AlertDialogCancel>
            <AlertDialogAction onClick={() => { if (kicking) void moderate("kick", kicking.user_id); setKicking(null); }}>{t("call.kick")}</AlertDialogAction>
          </AlertDialogFooter>
        </AlertDialogContent>
      </AlertDialog>
    </div>
  );
}
