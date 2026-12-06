import { describe, expect, it } from "vitest";
import { PROJECTION_FONTS } from "./projection-fonts";
import { DEFAULT_PROJECTION_SETTINGS } from "./projection";
import { projectionFrameSchema } from "./projection-sync";

describe("Projection font catalog", () => {
  it("offers the ten agreed fonts and accepts each in saved and transmitted frames", () => {
    expect(PROJECTION_FONTS).toEqual([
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
    ]);
    for (const font of PROJECTION_FONTS) {
      const result = projectionFrameSchema.parse({
        text: "Jean 3:16",
        secondText: "",
        reference: "Jean 3:16",
        translation: "LSG",
        secondTranslation: "",
        blackout: false,
        clearText: false,
        settings: { ...DEFAULT_PROJECTION_SETTINGS, font },
      });
      expect(result.settings.font).toBe(font);
    }
  });
});
