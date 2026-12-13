import { useEffect, useMemo, useRef, useState } from "react";
import { createFileRoute } from "@tanstack/react-router";
import { useInfiniteQuery, useQuery } from "@tanstack/react-query";
import { useServerFn } from "@tanstack/react-start";
import { z } from "zod";
import { Download, Loader2, Share2 } from "lucide-react";
import { toast } from "sonner";
import { savePhoto, sharePhoto } from "@/lib/image-export";
import { AppScreen } from "@/components/layout/AppScreen";
import { Button } from "@/components/ui/button";
import { meta } from "@/components/layout/SignInGate";
import { useI18n } from "@/i18n/I18nProvider";
import { booksQuery, refLabel, stripTags, translationsQuery, verseQuery } from "@/lib/bible";
import { usePreferredTranslation } from "@/lib/preferred-translation";
import { BG_CATEGORIES, shareBackgrounds, exclusiveBackgrounds, type Background, type BgCategory, type BackgroundSource } from "@/lib/backgrounds";
import { searchBackgrounds, trackUnsplash } from "@/lib/backgrounds.functions";
import { VisualSourceButtons } from "@/components/VisualSourceButtons";
import logo from "@/assets/bible-light-logo.png.asset.json";

export const Route = createFileRoute("/partager")({
  staticData: { sitemap: false },
  validateSearch: z.object({ txt: z.string().max(1200).optional(), src: z.string().max(200).optional(), t: z.string().optional(), b: z.coerce.number().default(43), c: z.coerce.number().default(3), v: z.coerce.number().default(16) }),
  head: () => meta("Studio de visuels — Bible Light", "Transformez un verset en visuel premium pour WhatsApp, Instagram, Facebook et TikTok."),
  component: SharePage,
});

const RATIOS = {
  "9:16": { size: [1080, 1920], hint: "Status · Stories · TikTok" },
  "1:1": { size: [1080, 1080], hint: "Facebook · Instagram" },
  "4:5": { size: [1080, 1350], hint: "Instagram Feed" },
  "16:9": { size: [1920, 1080], hint: "Facebook · YouTube" },
} as const;
type Ratio = keyof typeof RATIOS;
type Pos = "top" | "center" | "bottom";
const FONTS = {
  serif: "'Source Serif 4', Georgia, serif",
  sans: "'Work Sans', Helvetica, sans-serif",
  display: "'Instrument Serif', Georgia, serif",
} as const;
type Font = keyof typeof FONTS;
/** Image-only colours (drawn into the exported picture, not app UI). */
const INK = "#ffffff";
const GOLD = "#e4c27a";

function wrap(ctx: CanvasRenderingContext2D, text: string, max: number) {
  const lines: string[] = [];
  let line = "";
  for (const w of text.split(/\s+/)) {
    const test = line ? `${line} ${w}` : w;
    if (ctx.measureText(test).width > max && line) { lines.push(line); line = w; } else line = test;
  }
  if (line) lines.push(line);
  return lines;
}

const imgCache = new Map<string, Promise<HTMLImageElement>>();
function loadImg(src: string) {
  if (!imgCache.has(src)) {
    imgCache.set(src, new Promise((res, rej) => {
      const i = new Image();
      i.crossOrigin = "anonymous";
      i.onload = () => res(i);
      i.onerror = rej;
      i.src = src;
    }));
  }
  return imgCache.get(src)!;
}

