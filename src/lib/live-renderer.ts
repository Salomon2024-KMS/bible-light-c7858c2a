import { SOLID_BACKDROPS } from "./projection";
import { liveSceneFrame, type LiveScene } from "./live-scene";

/** Bound the layout by measured line widths, including unbroken words and both languages. */
export function liveTextLines(text: string, width: number, measure: (text: string) => number): string[] {
  return text.split("\n").flatMap((paragraph) => {
    const lines: string[] = [];
    let line = "";
    for (const word of paragraph.split(/\s+/)) {
      if (line && measure(`${line} ${word}`) > width) { lines.push(line); line = ""; }
      for (const char of `${line ? " " : ""}${word}`) {
        if (line && measure(line + char) > width) { lines.push(line); line = ""; }
        line += char;
      }
    }
    lines.push(line);
    return lines;
  });
}

function cover(ctx: CanvasRenderingContext2D, source: CanvasImageSource, sw: number, sh: number) {
  const { width, height } = ctx.canvas;
  const scale = Math.max(width / sw, height / sh);
  ctx.imageSmoothingEnabled = true; ctx.imageSmoothingQuality = "high";
  ctx.drawImage(source, (width - sw * scale) / 2, (height - sh * scale) / 2, sw * scale, sh * scale);
}

/** Shared pixels for Preview, Program and WebRTC; no operator DOM is ever captured. */
export function drawLiveScene(ctx: CanvasRenderingContext2D, scene: LiveScene, video: HTMLVideoElement,
  background: HTMLImageElement | undefined, tokens: { ink: string; black: string; font: string; source: string; logo: HTMLImageElement },
  inserted?: HTMLVideoElement | null) {
  drawBase(ctx, scene, video, background, tokens);
  const mode = scene.video ?? "off";
  if (mode === "off" || !inserted || inserted.readyState < 2 || !inserted.videoWidth) return;
  const { width: w, height: h } = ctx.canvas;
  if (mode === "full") { ctx.fillStyle = tokens.black; ctx.fillRect(0, 0, w, h); cover(ctx, inserted, inserted.videoWidth, inserted.videoHeight); return; }
  const pw = w * 0.32, ph = pw * inserted.videoHeight / inserted.videoWidth, m = w * 0.025;
  ctx.fillStyle = tokens.black; ctx.fillRect(w - pw - m - 3, m - 3, pw + 6, ph + 6);
  ctx.drawImage(inserted, w - pw - m, m, pw, ph);
}

