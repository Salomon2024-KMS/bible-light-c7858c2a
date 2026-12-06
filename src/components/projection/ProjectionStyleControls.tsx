import { useEffect, useState } from "react";
import { Button } from "@/components/ui/button";
import { Monitor, RectangleHorizontal } from "lucide-react";
import { useI18n } from "@/i18n/I18nProvider";
import type { ProjectionSettings, ProjectionFont, ProjectionAlign } from "@/lib/projection";
import { PROJECTION_FONTS } from "@/lib/projection-fonts";
export function ProjectionStyleControls({
  settings,
  onChangeSettings,
}: {
  settings: ProjectionSettings;
  onChangeSettings: (patch: Partial<ProjectionSettings>) => void;
}) {
  const { t } = useI18n();
  const [colors, setColors] = useState<Record<string, string>>({});
  useEffect(() => {
    const css = getComputedStyle(document.documentElement);
    setColors(
      Object.fromEntries(
        (["white", "ivory", "gold", "yellow", "amber", "sky"] as const).map((key) => [
          key,
          css.getPropertyValue(`--projection-text-${key === "white" ? "default" : key}`).trim(),
        ]),
      ),
    );
  }, []);
  return (
    <div className="space-y-1">
      <div className="space-y-1">
        <span className="text-xs opacity-80">{t("projection.layout")}</span>
        <div className="grid grid-cols-2 gap-2">
          {(["full", "lower-third"] as const).map((layout) => (
            <Button
              type="button"
              key={layout}
              variant="outline"
              aria-pressed={settings.layout === layout}
              onClick={() => onChangeSettings({ layout })}
              className={`h-8 min-h-8 whitespace-normal ${settings.layout === layout ? "border-gold ring-2 ring-gold" : ""}`}
            >
              {layout === "full" ? <Monitor /> : <RectangleHorizontal />}
              {t(layout === "full" ? "projection.fullLayout" : "projection.lowerThird")}
            </Button>
          ))}
        </div>
      </div>
      <label className="grid h-8 grid-cols-[1.05fr_1fr] items-center gap-3">
        <span className="flex justify-between text-xs opacity-80">
          <span>{t("projection.fontSize")}</span>
          <span>{settings.fontSize} px</span>
        </span>
        <input
          type="range"
          min={22}
          max={96}
          step={2}
          value={settings.fontSize}
          onChange={(e) => onChangeSettings({ fontSize: Number(e.target.value) })}
          className="h-5 w-full accent-gold"
        />
      </label>

      <label className="grid h-8 grid-cols-[1.05fr_1fr] items-center gap-3">
        <span className="flex justify-between text-xs opacity-80">
          <span>{t("projection.overlay")}</span>
          <span>{Math.round(settings.overlay * 100)}%</span>
        </span>
        <input
          type="range"
          min={0}
          max={90}
          step={5}
          value={Math.round(settings.overlay * 100)}
          onChange={(e) => onChangeSettings({ overlay: Number(e.target.value) / 100 })}
          className="h-5 w-full accent-gold"
        />
      </label>

      <label className="grid h-8 grid-cols-[1.05fr_1fr] items-center gap-3">
        <span className="flex justify-between text-xs opacity-80">
          <span>{t("projection.blur")}</span>
          <span>{settings.blur} px</span>
        </span>
        <input
          type="range"
          min={0}
          max={16}
          step={1}
          value={settings.blur}
          onChange={(e) => onChangeSettings({ blur: Number(e.target.value) })}
          className="h-5 w-full accent-gold"
        />
      </label>

      <div className="space-y-1">
        <span className="text-xs opacity-80">{t("projection.textColor")}</span>
        <div className="flex items-center gap-2">
          {(["white", "ivory", "gold", "yellow", "amber", "sky"] as const).map((color) => (
            <Button
              type="button"
              key={color}
              variant="outline"
              size="icon"
              title={t(`projection.color.${color}`)}
              aria-label={t(`projection.color.${color}`)}
              aria-pressed={
                Boolean(colors[color]) && (settings.textColor ?? colors["white"]) === colors[color]
              }
              className={`projection-color-swatch projection-swatch-${color} size-7 rounded-full border-border hover:bg-(--projection-swatch) ${(settings.textColor ?? colors["white"]) === colors[color] ? "ring-2 ring-gold ring-offset-2 ring-offset-background" : ""}`}
              onClick={(e) =>
                onChangeSettings({
                  textColor: getComputedStyle(e.currentTarget)
                    .getPropertyValue("--projection-swatch")
                    .trim(),
                })
              }
            />
          ))}
          <input
            type="color"
            aria-label={t("projection.customColor")}
            title={t("projection.customColor")}
            value={settings.textColor ?? "#ffffff"}
            onChange={(e) => onChangeSettings({ textColor: e.target.value })}
            className="h-7 w-8 cursor-pointer rounded border border-border bg-transparent p-0"
          />
        </div>
      </div>

      <div className="grid grid-cols-2 gap-2">
        <label className="min-w-0 space-y-1 text-xs">
          <span className="opacity-80">{t("projection.font")}</span>
          <select
            value={settings.font}
            aria-label={t("projection.font")}
            className="h-8 w-full rounded-md border border-border bg-background px-2 text-foreground"
            onChange={(e) => onChangeSettings({ font: e.target.value as ProjectionFont })}
          >
            {PROJECTION_FONTS.map((font) => (
              <option key={font} value={font} className={`projection-font-${font}`}>
                {t(`projection.font.${font}`)}
              </option>
            ))}
          </select>
        </label>
        <label className="min-w-0 space-y-1 text-xs">
          <span className="opacity-80">{t("projection.align")}</span>
          <select
            value={settings.align}
            aria-label={t("projection.align")}
            className="h-8 w-full rounded-md border border-border bg-background px-2 text-foreground"
            onChange={(e) => onChangeSettings({ align: e.target.value as ProjectionAlign })}
          >
            {(["center", "left"] as const).map((align) => (
              <option key={align} value={align}>
                {t(`projection.align.${align}`)}
              </option>
            ))}
          </select>
        </label>
      </div>

      <label className="flex items-center justify-between rounded-xl border border-border/30 px-2 py-1.5">
        <span className="text-xs">{t("projection.showRef")}</span>
        <input
          type="checkbox"
          checked={settings.showRef}
          onChange={(e) => onChangeSettings({ showRef: e.target.checked })}
          className="h-4 w-4 accent-gold"
        />
      </label>
    </div>
  );
}
