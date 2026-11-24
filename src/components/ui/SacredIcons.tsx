/**
 * BIBLE LIGHT sacred icon set — custom duotone SVGs.
 * Colors come only from currentColor (stroke) and the gold token (glow/fill),
 * so every icon follows the light/dark theme.
 */
import type { SVGProps } from "react";

type P = SVGProps<SVGSVGElement> & { size?: number };

function Base({ size = 28, children, ...rest }: P & { children: React.ReactNode }) {
  return (
    <svg
      width={size}
      height={size}
      viewBox="0 0 32 32"
      fill="none"
      stroke="currentColor"
      strokeWidth={1.5}
      strokeLinecap="round"
      strokeLinejoin="round"
      aria-hidden="true"
      className="sacred-icon"
      {...rest}
    >
      {children}
    </svg>
  );
}

const glow = "var(--color-gold)";

/** Open book receiving light. */
export const IconBible = (p: P) => (
  <Base {...p}>
    <path className="sacred-ray" d="M16 3v4M10 5l1.5 3M22 5l-1.5 3" stroke={glow} />
    <path d="M16 11c-3-2-7-2.4-11-1.6v15c4-.8 8-.4 11 1.6 3-2 7-2.4 11-1.6v-15c-4-.8-8-.4-11 1.6Z" />
    <path d="M16 11v15" />
    <path d="M16 11c-3-2-7-2.4-11-1.6v15c4-.8 8-.4 11 1.6Z" fill={glow} fillOpacity={0.14} stroke="none" />
  </Base>
);

/** Path ascending toward light. */
export const IconPlan = (p: P) => (
  <Base {...p}>
    <circle cx="24" cy="7" r="3" fill={glow} fillOpacity={0.3} stroke={glow} />
    <path d="M5 27c5 0 4-6 9-6s3-6 8-6" />
    <circle cx="5" cy="27" r="1.4" fill="currentColor" />
    <circle cx="14" cy="21" r="1.4" fill="currentColor" />
    <circle cx="22" cy="15" r="1.4" fill={glow} stroke={glow} />
  </Base>
);

/** Constellation of readers forming a crown. */
export const IconCommunity = (p: P) => (
  <Base {...p}>
    <path d="M5 22 8 11l5 6 3-9 3 9 5-6 3 11Z" fill={glow} fillOpacity={0.12} />
    <circle cx="8" cy="11" r="1.5" fill={glow} stroke={glow} />
    <circle cx="16" cy="8" r="1.5" fill={glow} stroke={glow} />
    <circle cx="24" cy="11" r="1.5" fill={glow} stroke={glow} />
    <path d="M6 26h20" />
  </Base>
);

/** Compass over ancient terrain. */
export const IconPlaces = (p: P) => (
  <Base {...p}>
    <path d="M3 25c4-3 6-1 9-4s6-2 8 0 5 2 9-1" opacity={0.6} />
    <circle cx="16" cy="13" r="8" />
    <path d="m16 7 2.4 6L16 19l-2.4-6Z" fill={glow} fillOpacity={0.35} stroke={glow} />
  </Base>
);

/** Codex with Hebrew/Greek glyph. */
export const IconDictionary = (p: P) => (
  <Base {...p}>
    <rect x="7" y="4" width="18" height="24" rx="2" />
    <path d="M11 4v24" />
    <text x="18" y="19" textAnchor="middle" fontSize="10" fontFamily="serif" fill={glow} stroke="none">
      א
    </text>
  </Base>
);

/** Oil lamp of wisdom. */
export const IconCommentary = (p: P) => (
  <Base {...p}>
    <path className="sacred-flame" d="M23 4c2 2.4 2 4.4 0 6-2-1.6-2-3.6 0-6Z" fill={glow} fillOpacity={0.6} stroke={glow} />
    <path d="M4 18c0 4 4 6 10 6s9-2 11-6l-3-3H8c-2 0-4 1-4 3Z" />
    <path d="M22 15c1-1 1-2 1-4" />
    <path d="M10 28h8" />
  </Base>
);

/** Laurel crest for the Academy. */
export const IconAcademy = (p: P) => (
  <Base {...p}>
    <path d="M16 6 26 11l-10 5L6 11Z" fill={glow} fillOpacity={0.2} stroke={glow} />
    <path d="M10 13.5V19c0 2 3 3.5 6 3.5s6-1.5 6-3.5v-5.5" />
    <path d="M6 22c1 3 3 5 6 6M26 22c-1 3-3 5-6 6" opacity={0.7} />
  </Base>
);

/** Revealed word — radiant seal. */
export const IconVerse = (p: P) => (
  <Base {...p}>
    <circle cx="16" cy="16" r="6" fill={glow} fillOpacity={0.25} stroke={glow} />
    <path className="sacred-ray" d="M16 3v4M16 25v4M3 16h4M25 16h4M7 7l2.8 2.8M22.2 22.2 25 25M25 7l-2.8 2.8M9.8 22.2 7 25" />
  </Base>
);

/** Harp / meditation. */
export const IconMeditation = (p: P) => (
  <Base {...p}>
    <path d="M8 27V6c8 0 14 6 16 14l-16 7" />
    <path d="M12 9v15M16 11v11M20 15v6" opacity={0.7} />
    <circle cx="26" cy="7" r="2" fill={glow} stroke={glow} />
  </Base>
);
