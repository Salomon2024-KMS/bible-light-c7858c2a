import { tokenize } from "@/lib/bible";

/** Strong-tagged verse: tagged words are tappable and open the word study. */
export function KjvTokens({ raw, onWord }: { raw: string; onWord: (id: string) => void }) {
  return (
    <>
      {tokenize(raw).map((tok, i) =>
        tok.strongs.length ? (
          <span
            key={i}
            role="button"
            tabIndex={0}
            onClick={(e) => {
              e.stopPropagation();
              onWord(tok.strongs[0]!);
            }}
            onKeyDown={(e) => {
              if (e.key === "Enter") {
                e.stopPropagation();
                onWord(tok.strongs[0]!);
              }
            }}
            className="cursor-pointer rounded-sm decoration-gold/50 decoration-dotted underline-offset-4 hover:bg-accent hover:underline"
          >
            {tok.text}
          </span>
        ) : (
          <span key={i}>{tok.text}</span>
        ),
      )}
    </>
  );
}
