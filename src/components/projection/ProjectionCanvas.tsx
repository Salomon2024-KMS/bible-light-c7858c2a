import { visualUrl } from "@/lib/visual-url";
import { useEffect, useRef, useState, type CSSProperties } from "react";
import {
  DEFAULT_PROJECTION_SETTINGS,
  SOLID_BACKDROPS,
  projectionPresentation,
} from "@/lib/projection";
import type { ProjectionFrame } from "@/lib/projection-sync";
import { useI18n } from "@/i18n/I18nProvider";
import logo from "@/assets/bible-light-logo.png.asset.json";

/** Output-only renderer: it deliberately has no controls or interactive children. */
export function ProjectionCanvas({ frame }: { frame: ProjectionFrame }) {
  const { t } = useI18n();
  const settings = frame.settings;
  const presentation = projectionPresentation(settings, frame.blackout);
  const stageRef = useRef<HTMLDivElement>(null);
  const textRef = useRef<HTMLDivElement>(null);
  const [scale, setScale] = useState(1);
  useEffect(() => {
    setScale(1);
    if (frame.blackout || frame.clearText) return;
    const stage = stageRef.current;
    const content = textRef.current;
    if (!stage || !content) return;
    const fit = () => {
      const available = stage.clientHeight * (presentation.lowerThird ? 0.4 : 0.84);
      const paragraph = content.querySelector(".projection-text");
      if (available > 0 && content.scrollHeight > available + 1) {
        if (!paragraph) return;
        const baseSize =
          (settings.fontSize * (frame.secondText ? 0.72 : 1) * stage.clientWidth) / 1280;
        const renderedScale = Number.parseFloat(getComputedStyle(paragraph).fontSize) / baseSize;
        setScale(Math.max(0.05, ((renderedScale * available) / content.scrollHeight) * 0.97));
      }
    };
    const observer = new ResizeObserver(fit);
    observer.observe(stage);
    observer.observe(content);
    let active = true;
    void document.fonts.ready.then(() => {
      if (active) fit();
    });
    fit();
    return () => {
      active = false;
      observer.disconnect();
    };
  }, [
    presentation.lowerThird,
    frame.text,
    frame.secondText,
    frame.reference,
    frame.blackout,
    frame.clearText,
    settings.fontSize,
    settings.font,
  ]);
  const solidBackdrop = SOLID_BACKDROPS.find((s) => s.id === settings.bgId);
  const fontClass = `projection-font-${settings.font}`;
  return (
    <div
      ref={stageRef}
      style={
        {
          "--projection-text-color": settings.textColor ?? "var(--projection-text-default)",
        } as CSSProperties
      }
      className={`projection-stage projection-canvas relative h-full w-full overflow-hidden select-none [container-type:size] ${presentation.backdrop === "transparent" ? "projection-transparent" : presentation.backdrop === "chroma" ? "projection-chroma" : ""}`}
    >
      {/* Backdrop layer */}
      {presentation.backdrop !== "background" ? null : solidBackdrop ? (
        <div aria-hidden className="absolute inset-0" style={{ background: solidBackdrop.css }} />
      ) : (
        <img
          src={visualUrl(settings.bgUrl || DEFAULT_PROJECTION_SETTINGS.bgUrl)}
          alt=""
          aria-hidden
          className="absolute inset-0 h-full w-full object-cover transition-all duration-500"
          style={{
            filter: settings.blur > 0 ? `blur(${settings.blur}px)` : undefined,
            transform: settings.blur > 0 ? "scale(1.06)" : undefined,
          }}
        />
      )}

      {/* Adjustable dark scrim */}
      <div
        aria-hidden
        className="projection-blackout absolute inset-0"
        style={{ opacity: presentation.overlay }}
      />

      <main
        className={`relative z-10 flex h-full justify-center ${presentation.lowerThird ? "items-end p-[2cqw]" : "items-center p-[4cqw]"}`}
      >
        {!frame.blackout && !frame.clearText && (
          <div
            ref={textRef}
            className={`w-full max-w-6xl ${
              settings.align === "center" ? "text-center" : "text-left"
            }`}
          >
            {frame.secondText ? (
              <div className="relative grid grid-cols-2 gap-[3cqw]">
                <div
                  aria-hidden
                  className="projection-version-divider absolute bottom-[1cqw] left-1/2 top-[1cqw] w-px -translate-x-1/2"
                />
                <div className="space-y-[1cqw]">
                  <p className="projection-ref text-[1cqw] font-semibold uppercase opacity-90">
                    {frame.translation}
                  </p>
                  <p
                    className={`projection-text whitespace-pre-wrap leading-snug ${fontClass}`}
                    style={{ fontSize: `${(settings.fontSize * 0.72 * scale) / 12.8}cqw` }}
                  >
                    {frame.text}
                  </p>
                </div>
                <div className="space-y-[1cqw]">
                  <p className="projection-ref text-[1cqw] font-semibold uppercase opacity-90">
                    {frame.secondTranslation}
                  </p>
                  <p
                    className={`projection-text whitespace-pre-wrap leading-snug ${fontClass}`}
                    style={{ fontSize: `${(settings.fontSize * 0.72 * scale) / 12.8}cqw` }}
                  >
                    {frame.secondText}
                  </p>
                </div>
              </div>
            ) : (
              <p
                className={`projection-text whitespace-pre-wrap leading-snug ${fontClass}`}
                style={{ fontSize: `${(settings.fontSize * scale) / 12.8}cqw` }}
              >
                {frame.text}
              </p>
            )}

            {settings.showRef && (
              <p
                className="projection-ref mt-[1cqw] font-display"
                style={{ fontSize: `${2.3 * scale}cqw` }}
              >
                {frame.reference}
                {!frame.secondText && frame.translation && (
                  <span className="ml-[0.6cqw] text-[1.1cqw] uppercase opacity-80">
                    · {frame.translation}
                  </span>
                )}
              </p>
            )}
          </div>
        )}
      </main>

      {!frame.blackout && !frame.clearText && (
        <div
          aria-hidden
          className="projection-source pointer-events-none absolute bottom-[1.4cqw] right-[1.8cqw] z-20 flex items-center gap-[0.5cqw] opacity-80"
          style={{ fontSize: "1.05cqw" }}
        >
          <img src={logo.url} alt="" className="h-[1.9cqw] w-[1.9cqw] rounded-full object-cover" />
          <span className="font-semibold tracking-wide">{t("brand.source")}</span>
        </div>
      )}
    </div>
  );
}