function drawBase(ctx: CanvasRenderingContext2D, scene: LiveScene, video: HTMLVideoElement,
  background: HTMLImageElement | undefined, tokens: { ink: string; black: string; font: string; source: string; logo: HTMLImageElement }) {
  const { width: w, height: h } = ctx.canvas;
  const frame = liveSceneFrame(scene);
  const settings = frame.settings;
  ctx.clearRect(0, 0, w, h);
  ctx.fillStyle = tokens.black;
  ctx.fillRect(0, 0, w, h);
  if (scene.kind === "slide" && scene.poster && background?.complete && background.naturalWidth) {
    const scale = Math.min(w / background.naturalWidth, h / background.naturalHeight);
    const pw = background.naturalWidth * scale, ph = background.naturalHeight * scale;
    ctx.drawImage(background, (w - pw) / 2, (h - ph) / 2, pw, ph);
    return;
  }
  if (scene.kind !== "slide" && video.readyState >= 2 && video.videoWidth) {
    cover(ctx, video, video.videoWidth, video.videoHeight);
  } else if (scene.kind === "slide") {
    const solid = SOLID_BACKDROPS.find((item) => item.id === settings.bgId);
    if (solid) {
      const colors = solid.css.match(/#[\da-f]{6}/gi) ?? [];
      if (colors.length > 1) {
        const gradient = solid.css.startsWith("radial")
          ? ctx.createRadialGradient(w / 2, h * 0.3, 0, w / 2, h * 0.3, w * 0.65)
          : ctx.createLinearGradient(0, 0, w, h);
        colors.forEach((color, index) => gradient.addColorStop(index / (colors.length - 1), color));
        ctx.fillStyle = gradient;
      } else ctx.fillStyle = colors[0] ?? tokens.black;
      ctx.fillRect(0, 0, w, h);
    } else if (background?.complete && background.naturalWidth) {
      ctx.save();
      ctx.filter = settings.blur ? `blur(${settings.blur}px)` : "none";
      cover(ctx, background, background.naturalWidth, background.naturalHeight);
      ctx.restore();
    }
    ctx.fillStyle = tokens.black;
    ctx.globalAlpha = settings.overlay;
    ctx.fillRect(0, 0, w, h);
    ctx.globalAlpha = 1;
  }
  if (frame.clearText) return;
  const second = frame.secondText;
  const padding = w * 0.04;
  const columnWidth = second ? (w - padding * 3) / 2 : w - padding * 2;
  const maxHeight = h * (scene.kind === "lower" ? 0.34 : 0.78);
  let size = settings.fontSize * w / 1280 * (second ? 0.72 : 1);
  let primary: string[] = [], secondary: string[] = [];
  for (let i = 0; i < 50; i++) {
    ctx.font = `${size}px ${tokens.font}`;
    primary = liveTextLines(frame.text, columnWidth, (text) => ctx.measureText(text).width);
    secondary = second ? liveTextLines(second, columnWidth, (text) => ctx.measureText(text).width) : [];
    if ((Math.max(primary.length, secondary.length) + (second ? 1 : 0) + (settings.showRef ? 1.5 : 0)) * size * 1.3 <= maxHeight) break;
    size *= 0.94;
  }
  const lineHeight = size * 1.3;
  const textHeight = Math.max(primary.length, secondary.length) * lineHeight + (second ? lineHeight : 0);
  const y = scene.kind === "lower" ? h - textHeight - padding * 1.4 : (h - textHeight) / 2;
  if (scene.kind === "lower") {
    ctx.fillStyle = tokens.black;
    ctx.globalAlpha = 0.7;
    ctx.fillRect(0, y - padding / 2, w, h - y + padding / 2);
    ctx.globalAlpha = 1;
  }
  ctx.fillStyle = tokens.ink;
  ctx.textBaseline = "top";
  ctx.textAlign = settings.align;
  const column = (lines: string[], left: number, label: string) => {
    const x = left + (settings.align === "center" ? columnWidth / 2 : 0);
    ctx.font = `${size}px ${tokens.font}`;
    lines.forEach((line, index) => ctx.fillText(line, x, y + (index + (second ? 1 : 0)) * lineHeight));
    if (second) { ctx.font = `${size * 0.65}px ${tokens.font}`; ctx.fillText(label, x, y); }
  };
  column(primary, padding, frame.translation);
  if (second) {
    column(secondary, padding * 2 + columnWidth, frame.secondTranslation);
    ctx.globalAlpha = 0.45;
    ctx.fillRect(w / 2, y, 1, textHeight);
    ctx.globalAlpha = 1;
  }
  if (settings.showRef) {
    ctx.textAlign = settings.align;
    ctx.font = `${size * 0.72}px ${tokens.font}`;
    ctx.fillText(`${frame.reference}${!second && frame.translation ? ` · ${frame.translation}` : ""}`,
      settings.align === "center" ? w / 2 : padding, y + textHeight + size * 0.3, w - padding * 2);
  }
  ctx.textAlign = "right";
  ctx.font = `${w * 0.0105}px ${tokens.font}`;
  ctx.fillText(tokens.source, w - padding / 2, h - w * 0.026);
  if (tokens.logo.complete && tokens.logo.naturalWidth) {
    const logoSize = w * 0.019;
    ctx.drawImage(tokens.logo, w - padding / 2 - ctx.measureText(tokens.source).width - logoSize - w * 0.005,
      h - w * 0.029, logoSize, logoSize);
  }
}
