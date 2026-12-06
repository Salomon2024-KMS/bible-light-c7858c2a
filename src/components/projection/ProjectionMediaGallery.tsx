import { useRef } from "react";
import { ImagePlus, Trash2 } from "lucide-react";
import { Button } from "@/components/ui/button";
import { useI18n } from "@/i18n/I18nProvider";
import { mediaInUse, type ProjectionMedia, type ProjectionProgram } from "@/lib/projection-program";
export function ProjectionMediaGallery({
  media,
  program,
  currentId,
  busy,
  onImport,
  onSelect,
  onRemove,
}: {
  media: ProjectionMedia[];
  program: ProjectionProgram;
  currentId: string;
  busy: boolean;
  onImport: (files: File[]) => void;
  onSelect: (media: ProjectionMedia) => void;
  onRemove: (id: string) => void;
}) {
  const { t } = useI18n();
  const input = useRef<HTMLInputElement>(null);
  return (
    <section className="space-y-3 border-b border-border/30 pb-4">
      <h3 className="text-sm font-semibold">{t("projection.myBackgrounds")}</h3>
      <input
        ref={input}
        type="file"
        accept="image/jpeg,image/png,image/webp"
        multiple
        className="hidden"
        aria-label={t("projection.importBackgrounds")}
        onChange={(e) => {
          onImport(Array.from(e.target.files ?? []));
          e.target.value = "";
        }}
      />
      <Button
        variant="outline"
        className="w-full"
        disabled={busy}
        onClick={() => input.current?.click()}
      >
        <ImagePlus />
        {t(busy ? "projection.saving" : "projection.importBackgrounds")}
      </Button>
      <div className="grid grid-cols-2 gap-2">
        {media.map((image) => (
          <div key={image.id} className="min-w-0">
            <Button
              variant="ghost"
              title={image.name}
              aria-label={image.name}
              aria-pressed={currentId === image.id}
              className={`h-auto w-full overflow-hidden rounded-md border p-0 ${currentId === image.id ? "border-gold ring-2 ring-gold" : "border-border"}`}
              onClick={() => onSelect(image)}
            >
              <img src={image.url} alt={image.name} className="aspect-video w-full object-cover" />
            </Button>
            <div className="mt-1 flex items-center gap-1">
              <span className="min-w-0 flex-1 truncate text-xs">{image.name}</span>
              <Button
                variant="ghost"
                size="icon"
                className="size-7 shrink-0"
                disabled={busy || mediaInUse(image.id, program, currentId)}
                title={t(
                  mediaInUse(image.id, program, currentId)
                    ? "projection.backgroundUsed"
                    : "projection.remove",
                )}
                aria-label={t("projection.remove")}
                onClick={() => onRemove(image.id)}
              >
                <Trash2 className="size-3" />
              </Button>
            </div>
          </div>
        ))}
      </div>
    </section>
  );
}
