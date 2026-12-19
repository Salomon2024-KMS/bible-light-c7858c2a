import { useState } from "react";
import { useQuery } from "@tanstack/react-query";
import { toast } from "sonner";
import { Button } from "@/components/ui/button";
import { Dialog, DialogContent, DialogDescription, DialogFooter, DialogHeader, DialogTitle } from "@/components/ui/dialog";
import { Input } from "@/components/ui/input";
import { useI18n } from "@/i18n/I18nProvider";
import { supabase } from "@/integrations/supabase/client";
import { DEFAULT_TR, parseReference, refLabel, stripTags, type Book } from "@/lib/bible";
import { DEFAULT_TR_BY_LOCALE } from "@/lib/preferred-translation";

/** Finds a verse by its reference in the stored Bible and shares it; the text is never typed by hand. */
export function VerseDialog({ open, onOpenChange, books, onShare }: {
  open: boolean;
  onOpenChange: (open: boolean) => void;
  books: Book[] | undefined;
  onShare: (translation: string, book: number, chapter: number, verse: number) => Promise<void>;
}) {
  const { t, locale } = useI18n();
  const [query, setQuery] = useState("");
  const [busy, setBusy] = useState(false);
  const parsed = books ? parseReference(query, books) : null;
  const target = parsed?.verse ? { book: parsed.book, chapter: parsed.chapter, verse: parsed.verse } : null;
  const found = useQuery({
    queryKey: ["community-verse", locale, target?.book, target?.chapter, target?.verse],
    enabled: open && Boolean(target),
    queryFn: async () => {
      if (!target) return null;
      for (const translation of new Set([DEFAULT_TR_BY_LOCALE[locale], DEFAULT_TR])) {
        const { data } = await supabase.from("verses").select("text").eq("translation_id", translation)
          .eq("book", target.book).eq("chapter", target.chapter).eq("verse", target.verse).maybeSingle();
        if (data?.text) return { translation, text: data.text };
      }
      return null;
    },
  });
  const share = async () => {
    if (!target || !found.data || busy) return;
    setBusy(true);
    try { await onShare(found.data.translation, target.book, target.chapter, target.verse); setQuery(""); onOpenChange(false); }
    catch { toast.error(t("community.sendError")); }
    finally { setBusy(false); }
  };
  return (
    <Dialog open={open} onOpenChange={onOpenChange}>
      <DialogContent>
        <DialogHeader>
          <DialogTitle>{t("community.verse")}</DialogTitle>
          <DialogDescription>{t("community.verseRef")}</DialogDescription>
        </DialogHeader>
        <form className="grid gap-3" onSubmit={(e) => { e.preventDefault(); void share(); }}>
          <Input value={query} onChange={(e) => setQuery(e.target.value)} placeholder={t("community.verseRef")} aria-label={t("community.verseRef")} autoFocus />
          {target && found.data && (
            <blockquote className="rounded-xl border border-border bg-card p-3">
              <p className="scripture">{stripTags(found.data.text)}</p>
              <p className="mt-1 text-xs font-semibold text-gold">{refLabel(books, target.book, target.chapter, target.verse, locale)} · {found.data.translation.toUpperCase()}</p>
            </blockquote>
          )}
          {target && found.isFetched && !found.data && <p className="text-sm text-muted-foreground" role="status">{t("community.verseMissing")}</p>}
          <DialogFooter>
            <Button type="submit" disabled={!found.data || !target || busy}>{t("community.verseSend")}</Button>
          </DialogFooter>
        </form>
      </DialogContent>
    </Dialog>
  );
}
