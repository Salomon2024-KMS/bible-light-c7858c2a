import { useEffect, useRef, useState } from "react";
import { toast } from "sonner";
import { LoaderCircle, Mic, Pause, Play } from "lucide-react";
import { UserAvatar } from "@/components/profile/UserAvatar";
import { useI18n } from "@/i18n/I18nProvider";
import { supabase } from "@/integrations/supabase/client";
import { formatDuration, voiceAccess, VOICE_PEAKS, type CommunityMessage } from "@/lib/community";
import { silenceMusic } from "@/lib/music-channel";

// One voice message at a time, across the whole thread.
let current: HTMLAudioElement | null = null;
const RATES = [1, 1.5, 2];
const FLAT = Array.from({ length: VOICE_PEAKS }, () => 12);

/** A voice message in the thread: play, follow the wave, change speed; listen-once messages close after one hearing. */
export function VoiceMessage({ message, mine, onOpened, bucket = "community-media" }: { message: CommunityMessage; mine: boolean; onOpened?: ((id: string) => void) | undefined; bucket?: string }) {
  const { t } = useI18n();
  const total = message.meta?.seconds ?? 0;
  const peaks = message.meta?.peaks?.length ? message.meta.peaks : FLAT;
  const access = voiceAccess(message, mine);
  const audio = useRef<HTMLAudioElement | null>(null);
  const url = useRef<string | null>(null);
  const [status, setStatus] = useState<"idle" | "loading" | "playing" | "paused">("idle");
  const [position, setPosition] = useState(0);
  const [rate, setRate] = useState(1);

  const dispose = () => {
    audio.current?.pause();
    if (current === audio.current) current = null;
    audio.current = null;
    if (url.current) URL.revokeObjectURL(url.current);
    url.current = null;
  };
  useEffect(() => dispose, []);

  const start = async (el: HTMLAudioElement) => {
    if (current && current !== el) current.pause();
    current = el;
    silenceMusic();
    await el.play();
  };
  const toggle = async () => {
    if (status === "loading") return;
    if (status === "playing") { audio.current?.pause(); return; }
    if (audio.current) { await start(audio.current).catch(() => {}); return; }
    setStatus("loading");
    try {
      if (message.view_once) {
        const { data, error } = await supabase.rpc("open_community_voice", { p_message: message.id });
        if (error) throw error;
        if (!data) { setStatus("idle"); onOpened?.(message.id); return; }
      }
      const { data: blob, error } = await supabase.storage.from(bucket).download(message.ref ?? "");
      if (error || !blob) throw error ?? new Error("download");
      url.current = URL.createObjectURL(blob);
      const el = new Audio(url.current);
      el.playbackRate = rate;
      el.ontimeupdate = () => setPosition(el.currentTime);
      el.onplay = () => setStatus("playing");
      el.onpause = () => setStatus("paused");
      el.onended = () => {
        setPosition(0);
        setStatus("idle");
        if (message.view_once) { dispose(); onOpened?.(message.id); }
      };
      audio.current = el;
      await start(el);
    } catch {
      dispose();
      setStatus("idle");
      toast.error(t("community.voiceLoadError"));
    }
  };
  const seek = (event: React.MouseEvent<HTMLDivElement>) => {
    const el = audio.current;
    if (!el || !total) return;
    const box = event.currentTarget.getBoundingClientRect();
    el.currentTime = Math.min(total, Math.max(0, ((event.clientX - box.left) / box.width) * total));
  };
  const nextRate = () => {
    const next = RATES[(RATES.indexOf(rate) + 1) % RATES.length] ?? 1;
    setRate(next);
    if (audio.current) audio.current.playbackRate = next;
  };
  const done = total ? Math.min(1, position / total) : 0;
  const once = <span className="grid size-5 shrink-0 place-items-center rounded-full border border-current text-[11px] font-bold" aria-hidden="true">1</span>;

  return (
    <div className="grid grid-cols-[auto_auto_minmax(0,1fr)] items-center gap-2" data-testid="voice-message">
      <span className="relative">
        <UserAvatar src={message.avatar_url} name={message.display_name} />
        <span className="absolute -bottom-1 -right-1 grid size-4 place-items-center rounded-full bg-call text-call-foreground"><Mic className="size-2.5" /></span>
      </span>
      {access === "play" ? (
        <button type="button" onClick={() => void toggle()} aria-label={t(status === "playing" ? "community.voiceStop" : "community.voicePlay")}
          className="grid size-10 place-items-center rounded-full bg-call text-call-foreground focus-visible:outline-2 focus-visible:outline-primary">
          {status === "loading" ? <LoaderCircle className="size-5 animate-spin" /> : status === "playing" ? <Pause className="size-5" /> : <Play className="size-5" />}
        </button>
      ) : <span className="grid size-10 place-items-center">{once}</span>}
      {access === "play" ? (
        <div className="min-w-0">
          <div className="flex h-7 cursor-pointer items-center gap-[2px]" onClick={seek} aria-hidden="true">
            {peaks.map((peak, index) => (
              <span key={index} className={`w-[3px] shrink-0 rounded-full bg-current ${index / peaks.length < done ? "" : "opacity-40"}`} style={{ height: `${4 + Math.round(peak * 0.2)}px` }} />
            ))}
          </div>
          <div className="flex items-center gap-2 text-xs">
            <span className="tabular-nums">{formatDuration(status === "playing" || status === "paused" ? position : total)}</span>
            {message.view_once && <span className="flex items-center gap-1 opacity-80">{once}{t("community.voiceOnce")}</span>}
            {audio.current && !message.view_once && (
              <button type="button" onClick={nextRate} aria-label={t("community.voiceSpeed")} className="rounded-full border border-current px-2 font-semibold focus-visible:outline-2 focus-visible:outline-primary">{rate}x</button>
            )}
          </div>
        </div>
      ) : (
        <div className="min-w-0 text-sm">
          <p className="font-medium">{t(access === "opened" ? "community.voiceOpened" : "community.voiceOnce")}</p>
          <p className="text-xs opacity-80">{t("community.voiceMessage")} · {formatDuration(total)}</p>
        </div>
      )}
    </div>
  );
}
