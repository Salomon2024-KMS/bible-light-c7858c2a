import { useRef } from "react";
import { BookOpen, Camera, FileText, HandHeart, Images } from "lucide-react";
import { Drawer, DrawerContent, DrawerDescription, DrawerHeader, DrawerTitle } from "@/components/ui/drawer";
import { useI18n } from "@/i18n/I18nProvider";

/** The paperclip menu: a document, photos and videos, the camera, a Bible verse or a prayer request. */
export function AttachmentSheet({ open, onOpenChange, onFile, onVerse, onPrayer }: {
  open: boolean;
  onOpenChange: (open: boolean) => void;
  onFile: (file: File, asDocument: boolean) => void;
  onVerse: () => void;
  onPrayer: () => void;
}) {
  const { t } = useI18n();
  const documents = useRef<HTMLInputElement>(null);
  const gallery = useRef<HTMLInputElement>(null);
  const camera = useRef<HTMLInputElement>(null);
  const pick = (asDocument: boolean) => (event: React.ChangeEvent<HTMLInputElement>) => {
    const file = event.target.files?.[0];
    event.target.value = "";
    if (file) onFile(file, asDocument);
  };
  const choose = (action: () => void) => () => { onOpenChange(false); action(); };
  const item = "grid justify-items-center gap-2 rounded-xl p-2 text-center text-xs font-medium focus-visible:outline-2 focus-visible:outline-primary";
  const disc = "grid size-14 place-items-center rounded-full";
  return (
    <>
      {/* The pickers stay outside the sheet, so they survive its closing while the device file chooser is open. */}
      <input ref={documents} type="file" className="hidden" data-testid="attach-document" onChange={pick(true)} />
      <input ref={gallery} type="file" accept="image/*,video/*" className="hidden" data-testid="attach-gallery" onChange={pick(false)} />
      <input ref={camera} type="file" accept="image/*" capture="environment" className="hidden" onChange={pick(false)} />
      <Drawer open={open} onOpenChange={onOpenChange} shouldScaleBackground={false}>
        <DrawerContent>
          <DrawerHeader>
            <DrawerTitle>{t("community.attach")}</DrawerTitle>
            <DrawerDescription className="sr-only">{t("community.attach")}</DrawerDescription>
          </DrawerHeader>
          <div className="mx-auto grid w-full max-w-md grid-cols-3 gap-2 px-4 pb-8">
            <button type="button" className={item} onClick={choose(() => documents.current?.click())}>
              <span className={`${disc} bg-primary text-primary-foreground`}><FileText /></span>{t("community.attachDocument")}
            </button>
            <button type="button" className={item} onClick={choose(() => gallery.current?.click())}>
              <span className={`${disc} bg-call text-call-foreground`}><Images /></span>{t("community.attachGallery")}
            </button>
            <button type="button" className={item} onClick={choose(() => camera.current?.click())}>
              <span className={`${disc} bg-live text-live-foreground`}><Camera /></span>{t("community.attachCamera")}
            </button>
            <button type="button" className={item} onClick={choose(onVerse)}>
              <span className={`${disc} bg-gold text-gold-foreground`}><BookOpen /></span>{t("community.attachVerse")}
            </button>
            <button type="button" className={item} onClick={choose(onPrayer)}>
              <span className={`${disc} bg-secondary text-secondary-foreground`}><HandHeart /></span>{t("community.attachPrayer")}
            </button>
          </div>
        </DrawerContent>
      </Drawer>
    </>
  );
}
