import { Link } from "@tanstack/react-router";
import { Copy, ImageIcon, Share2 } from "lucide-react";
import { toast } from "sonner";
import { Drawer, DrawerContent, DrawerDescription, DrawerHeader, DrawerTitle } from "@/components/ui/drawer";
import { useI18n } from "@/i18n/I18nProvider";
import { passageForImage, passageQuote } from "@/lib/passage";

type Props = { text: string | null; title: string; source: string; onClose: () => void };

/** The verse sheet's counterpart for any paragraph of a book, course, hymn or brochure. */
export function PassageSheet({ text, title, source, onClose }: Props) {
  const { t } = useI18n();
  const quote = text ? passageQuote(text, source) : "";
  const copy = async () => {
    try {
      await navigator.clipboard.writeText(quote);
      toast.success(t("passage.copied"));
    } catch {
      toast.error(t("share.failed"));
    }
  };
  const share = async () => {
    if (!navigator.share) return copy();
    try { await navigator.share({ text: quote }); } catch { /* cancelled */ }
  };
  const action = "card-premium flex flex-col items-center gap-1 px-1 py-3 text-center text-xs";
  return (
    <Drawer open={!!text} onOpenChange={(o) => !o && onClose()}>
      <DrawerContent className="max-h-[88vh]">
        <div className="mx-auto w-full max-w-lg overflow-y-auto px-5 pb-10">
          <DrawerHeader className="px-0 text-left">
            <DrawerTitle className="break-words font-display text-2xl">{title}</DrawerTitle>
            <DrawerDescription className="break-words">{source}</DrawerDescription>
          </DrawerHeader>
          {text ? (
            <div className="space-y-6">
              <p data-testid="passage-text" className="max-h-[34vh] overflow-y-auto whitespace-pre-line break-words font-scripture text-lg leading-relaxed">{text}</p>
              <div className="grid grid-cols-3 gap-2">
                <Link to="/partager" search={{ txt: passageForImage(text), src: source, b: 43, c: 3, v: 16 }} onClick={onClose} className={action}>
                  <ImageIcon className="h-5 w-5" />
                  {t("passage.image")}
                </Link>
                <button type="button" onClick={() => void share()} className={action}>
                  <Share2 className="h-5 w-5" />
                  {t("verse.share")}
                </button>
                <button type="button" onClick={() => void copy()} className={action}>
                  <Copy className="h-5 w-5" />
                  {t("verse.copy_text")}
                </button>
              </div>
            </div>
          ) : null}
        </div>
      </DrawerContent>
    </Drawer>
  );
}
