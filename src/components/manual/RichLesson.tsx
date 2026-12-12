import { useState } from "react";
import { Dialog, DialogContent, DialogTitle } from "@/components/ui/dialog";
import { useI18n } from "@/i18n/I18nProvider";

/** Course visuals are embedded as `[[img:URL|caption]]` lines inside chapter text. */
const IMG = /^\[\[img:([^|\]]+)\|?([^\]]*)\]\]$/;

export function lessonSpeechParagraphs(content: string): string[] {
  return content.split(/\n+/).map((x) => x.trim().replace(/^## /, "")).filter((x) => x && !IMG.test(x));
}

export function RichLesson({ content }: { content: string }) {
  const { t } = useI18n();
  const [zoom, setZoom] = useState<{ src: string; alt: string } | null>(null);
  const blocks = content.split(/\n{2,}/).map((x) => x.trim()).filter(Boolean);
  return (
    <div className="mt-6 break-words text-[17px] leading-8">
      {blocks.map((b, i) => {
        const m = IMG.exec(b);
        if (!m && b.startsWith("## ")) return <h3 key={i} className="mb-3 mt-8 text-lg font-semibold text-primary">{b.slice(3)}</h3>;
        if (!m) return <p key={i} className="mb-4 whitespace-pre-line">{b}</p>;
        const src = m[1]!; const alt = m[2] ?? "";
        return (
          <figure key={i} className="my-6">
            <button type="button" onClick={() => setZoom({ src, alt })} aria-label={t("lesson.zoom")} className="block w-full overflow-hidden rounded-xl border border-border bg-white shadow-sm">
              <img src={src} alt={alt} loading="lazy" decoding="async" className="h-auto w-full" />
            </button>
            <figcaption className="mt-2 text-center text-xs text-muted-foreground">{t("lesson.zoom")}</figcaption>
          </figure>
        );
      })}
      <Dialog open={!!zoom} onOpenChange={(o) => !o && setZoom(null)}>
        <DialogContent className="max-h-[92vh] max-w-[96vw] overflow-auto bg-white p-2 sm:max-w-5xl">
          <DialogTitle className="sr-only">{zoom?.alt || t("lesson.zoom")}</DialogTitle>
          {zoom ? <img src={zoom.src} alt={zoom.alt} className="h-auto w-full min-w-[640px] sm:min-w-0" /> : null}
        </DialogContent>
      </Dialog>
    </div>
  );
}
