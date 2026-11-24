import { Fragment } from "react";

/** Renders text where Strong references (G1234 / H1234) become clickable. */
export function StrongText({ text, onOpen }: { text: string; onOpen: (id: string) => void }) {
  const parts = text.split(/\b([GH]\d{1,4})\b/g);
  return (
    <>
      {parts.map((p, i) =>
        /^[GH]\d+$/.test(p) ? (
          <button key={i} type="button" onClick={() => onOpen(p)} className="font-semibold text-gold underline-offset-2 hover:underline">
            {p}
          </button>
        ) : (
          <Fragment key={i}>{p}</Fragment>
        ),
      )}
    </>
  );
}
