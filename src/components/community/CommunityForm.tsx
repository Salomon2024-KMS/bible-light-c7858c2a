import { useEffect, useRef, useState } from "react";
import { toast } from "sonner";
import { Button } from "@/components/ui/button";
import { Dialog, DialogContent, DialogDescription, DialogFooter, DialogHeader, DialogTitle } from "@/components/ui/dialog";
import { Input } from "@/components/ui/input";
import { Textarea } from "@/components/ui/textarea";
import { UserAvatar } from "@/components/profile/UserAvatar";
import { useI18n } from "@/i18n/I18nProvider";
import { imageToAvatar } from "@/lib/community";

export type CommunityFormValues = { name: string; description: string; avatar: string | null; photo: string | null; avatarChanged: boolean };

/** Name, description and picture of a group, for creating it and for editing it later. */
export function CommunityForm({ open, onOpenChange, title, initial, onSubmit }: {
  open: boolean;
  onOpenChange: (open: boolean) => void;
  title: string;
  initial?: { name: string; description: string; avatar: string | null } | undefined;
  onSubmit: (values: CommunityFormValues) => Promise<void>;
}) {
  const { t } = useI18n();
  const [name, setName] = useState("");
  const [description, setDescription] = useState("");
  const [avatar, setAvatar] = useState<string | null>(null);
  const [photo, setPhoto] = useState<string | null>(null);
  const [changed, setChanged] = useState(false);
  const [busy, setBusy] = useState(false);
  const file = useRef<HTMLInputElement>(null);

  useEffect(() => {
    if (!open) return;
    setName(initial?.name ?? ""); setDescription(initial?.description ?? ""); setAvatar(initial?.avatar ?? null); setPhoto(null); setChanged(false);
  }, [open, initial?.name, initial?.description, initial?.avatar]);

  const pick = async (picked: File | undefined) => {
    if (!picked) return;
    try {
      const [small, large] = await Promise.all([imageToAvatar(picked), imageToAvatar(picked, 512)]);
      setAvatar(small); setPhoto(large); setChanged(true);
    } catch { toast.error(t("community.photoError")); }
  };
  const submit = async (event: React.FormEvent) => {
    event.preventDefault();
    if (!name.trim() || busy) return;
    setBusy(true);
    try { await onSubmit({ name: name.trim(), description: description.trim(), avatar, photo: avatar ? photo : null, avatarChanged: changed }); onOpenChange(false); }
    catch { toast.error(t("community.saveError")); }
    finally { setBusy(false); }
  };

  return (
    <Dialog open={open} onOpenChange={onOpenChange}>
      <DialogContent>
        <DialogHeader>
          <DialogTitle>{title}</DialogTitle>
          <DialogDescription>{t("community.subtitle")}</DialogDescription>
        </DialogHeader>
        <form className="grid gap-4" onSubmit={submit}>
          <div className="flex items-center gap-4">
            <UserAvatar src={avatar} name={name || t("community.title")} size="lg" />
            <div className="grid gap-2">
              <input ref={file} type="file" accept="image/*" className="hidden" aria-label={t("community.photo")}
                onChange={(e) => { void pick(e.target.files?.[0]); e.target.value = ""; }} />
              <Button type="button" variant="outline" size="sm" onClick={() => file.current?.click()}>{t("community.photoChoose")}</Button>
              {avatar && <Button type="button" variant="ghost" size="sm" onClick={() => { setAvatar(null); setPhoto(null); setChanged(true); }}>{t("community.photoRemove")}</Button>}
            </div>
          </div>
          <div className="grid gap-1.5">
            <label htmlFor="community-name" className="text-sm font-semibold">{t("community.name")}</label>
            <Input id="community-name" value={name} maxLength={60} onChange={(e) => setName(e.target.value)} placeholder={t("community.namePlaceholder")} />
          </div>
          <div className="grid gap-1.5">
            <label htmlFor="community-description" className="text-sm font-semibold">{t("community.description")}</label>
            <Textarea id="community-description" value={description} maxLength={300} rows={3} onChange={(e) => setDescription(e.target.value)} placeholder={t("community.descriptionPlaceholder")} />
          </div>
          <DialogFooter>
            <Button type="submit" disabled={!name.trim() || busy}>{t("community.save")}</Button>
          </DialogFooter>
        </form>
      </DialogContent>
    </Dialog>
  );
}
