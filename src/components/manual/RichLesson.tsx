import { useState } from "react";
import { Dialog, DialogContent, DialogTitle } from "@/components/ui/dialog";
import { useI18n } from "@/i18n/I18nProvider";

/** Course visuals are embedded as `[[img:URL|caption]]` lines inside chapter text. */
const IMG = /^\[\[img:([^|\]]+)\|?([^\]]*)\]\]$/;

export function lessonSpeechParagraphs(content: string): string[] {
  return content.split(/\n+/).map((x) => x.trim().replace(/^(## |> )/, "")).filter((x) => x && !IMG.test(x) && !x.startsWith("|"));
}

/** A paragraph that opens the share sheet on a tap, without disturbing a text selection in progress. */
export function tapProps(onTap: () => void) {
  return {
    role: "button" as const,
    tabIndex: 0,
    onClick: () => { if (!window.getSelection()?.toString().trim()) onTap(); },
    onKeyDown: (e: { key: string; preventDefault: () => void }) => { if (e.key === "Enter" || e.key === " ") { e.preventDefault(); onTap(); } },
  };
}
export const TAPPED = "bg-accent/60";

/** A block whose every line is `| cell | cell |` is a table (chronologies, comparisons). */
const isTable = (b: string) => b.split("\n").every((l) => l.trim().startsWith("|"));

function LessonTable({ block }: { block: string }) {
  const rows = block.split("\n").map((l) => l.trim().replace(/^\||\|$/g, "").split("|").map((c) => c.trim()));
  return (
    <div className="my-6 overflow-x-auto rounded-xl border border-border bg-card">
      <table className="w-full border-collapse text-left text-sm leading-6">
        <tbody>
          {rows.map((cells, r) => (
            <tr key={r} className="border-b border-border last:border-0 odd:bg-muted/50">
              {cells.map((c, k) => <td key={k} className={`px-3 py-2 align-top ${k === 0 ? "font-medium" : "whitespace-nowrap tabular-nums text-muted-foreground"}`}>{c}</td>)}
            </tr>
          ))}
        </tbody>
      </table>
    </div>
  );
}

type Props = { content: string; selected?: number | null; onSelect?: (index: number, text: string) => void };

export function RichLesson({ content, selected, onSelect }: Props) {
  const { t } = useI18n();
  const [zoom, setZoom] = useState<{ src: string; alt: string } | null>(null);
  const blocks = content.split(/\n{2,}/).map((x) => x.trim()).filter(Boolean);
  return (
    <div className="mt-6 break-words text-[17px] leading-8">
      {blocks.map((b, i) => {
        const m = IMG.exec(b);
        if (!m && b.startsWith("## ")) return <h3 key={i} className="mb-3 mt-8 text-lg font-semibold text-primary">{b.slice(3)}</h3>;
        if (!m && isTable(b)) return <LessonTable key={i} block={b} />;
        const tap = onSelect ? tapProps(() => onSelect(i, b.replace(/^> /, ""))) : {};
        const on = selected === i;
        if (!m && b.startsWith("> ")) return <blockquote key={i} {...tap} aria-pressed={onSelect ? on : undefined} className={`my-5 rounded-lg border-l-4 border-gold px-4 py-3 text-base leading-7 transition-colors ${on ? TAPPED : "bg-muted"} ${onSelect ? "cursor-pointer" : ""}`}>{b.slice(2)}</blockquote>;
        if (!m) return <p key={i} {...tap} aria-pressed={onSelect ? on : undefined} className={`-mx-2 mb-4 whitespace-pre-line rounded-lg px-2 transition-colors ${on ? TAPPED : ""} ${onSelect ? "cursor-pointer" : ""}`}>{b}</p>;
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
