/** Save / share a generated PNG as a real photo on web, Android WebView and iOS. */
import { Capacitor, registerPlugin } from "@capacitor/core";

const toBase64 = (b: Blob) =>
  new Promise<string>((res, rej) => {
    const r = new FileReader();
    r.onload = () => res(String(r.result).split(",")[1] ?? "");
    r.onerror = rej;
    r.readAsDataURL(b);
  });

export type ExportResult = "saved" | "shared" | "cancelled" | "fallback";

export async function savePhoto(blob: Blob, name: string): Promise<ExportResult> {
  if (Capacitor.isNativePlatform()) {
    const data = await toBase64(blob);
    // Native plugin (GalleryPlugin.java): saves into Pictures/BibleLight so it shows in Photos/Galerie.
    const Gallery = registerPlugin<{ saveImage(o: { data: string; name: string }): Promise<unknown> }>("Gallery");
    await Gallery.saveImage({ data, name });
    return "saved";
  }
  const url = URL.createObjectURL(blob);
  const a = document.createElement("a");
  a.href = url;
  a.download = name;
  a.rel = "noopener";
  a.style.display = "none";
  document.body.appendChild(a);
  a.click();
  a.remove();
  setTimeout(() => URL.revokeObjectURL(url), 30_000);
  return "saved";
}

/** Shares only the picture file (no text, no link). */
export async function sharePhoto(blob: Blob, name: string): Promise<ExportResult> {
  if (Capacitor.isNativePlatform()) {
    const { Filesystem, Directory } = await import("@capacitor/filesystem");
    const { Share } = await import("@capacitor/share");
    const data = await toBase64(blob);
    const w = await Filesystem.writeFile({ path: name, data, directory: Directory.Cache });
    try {
      await Share.share({ files: [w.uri] });
      return "shared";
    } catch {
      return "cancelled";
    }
  }
  const file = new File([blob], name, { type: blob.type || "image/jpeg" });
  if (navigator.canShare?.({ files: [file] })) {
    try {
      await navigator.share({ files: [file] });
      return "shared";
    } catch (e) {
      if ((e as Error)?.name === "AbortError") return "cancelled";
    }
  }
  return "fallback";
}
