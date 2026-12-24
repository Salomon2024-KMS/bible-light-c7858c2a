import { useEffect, useRef, useState } from "react";
import * as Dialog from "@radix-ui/react-dialog";
import { ChevronLeft, ChevronRight, X } from "lucide-react";
import { useI18n } from "@/i18n/I18nProvider";
import { MANIFESTO_FATHERS, MANIFESTO_KEY, MANIFESTO_STEPS, manifestoAccepted, manifestoStep } from "@/lib/manifesto";

/** Seven sequential pages; only the final button of the last page completes the reading. */
export function FoundersManifesto({ onDone, review = false }: { onDone: () => void; review?: boolean }) {
  const { t } = useI18n();
  const [step, setStep] = useState(0);
  const scroller = useRef<HTMLDivElement>(null);
  const last = step === MANIFESTO_STEPS - 1;
  const father = step > 0 && !last ? MANIFESTO_FATHERS[step - 1] : undefined;
  const go = (direction: -1 | 1) => setStep((current) => manifestoStep(current, direction));

  useEffect(() => { scroller.current?.scrollTo({ top: 0 }); }, [step]);

  return (
    <Dialog.Root open onOpenChange={(value) => { if (!value && review) onDone(); }}>
    <Dialog.Portal>
    <Dialog.Content aria-describedby={undefined} data-testid="manifesto" className="manifesto" onEscapeKeyDown={(event) => { if (!review) event.preventDefault(); }}>
      <Dialog.Title className="sr-only">{t("manifesto.eyebrow")}</Dialog.Title>
      <header className="manifesto-head">
        <div className="manifesto-steps" aria-hidden="true">
          {Array.from({ length: MANIFESTO_STEPS }, (_, index) => <span key={index} data-done={index <= step ? "" : undefined} />)}
        </div>
        <p className="manifesto-count" aria-live="polite">{t("manifesto.step")} {step + 1} / {MANIFESTO_STEPS}</p>
        {review && <button type="button" className="manifesto-close" aria-label={t("manifesto.close")} onClick={onDone}><X className="size-5" /></button>}
      </header>
      <div ref={scroller} className="manifesto-scroll">
        <article key={step} className="manifesto-page">
          {step === 0 && <>
            <p className="manifesto-eyebrow">{t("manifesto.eyebrow")}</p>
            <h2 className="manifesto-title">{t("manifesto.title")}</h2>
            <div className="manifesto-rule" aria-hidden="true" />
            {(["manifesto.prologue.1", "manifesto.prologue.2", "manifesto.prologue.3", "manifesto.prologue.4"] as const).map((key) => <p key={key} className="manifesto-text">{t(key)}</p>)}
            <p className="manifesto-seed">{t("manifesto.prologue.5")}</p>
          </>}
          {father && <>
            <div className="manifesto-medallion">
              <img src={father.portrait} alt={t(`manifesto.${father.key}.name`)} width={320} height={320} style={{ objectPosition: father.position }} />
            </div>
            <h2 className="manifesto-name">{t(`manifesto.${father.key}.name`)}</h2>
            <p className="manifesto-theme">{t(`manifesto.${father.key}.theme`)}</p>
            <blockquote className="manifesto-quote">{t(`manifesto.${father.key}.quote`)}</blockquote>
            <p className="manifesto-text">{t(`manifesto.${father.key}.body`)}</p>
            <div className="manifesto-impact">
              <p className="manifesto-impact-label">{t("manifesto.impactLabel")}</p>
              <p>{t(`manifesto.${father.key}.impact`)}</p>
            </div>
          </>}
          {last && <>
            <p className="manifesto-eyebrow">{t("manifesto.eyebrow")}</p>
            <h2 className="manifesto-title">{t("manifesto.final.title")}</h2>
            <div className="manifesto-rule" aria-hidden="true" />
            <p className="manifesto-text">{t("manifesto.final.1")}</p>
            <p className="manifesto-seed">{t("manifesto.final.2")}</p>
          </>}
        </article>
      </div>
      <footer className={`manifesto-foot ${last ? "manifesto-foot-last" : ""}`}>
        <button type="button" className="manifesto-back" disabled={step === 0} onClick={() => go(-1)}>
          <ChevronLeft className="size-4" aria-hidden="true" />{t("manifesto.previous")}
        </button>
        {last
          ? <button type="button" className="manifesto-next" onClick={onDone}>{t("manifesto.enter")}</button>
          : <button type="button" className="manifesto-next" onClick={() => go(1)}>{t("manifesto.next")}<ChevronRight className="size-4" aria-hidden="true" /></button>}
      </footer>
    </Dialog.Content>
    </Dialog.Portal>
    </Dialog.Root>
  );
}

/** Shown once, under the opening animation, until the reader crosses the threshold. */
export function ManifestoGate() {
  const [open, setOpen] = useState(false);
  const [openingDone, setOpeningDone] = useState(false);
  useEffect(() => {
    try { setOpen(!manifestoAccepted(localStorage)); } catch { setOpen(false); }
    const check = () => setOpeningDone(document.documentElement.hasAttribute("data-splash-seen"));
    check();
    const observer = new MutationObserver(check);
    observer.observe(document.documentElement, { attributes: true, attributeFilter: ["data-splash-seen"] });
    return () => observer.disconnect();
  }, []);
  if (!open || !openingDone) return null;
  return <FoundersManifesto onDone={() => {
    try { localStorage.setItem(MANIFESTO_KEY, "1"); } catch { /* Storage can be disabled by the visitor. */ }
    setOpen(false);
  }} />;
}
