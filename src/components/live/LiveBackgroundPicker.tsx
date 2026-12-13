import { useState } from "react";
import { Check, Images } from "lucide-react";
import { Button } from "@/components/ui/button";
import { Dialog, DialogContent, DialogHeader, DialogTitle, DialogDescription, DialogTrigger } from "@/components/ui/dialog";
import { useI18n } from "@/i18n/I18nProvider";
import { BG_CATEGORIES, backgroundSource, projectionBackgrounds, type BgCategory, type BackgroundSource } from "@/lib/backgrounds";
import { VisualSourceButtons } from "@/components/VisualSourceButtons";
import { SOLID_BACKDROPS } from "@/lib/projection";
import type { ProjectionMedia } from "@/lib/projection-program";

/** Shared visual chooser for preparation and the camera-off scene. */
export function LiveBackgroundPicker({ label, value, media, onChange, includeKeying = false }: {
  label: string;
  value: string;
  media: ProjectionMedia[];
  onChange: (id: string) => void;
  includeKeying?: boolean;
}) {
  const { t } = useI18n();
  const [open, setOpen] = useState(false);
  const [category, setCategory] = useState<BgCategory | "all">("all");
  const [source, setSource] = useState<BackgroundSource>(() => backgroundSource(value));
  const backgrounds = projectionBackgrounds();
  const selected = media.find((image) => image.id === value);
  const photo = backgrounds.find((image) => image.id === value);
  const solid = SOLID_BACKDROPS.find((image) => image.id === value);
  const thumb = selected?.url ?? photo?.thumb;
  const name = selected?.name ?? (solid ? t(`projection.${solid.id}`) : t("projection.tab.backgrounds"));
  const choose = (id: string) => { onChange(id); setOpen(false); };
  const selection = (id: string) => value === id ? "border-gold ring-2 ring-gold" : "border-border";
  const badge = (id: string) => value === id && <span className="absolute right-1 top-1 rounded-full bg-gold p-1 text-gold-foreground"><Check className="size-4" /></span>;
  return (
    <div className="grid gap-1 text-sm">
      <span>{label}</span>
      <Dialog open={open} onOpenChange={setOpen}>
        <DialogTrigger asChild>
          <Button variant="outline" aria-label={`${t("projection.chooseBackground")} — ${label}`} className="h-auto w-full justify-start gap-3 p-2">
            <span className="relative aspect-video w-20 shrink-0 overflow-hidden rounded-md bg-muted" style={solid ? { background: solid.css } : undefined}>
              {thumb ? <img src={thumb} alt="" width={160} height={90} className="size-full object-cover" /> : !solid && <Images className="m-auto h-full w-6" />}
            </span>
            <span className="min-w-0 text-left"><span className="block truncate font-medium">{name}</span><span className="block whitespace-normal text-xs text-muted-foreground">{t("projection.chooseBackground")}</span></span>
          </Button>
        </DialogTrigger>
        <DialogContent className="flex max-h-[90dvh] w-[calc(100%-2rem)] max-w-3xl flex-col overflow-hidden rounded-xl p-4 shadow-none sm:p-6">
          <DialogHeader className="shrink-0 pr-6">
            <DialogTitle>{t("projection.chooseBackground")}</DialogTitle>
            <DialogDescription>{label} — {t("projection.backgroundGalleryHelp")}</DialogDescription>
          </DialogHeader>
          <div className="shrink-0"><VisualSourceButtons value={source} onChange={setSource} /></div>
          <div className="min-h-0 overflow-y-auto p-1">
            {source === "embedded" && media.length > 0 && <section className="mb-4">
              <h3 className="mb-2 text-sm font-semibold">{t("projection.myBackgrounds")}</h3>
              <div className="grid grid-cols-2 gap-2 sm:grid-cols-3">
                {media.map((image) => <button key={image.id} type="button" aria-label={image.name} aria-pressed={value === image.id} onClick={() => choose(image.id)} className={`relative overflow-hidden rounded-lg border focus-visible:ring-2 focus-visible:ring-ring ${selection(image.id)}`}>
                  <img src={image.url} alt="" width={320} height={180} loading="lazy" className="aspect-video w-full object-cover" />
                  <span className="block truncate p-1 text-xs">{image.name}</span>{badge(image.id)}
                </button>)}
              </div>
            </section>}
            {source === "embedded" && <section className="mb-4">
              <h3 className="mb-2 text-sm font-semibold">{t("projection.solids")}</h3>
              <div className="grid grid-cols-2 gap-2 sm:grid-cols-4">
                {SOLID_BACKDROPS.map((item) => <button key={item.id} type="button" aria-pressed={value === item.id} onClick={() => choose(item.id)} className={`relative overflow-hidden rounded-lg border focus-visible:ring-2 focus-visible:ring-ring ${selection(item.id)}`}>
                  <span className="block aspect-video" style={{ background: item.css }} /><span className="block p-1 text-xs">{t(`projection.${item.id}`)}</span>{badge(item.id)}
                </button>)}
                {includeKeying && (["transparent", "chroma-green"] as const).map((id) => <Button key={id} type="button" variant="outline" aria-pressed={value === id} onClick={() => choose(id)}>{t(id === "transparent" ? "projection.transparent" : "projection.chroma")}</Button>)}
              </div>
            </section>}
            <section>
              <h3 className="mb-2 text-sm font-semibold">{t("projection.tab.backgrounds")}</h3>
              <div className="mb-3 flex flex-wrap gap-1.5">
                <Button size="sm" variant={category === "all" ? "secondary" : "outline"} aria-pressed={category === "all"} onClick={() => setCategory("all")}>{t("projection.all")}</Button>
                {BG_CATEGORIES.map((item) => <Button key={item.id} size="sm" variant={category === item.id ? "secondary" : "outline"} aria-pressed={category === item.id} onClick={() => setCategory(item.id)}>{t(`studio.cat.${item.id}`)}</Button>)}
              </div>
              <div className="grid grid-cols-2 gap-2 sm:grid-cols-3">
                {projectionBackgrounds(category === "all" ? undefined : category, source).map((image) => <button key={image.id} type="button" aria-label={image.id} aria-pressed={value === image.id} onClick={() => choose(image.id)} className={`relative aspect-video overflow-hidden rounded-lg border focus-visible:ring-2 focus-visible:ring-ring ${selection(image.id)}`}>
                  <img src={image.thumb} alt="" width={320} height={180} loading="lazy" className="size-full object-cover" />{badge(image.id)}
                </button>)}
              </div>
            </section>
          </div>
        </DialogContent>
      </Dialog>
    </div>
  );
}