import { useState } from "react";
import { Mic } from "lucide-react";
import { toast } from "sonner";
import { useI18n } from "@/i18n/I18nProvider";

type Rec = { lang: string; interimResults: boolean; onresult: (e: { results: { 0: { transcript: string } }[] }) => void; onend: () => void; onerror: () => void; start: () => void };
const LANGS: Record<string, string> = { fr: "fr-FR", en: "en-US", es: "es-ES", pt: "pt-BR", sw: "sw-KE", ln: "fr-FR", kg: "fr-FR", lu: "fr-FR" };

/** Browser speech recognition: "Jean 3 verset 16" or "versets sur le pardon". */
export function VoiceButton({ onResult }: { onResult: (text: string) => void }) {
  const { t, locale } = useI18n();
  const [on, setOn] = useState(false);
  const start = () => {
    const W = window as unknown as { SpeechRecognition?: new () => Rec; webkitSpeechRecognition?: new () => Rec };
    const Ctor = W.SpeechRecognition ?? W.webkitSpeechRecognition;
    if (!Ctor) { toast.error(t("voice.unsupported")); return; }
    const r = new Ctor();
    r.lang = LANGS[locale] ?? "fr-FR";
    r.interimResults = false;
    r.onresult = (e) => onResult(e.results[0]?.[0]?.transcript ?? "");
    r.onend = () => setOn(false);
    r.onerror = () => { setOn(false); toast.error(t("voice.error")); };
    setOn(true);
    r.start();
  };
  return (
    <button type="button" onClick={start} aria-label={t("voice.search")} className={`rounded-full p-1.5 ${on ? "animate-pulse bg-primary text-primary-foreground" : "text-muted-foreground hover:text-foreground"}`}>
      <Mic className="h-4 w-4" />
    </button>
  );
}
