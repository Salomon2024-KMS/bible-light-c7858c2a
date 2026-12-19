import { useQuery } from "@tanstack/react-query";
import { LoaderCircle } from "lucide-react";
import { Dialog, DialogContent, DialogDescription, DialogTitle } from "@/components/ui/dialog";
import { UserAvatar } from "@/components/profile/UserAvatar";
import { useI18n } from "@/i18n/I18nProvider";
import { loadCommunityPhoto } from "@/lib/community";

/** The group picture on its own, large, on a dark backdrop. */
export function PhotoViewer({ open, onOpenChange, community }: {
  open: boolean;
  onOpenChange: (open: boolean) => void;
  community: { id: string; name: string; avatar?: string | null | undefined };
}) {
  const { t } = useI18n();
  const photo = useQuery({ queryKey: ["community-photo", community.id, community.avatar ?? ""], enabled: open, queryFn: () => loadCommunityPhoto(community.id) });
  const src = photo.data ?? community.avatar ?? null;
  return (
    <Dialog open={open} onOpenChange={onOpenChange}>
      <DialogContent className="grid max-w-lg justify-items-center gap-4 border-viewer bg-viewer p-6 text-viewer-foreground">
        <DialogTitle className="w-full truncate pr-8 text-left">{community.name}</DialogTitle>
        <DialogDescription className="sr-only">{t("community.photoView")}</DialogDescription>
        {photo.isLoading && !src ? <LoaderCircle className="my-16 animate-spin" /> : src ? (
          <img src={src} alt={community.name} className="aspect-square w-full max-w-md rounded-lg object-cover" />
        ) : <div className="py-10"><UserAvatar name={community.name} size="lg" /></div>}
      </DialogContent>
    </Dialog>
  );
}