function SharePage() {
  const { t, locale } = useI18n();
  const s = Route.useSearch();
  const pref = usePreferredTranslation();
  const tr = s.t ?? pref;
  const { data: books } = useQuery(booksQuery);
  const { data: translations } = useQuery(translationsQuery);
  const { data: verse } = useQuery(verseQuery(tr, s.b, s.c, s.v));
  const search = useServerFn(searchBackgrounds);
  const track = useServerFn(trackUnsplash);

  const [bgSource, setBgSource] = useState<BackgroundSource>("embedded");
  const [cat, setCat] = useState<BgCategory | "all">("all");
  const [bg, setBg] = useState<Background>(() => {
    const first = exclusiveBackgrounds("light")[0];
    if (!first) throw new Error("Missing default background");
    return first;
  });
  const [ratio, setRatio] = useState<Ratio>("9:16");
  const [font, setFont] = useState<Font>("serif");
  const [pos, setPos] = useState<Pos>("center");
  const [align, setAlign] = useState<CanvasTextAlign>("center");
  const [scale, setScale] = useState(1);
  const [overlay, setOverlay] = useState(0.35);
  const [bright, setBright] = useState(1);
  const [blur, setBlur] = useState(0);
  const [busy, setBusy] = useState(false);
  const canvas = useRef<HTMLCanvasElement>(null);
  const ready = useRef<Blob | null>(null);
  const light = useRef<Blob | null>(null);

  const text = s.txt ?? (verse ? stripTags(verse.text) : "");
  const ref = s.txt ? (s.src ?? "") : refLabel(books, s.b, s.c, s.v, locale);
  const trName = s.txt ? "" : translations?.find((x) => x.id === tr)?.name ?? "";

  const q = BG_CATEGORIES.find((c) => c.id === cat)?.q ?? "";
  const stock = useInfiniteQuery({
    enabled: bgSource === "online" && cat !== "all",
    queryKey: ["bg", q],
    queryFn: ({ pageParam }) => search({ data: { q, page: pageParam } }),
    initialPageParam: 1,
    getNextPageParam: (last, all) => (last.length ? all.length + 1 : undefined),
    staleTime: 60 * 60 * 1000,
  });
  const library = useMemo(() => {
    const seen = new Set<string>();
    return [...shareBackgrounds(cat === "all" ? undefined : cat, bgSource), ...(bgSource === "embedded" || cat === "all" ? [] : stock.data?.pages.flat() ?? [])].filter((b) => !seen.has(b.id) && seen.add(b.id));
  }, [cat, bgSource, stock.data]);

  useEffect(() => {
    const cv = canvas.current;
    if (!cv || !text) return;
    let cancelled = false;
    ready.current = null;
    light.current = null;
    setBusy(true);
    (async () => {
      const [W, H] = RATIOS[ratio].size;
      const img = await loadImg(bg.full).catch(() => null);
      await document.fonts?.load(`500 40px ${FONTS[font]}`).catch(() => undefined);
      const lg = await loadImg(logo.url).catch(() => null);
      if (cancelled) return;
      cv.width = W; cv.height = H;
      const ctx = cv.getContext("2d")!;
      ctx.fillStyle = "#0f1a2e";
      ctx.fillRect(0, 0, W, H);
      let lum = 0.3;
      if (img) {
        const r = Math.max(W / img.width, H / img.height);
        const dw = img.width * r, dh = img.height * r;
        ctx.filter = `brightness(${bright}) blur(${blur * (W / 400)}px)`;
        ctx.drawImage(img, (W - dw) / 2, (H - dh) / 2, dw, dh);
        ctx.filter = "none";
        try {
          const d = ctx.getImageData(0, 0, W, H).data;
          let sum = 0, n = 0;
          for (let i = 0; i < d.length; i += 4 * 997) { sum += (0.2126 * d[i]! + 0.7152 * d[i + 1]! + 0.0722 * d[i + 2]!) / 255; n++; }
          lum = sum / n;
        } catch { /* tainted */ }
      }
      ctx.fillStyle = `rgba(0,0,0,${overlay})`;
      ctx.fillRect(0, 0, W, H);

      const pad = W * 0.1;
      let size = Math.round(Math.min(W, H) * 0.075 * scale);
      let lines: string[] = [];
      for (; size > 18; size -= 2) {
        ctx.font = `500 ${size}px ${FONTS[font]}`;
        lines = wrap(ctx, `« ${text} »`, W - pad * 2);
        if (lines.length * size * 1.35 < H * 0.6) break;
      }
      const lh = size * 1.35;
      const blockH = lines.length * lh + size * 1.6;
      const top = pos === "top" ? H * 0.12 : pos === "bottom" ? H * 0.86 - blockH : (H - blockH) / 2;

      // Smart gradient behind text when the picture is bright.
      if (lum > 0.45) {
        const g = ctx.createLinearGradient(0, top - size * 2, 0, top + blockH + size * 2);
        g.addColorStop(0, "rgba(0,0,0,0)");
        g.addColorStop(0.5, `rgba(0,0,0,${Math.min(0.75, (lum - 0.3) * 1.4)})`);
        g.addColorStop(1, "rgba(0,0,0,0)");
        ctx.fillStyle = g;
        ctx.fillRect(0, top - size * 2, W, blockH + size * 4);
      }

      const x = align === "center" ? W / 2 : align === "left" ? pad : W - pad;
      ctx.textAlign = align;
      ctx.textBaseline = "top";
      ctx.shadowColor = "rgba(0,0,0,0.45)";
      ctx.shadowBlur = size * 0.4;
      ctx.fillStyle = INK;
      ctx.font = `500 ${size}px ${FONTS[font]}`;
      let y = top;
      for (const l of lines) { ctx.fillText(l, x, y); y += lh; }
      ctx.shadowBlur = 0;
      y += size * 0.3;
      ctx.fillStyle = GOLD;
      ctx.fillRect(align === "center" ? W / 2 - 40 : align === "left" ? pad : W - pad - 80, y, 80, 3);
      ctx.font = `600 ${Math.round(size * 0.5)}px 'Work Sans', Helvetica, sans-serif`;
      ctx.fillText(`${ref}${trName ? ` · ${trName}` : ""}`, x, y + size * 0.45);

      // Discreet signature.
      const fs = Math.round(Math.min(W, H) * 0.022);
      ctx.globalAlpha = 0.85;
      ctx.font = `600 ${fs}px 'Work Sans', Helvetica, sans-serif`;
      ctx.textAlign = "left";
      ctx.textBaseline = "middle";
      const label = t("brand.source");
      const lw = ctx.measureText(label).width;
      const ls = fs * 1.8;
      const total = (lg ? ls + fs * 0.6 : 0) + lw;
      const sx = W / 2 - total / 2, sy = H - pad * 0.55;
      if (lg) ctx.drawImage(lg, sx, sy - ls / 2, ls, ls);
      ctx.fillStyle = INK;
      ctx.fillText(label, sx + (lg ? ls + fs * 0.6 : 0), sy);
      ctx.globalAlpha = 1;
      // Pre-encode so share keeps the tap gesture (mobile browsers require it).
      // HD for the gallery, lighter JPEG for instant WhatsApp sharing.
      cv.toBlob((b) => { if (!cancelled) ready.current = b; }, "image/jpeg", 0.95);
      cv.toBlob((b) => { if (!cancelled) light.current = b; }, "image/jpeg", 0.82);
      setBusy(false);
    })();
    return () => { cancelled = true; };
  }, [text, ratio, bg, font, pos, align, scale, overlay, bright, blur, ref, trName]);

  const pick = (b: Background) => {
    setBg(b);
    if (b.source === "unsplash" && b.id.startsWith("us-")) void track({ data: { id: b.id.slice(3) } }).catch(() => undefined);
  };
  const encode = (q: number) => new Promise<Blob | null>((r) => canvas.current ? canvas.current.toBlob(r, "image/jpeg", q) : r(null));
  const blob = () => ready.current ? Promise.resolve(ready.current) : encode(0.95);
  const lightBlob = () => light.current ? Promise.resolve(light.current) : encode(0.82);
  const fname = `BibleLight_${ref.replace(/[^\p{L}\p{N}]+/gu, "_")}_${ratio.replace(":", "x")}.jpg`;
  const [saving, setSaving] = useState<"dl" | "sh" | null>(null);
  const download = async () => {
    setSaving("dl");
    try {
      const b = await blob();
      if (!b) throw new Error("empty");
      await savePhoto(b, fname);
      toast.success(t("share.saved"));
    } catch {
      toast.error(t("share.failed"));
    } finally { setSaving(null); }
  };
  const [panel, setPanel] = useState(false);
  const share = async () => {
    setSaving("sh");
    try {
      const b = await lightBlob();
      if (!b) throw new Error("empty");
      const r = await sharePhoto(b, fname);
      if (r === "fallback") setPanel(true);
    } catch {
      toast.error(t("share.failed"));
    } finally { setSaving(null); }
  };
  const copyImage = async () => {
    try {
      const b = await blob();
      if (!b || !navigator.clipboard || typeof ClipboardItem === "undefined") return false;
      await navigator.clipboard.write([new ClipboardItem({ "image/png": await new Promise<Blob>((r, j) => canvas.current ? canvas.current.toBlob((x) => x ? r(x) : j(), "image/png") : j()) })]);
      return true;
    } catch { return false; }
  };
  const SOCIALS = [
    { id: "whatsapp", label: "WhatsApp", url: "https://web.whatsapp.com/" },
    { id: "telegram", label: "Telegram", url: "https://web.telegram.org/" },
    { id: "facebook", label: "Facebook", url: "https://www.facebook.com/" },
    { id: "messenger", label: "Messenger", url: "https://www.messenger.com/" },
    { id: "x", label: "X", url: "https://x.com/compose/post" },
    { id: "sms", label: "SMS", url: "sms:" },
  ];
  const openSocial = async (url: string) => {
    const ok = await copyImage();
    toast.success(ok ? t("share.copy_hint") : t("share.failed"));
    window.open(url, "_blank", "noopener");
  };

  const chip = (on: boolean) => `shrink-0 rounded-full border px-3 py-1.5 text-xs transition ${on ? "border-gold bg-accent text-foreground" : "border-border text-muted-foreground"}`;
  const Slider = ({ label, value, min, max, step, on }: { label: string; value: number; min: number; max: number; step: number; on: (n: number) => void }) => (
    <label className="block text-xs text-muted-foreground">
      {label}
      <input type="range" min={min} max={max} step={step} value={value} onChange={(e) => on(Number(e.target.value))} className="mt-1 w-full accent-[var(--gold)]" />
    </label>
  );

  return (
    <AppScreen title={t("share.title")} subtitle={ref}>
      <div className="grid gap-6">
        <div className="animate-fade-in space-y-3">
          <div className="relative overflow-hidden rounded-2xl border border-border bg-secondary shadow-lifted">
            <canvas ref={canvas} className="mx-auto block max-h-[62vh] w-auto max-w-full" />
            {busy ? <Loader2 className="absolute right-3 top-3 h-5 w-5 animate-spin text-gold" /> : null}
          </div>
          {bg.author ? (
            <p className="text-center text-[11px] text-muted-foreground">
              {t("studio.photo_by")} <a href={bg.authorUrl} target="_blank" rel="noreferrer" className="underline">{bg.author}</a> · {bg.source === "pexels" ? "Pexels" : "Unsplash"}
            </p>
          ) : null}
          <div className="flex gap-2">
            <button type="button" onClick={share} disabled={!!saving || busy} className="inline-flex flex-1 disabled:opacity-60 items-center justify-center gap-2 rounded-full bg-gold px-5 py-3 text-sm font-semibold text-gold-foreground shadow-gold active:scale-[0.98]">{saving === "sh" ? <Loader2 className="h-4 w-4 animate-spin" /> : <Share2 className="h-4 w-4" />}{t("verse.share")}</button>
            <button type="button" onClick={download} disabled={!!saving || busy} aria-label={t("share.download")} className="inline-flex items-center justify-center gap-2 rounded-full border border-border px-5 py-3 text-sm disabled:opacity-60">{saving === "dl" ? <Loader2 className="h-4 w-4 animate-spin" /> : <Download className="h-4 w-4" />}<span className="hidden sm:inline">{t("share.download")}</span></button>
          </div>
          {panel ? (
            <div className="rounded-2xl border border-border bg-card p-3">
              <div className="mb-2 flex items-center justify-between">
                <p className="text-xs font-semibold uppercase tracking-[0.18em] text-muted-foreground">{t("share.to")}</p>
                <button type="button" onClick={() => setPanel(false)} aria-label="close" className="text-muted-foreground">×</button>
              </div>
              <div className="grid grid-cols-3 gap-2">
                {SOCIALS.map((s) => (
                  <button key={s.id} type="button" onClick={() => openSocial(s.url)} className="rounded-xl border border-border px-2 py-2 text-xs">{s.label}</button>
                ))}
                <button type="button" onClick={async () => { const ok = await copyImage(); if (ok) toast.success(t("share.copied")); else toast.error(t("share.failed")); }} className="col-span-3 rounded-xl border border-gold px-2 py-2 text-xs">{t("share.copy_image")}</button>
              </div>
            </div>
          ) : null}
        </div>

        <div className="min-w-0 space-y-5">
          <section>
            <p className="mb-2 text-xs font-semibold uppercase tracking-[0.18em] text-muted-foreground">{t("studio.format")}</p>
            <div className="grid grid-cols-4 gap-2">
              {(Object.keys(RATIOS) as Ratio[]).map((r) => (
                <button key={r} type="button" onClick={() => setRatio(r)} className={`rounded-xl border p-2 text-center ${ratio === r ? "border-gold bg-accent" : "border-border"}`}>
                  <span className="block text-sm font-semibold">{r}</span>
                  <span className="block truncate text-[10px] text-muted-foreground">{RATIOS[r].hint}</span>
                </button>
              ))}
            </div>
          </section>

          <section>
            <p className="mb-2 text-xs font-semibold uppercase tracking-[0.18em] text-muted-foreground">{t("studio.background")}</p>
            <div className="mb-3"><VisualSourceButtons value={bgSource} onChange={setBgSource} /></div>
            <div className="-mx-1 flex gap-2 overflow-x-auto px-1 pb-2">
              <Button type="button" variant="ghost" onClick={() => setCat("all")} aria-pressed={cat === "all"} className={chip(cat === "all")}>
                {t("projection.all")} ({shareBackgrounds(undefined, bgSource).length})
              </Button>
              {BG_CATEGORIES.map((c) => (
                <Button key={c.id} variant="ghost" type="button" onClick={() => setCat(c.id)} aria-pressed={cat === c.id} className={chip(cat === c.id)}>{c.emoji} {t(`studio.cat.${c.id}`)}</Button>
              ))}
            </div>
            <div className="grid max-h-72 grid-cols-4 gap-2 overflow-y-auto pr-1">
              {library.map((b) => (
                <Button key={b.id} variant="ghost" type="button" aria-label={b.id} aria-pressed={bg.id === b.id} onClick={() => pick(b)} className={`relative h-auto aspect-[9/16] overflow-hidden rounded-lg border-2 p-0 transition ${bg.id === b.id ? "border-gold" : "border-transparent"}`}>
                  <img src={b.thumb} alt="" loading="lazy" decoding="async" className="h-full w-full object-cover" />
                  {b.source === "bible-light" ? <span className="absolute left-1 top-1 rounded bg-gold px-1 text-[9px] font-semibold text-gold-foreground">BL</span> : null}
                </Button>
              ))}
              {bgSource === "online" && cat !== "all" && stock.hasNextPage ? (
                <button type="button" onClick={() => stock.fetchNextPage()} disabled={stock.isFetchingNextPage} className="col-span-4 rounded-lg border border-border py-2 text-xs text-muted-foreground">
                  {stock.isFetchingNextPage ? t("common.loading") : t("mean.more")}
                </button>
              ) : null}
            </div>
            {bgSource === "online" && cat !== "all" && stock.isFetched && !stock.data?.pages.flat().length ? <p className="mt-2 text-[11px] text-muted-foreground">{t("studio.exclusive_only")}</p> : null}
          </section>

          <section className="space-y-3">
            <p className="text-xs font-semibold uppercase tracking-[0.18em] text-muted-foreground">{t("studio.style")}</p>
            <div className="flex flex-wrap gap-2">
              {(Object.keys(FONTS) as Font[]).map((f) => <button key={f} type="button" onClick={() => setFont(f)} className={chip(font === f)} style={{ fontFamily: FONTS[f] }}>Aa {t(`studio.font.${f}`)}</button>)}
            </div>
            <div className="flex flex-wrap gap-2">
              {(["top", "center", "bottom"] as Pos[]).map((p) => <button key={p} type="button" onClick={() => setPos(p)} className={chip(pos === p)}>{t(`studio.pos.${p}`)}</button>)}
              {(["left", "center", "right"] as const).map((a) => <button key={a} type="button" onClick={() => setAlign(a)} className={chip(align === a)}>{t(`share.align.${a}`)}</button>)}
            </div>
            <Slider label={t("share.size")} value={scale} min={0.6} max={1.4} step={0.05} on={setScale} />
            <Slider label={t("studio.overlay")} value={overlay} min={0} max={0.8} step={0.05} on={setOverlay} />
            <Slider label={t("studio.brightness")} value={bright} min={0.5} max={1.4} step={0.05} on={setBright} />
            <Slider label={t("studio.blur")} value={blur} min={0} max={6} step={0.5} on={setBlur} />
          </section>
        </div>
      </div>
    </AppScreen>
  );
}
