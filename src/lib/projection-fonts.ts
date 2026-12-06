/** Stable IDs retain compatibility with existing saved programs and live frames. */
export const PROJECTION_FONTS = [
  "serif",
  "garamond",
  "cinzel",
  "playfair",
  "merriweather",
  "sans",
  "montserrat",
  "inter",
  "oswald",
  "display",
] as const;
export type ProjectionFont = (typeof PROJECTION_FONTS)[number];
