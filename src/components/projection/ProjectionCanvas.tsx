import { DEFAULT_PROJECTION_SETTINGS, SOLID_BACKDROPS } from "@/lib/projection";
import type { ProjectionFrame } from "@/lib/projection-sync";

/** Output-only renderer: it deliberately has no controls or interactive children. */
export function ProjectionCanvas({ frame }: { frame: ProjectionFrame }) {
  const settings = frame.settings;
  const solidBackdrop = SOLID_BACKDROPS.find((s) => s.id === settings.bgId);
  const fontClass = settings.font === "display" ? "font-display" : settings.font === "sans" ? "font-sans" : "scripture";
  return <div className="projection-stage relative h-full w-full overflow-hidden select-none [container-type:size]">
      {/* Backdrop layer */}
      {solidBackdrop ? (
        <div aria-hidden className="absolute inset-0" style={{ background: solidBackdrop.css }} />
      ) : (
        <img
          src={settings.bgUrl || DEFAULT_PROJECTION_SETTINGS.bgUrl}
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
        className="projection-blackout absolute inset-0 transition-opacity duration-300"
        style={{ opacity: frame.blackout ? 1 : settings.overlay }}
      />

      
      <main className="relative z-10 flex h-full items-center justify-center p-[4cqw]">
        {!frame.blackout && !frame.clearText && (
          <div
            className={`w-full max-w-6xl transition-all duration-300 ${
              settings.align === "center" ? "text-center" : "text-left"
            }`}
          >
            {frame.secondText ? (
              <div className="grid grid-cols-2 gap-[3cqw]">
                <div className="space-y-[1cqw]">
                  <p className="projection-ref text-[1cqw] font-semibold uppercase opacity-90">{frame.translation}</p>
                  <p
                    className={`projection-text leading-snug ${fontClass}`}
                    style={{ fontSize: `${settings.fontSize * 0.72 / 12.8}cqw` }}
                  >
                    {frame.text}
                  </p>
                </div>
                <div className="space-y-[1cqw]">
                  <p className="projection-ref text-[1cqw] font-semibold uppercase opacity-90">{frame.secondTranslation}</p>
                  <p
                    className={`projection-text leading-snug ${fontClass}`}
                    style={{ fontSize: `${settings.fontSize * 0.72 / 12.8}cqw` }}
                  >
                    {frame.secondText}
                  </p>
                </div>
              </div>
            ) : (
              <p
                className={`projection-text leading-snug ${fontClass}`}
                style={{ fontSize: `${settings.fontSize / 12.8}cqw` }}
              >
                {frame.text}
              </p>
            )}

            {settings.showRef && (
              <p className="projection-ref mt-[2cqw] font-display text-[2.3cqw]">
                {frame.reference}
                {!frame.secondText && <span className="ml-[0.6cqw] text-[1.1cqw] uppercase opacity-80">· {frame.translation}</span>}
              </p>
            )}
          </div>
        )}
      </main>

    </div>;
}
