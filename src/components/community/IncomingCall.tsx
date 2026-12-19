import { useEffect, useRef, useState } from "react";
import { useNavigate, useRouterState } from "@tanstack/react-router";
import { Phone, PhoneOff } from "lucide-react";
import { UserAvatar } from "@/components/profile/UserAvatar";
import { useI18n } from "@/i18n/I18nProvider";
import { useAuth } from "@/hooks/useAuth";
import { listIncomingSessions, nextRing, type IncomingSession } from "@/lib/community";

const HANDLED_KEY = "bible-light.community-rings";
const CHECK_MS = 8000;
const RING_MS = 45000;

function handledIds(): string[] {
  try { return JSON.parse(sessionStorage.getItem(HANDLED_KEY) ?? "[]") as string[]; } catch { return []; }
}
function markHandled(id: string) {
  try { sessionStorage.setItem(HANDLED_KEY, JSON.stringify([...handledIds(), id].slice(-100))); } catch { /* storage is optional */ }
}

/** A two-tone ring made by the device itself, so no sound file has to be downloaded. */
function startRingtone() {
  let created: AudioContext;
  try { created = new AudioContext(); } catch { return () => {}; }
  const audio = created;
  const gain = audio.createGain();
  gain.gain.value = 0;
  gain.connect(audio.destination);
  const tones = [440, 480].map((frequency) => {
    const tone = audio.createOscillator();
    tone.frequency.value = frequency;
    tone.connect(gain);
    tone.start();
    return tone;
  });
  const ring = () => {
    const now = audio.currentTime;
    gain.gain.cancelScheduledValues(now);
    gain.gain.setValueAtTime(0.0001, now);
    gain.gain.linearRampToValueAtTime(0.25, now + 0.05);
    gain.gain.setValueAtTime(0.25, now + 0.9);
    gain.gain.linearRampToValueAtTime(0.0001, now + 1);
    try { navigator.vibrate?.([400, 200, 400]); } catch { /* vibration is optional */ }
  };
  void audio.resume().catch(() => {});
  ring();
  const timer = setInterval(ring, 3000);
  return () => {
    clearInterval(timer);
    for (const tone of tones) { try { tone.stop(); } catch { /* already stopped */ } }
    void audio.close().catch(() => {});
    try { navigator.vibrate?.(0); } catch { /* vibration is optional */ }
  };
}

/** Full-screen incoming call when a moderator starts a session in one of the person's communities. */
export function IncomingCall() {
  const { t } = useI18n();
  const { user } = useAuth();
  const navigate = useNavigate();
  const pathname = useRouterState({ select: (s) => s.location.pathname });
  const path = useRef(pathname);
  path.current = pathname;
  const [ringing, setRinging] = useState<IncomingSession | null>(null);
  const userId = user?.id;

  useEffect(() => {
    if (!userId) { setRinging(null); return; }
    let stopped = false;
    const check = async () => {
      if (document.visibilityState !== "visible") return;
      const list = await listIncomingSessions().catch(() => null);
      if (stopped || !list) return;
      setRinging((current) => {
        // The caller ended the session: stop ringing.
        if (current) return list.some((item) => item.session.id === current.session.id) ? current : null;
        return nextRing(list, new Set(handledIds()), path.current);
      });
    };
    void check();
    const timer = setInterval(() => void check(), CHECK_MS);
    const onVisible = () => void check();
    document.addEventListener("visibilitychange", onVisible);
    return () => { stopped = true; clearInterval(timer); document.removeEventListener("visibilitychange", onVisible); };
  }, [userId]);

  const sessionId = ringing?.session.id;
  useEffect(() => {
    if (!sessionId) return;
    const stop = startRingtone();
    const timeout = setTimeout(() => { markHandled(sessionId); setRinging(null); }, RING_MS);
    return () => { stop(); clearTimeout(timeout); };
  }, [sessionId]);

  if (!ringing) return null;
  const { session } = ringing;
  const close = () => { markHandled(session.id); setRinging(null); };
  const answer = () => {
    close();
    if (session.kind === "voice") void navigate({ to: "/appels/$code", params: { code: session.code } });
    else void navigate({ to: "/live/$code", params: { code: session.code } });
  };

  return (
    <div role="alertdialog" aria-modal="true" aria-label={ringing.name}
      className="fixed inset-0 z-[80] flex flex-col items-center justify-between bg-primary px-6 py-16 text-primary-foreground">
      <div className="flex flex-col items-center gap-4 text-center">
        <p className="text-sm font-semibold uppercase tracking-widest opacity-80">{t(session.kind === "voice" ? "community.incomingVoice" : "community.incomingLive")}</p>
        <span className="motion-safe:animate-pulse"><UserAvatar src={ringing.avatar} name={ringing.name} size="lg" /></span>
        <h2 className="font-display text-3xl font-semibold">{ringing.name}</h2>
        <p className="opacity-90">{t("community.incomingFrom").replace("{name}", session.started_by_name)}</p>
      </div>
      <div className="flex w-full max-w-xs items-start justify-between">
        <button type="button" onClick={close} className="flex flex-col items-center gap-2 text-sm font-semibold focus-visible:outline-2 focus-visible:outline-primary-foreground">
          <span className="grid size-16 place-items-center rounded-full bg-live text-live-foreground"><PhoneOff /></span>
          {t("community.ignore")}
        </button>
        <button type="button" onClick={answer} className="flex flex-col items-center gap-2 text-sm font-semibold focus-visible:outline-2 focus-visible:outline-primary-foreground">
          <span className="grid size-16 place-items-center rounded-full bg-call text-call-foreground motion-safe:animate-pulse"><Phone /></span>
          {t("community.answer")}
        </button>
      </div>
    </div>
  );
}
