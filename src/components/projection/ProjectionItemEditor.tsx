import { useState } from "react";
import { useQuery } from "@tanstack/react-query";
import { Save, Send } from "lucide-react";
import { Button } from "@/components/ui/button";
import { Dialog, DialogContent, DialogHeader, DialogTitle } from "@/components/ui/dialog";
import { useI18n } from "@/i18n/I18nProvider";
import { chapterQuery, refLabel, stripTags, type Book, type Translation } from "@/lib/bible";
import { bibleshowBackgrounds, exclusiveBackgrounds } from "@/lib/backgrounds";
import { SOLID_BACKDROPS, type ProjectionSettings } from "@/lib/projection";
import {
  snapshotItem,
  resolveProgramFrame,
  type ProgramItem,
  type ProgramVerseSource,
  type ProjectionMedia,
} from "@/lib/projection-program";
import type { ProjectionFrame } from "@/lib/projection-sync";
import { ProjectionCanvas } from "./ProjectionCanvas";
import { ProjectionStyleControls } from "./ProjectionStyleControls";
import { ProjectionVersePicker } from "./ProjectionVersePicker";

export function ProjectionItemEditor({
  item,
  kind,
  initialSource,
  initialSettings,
  books,
  translations,
  media,
  onClose,
  onSave,
}: {
  item: ProgramItem | null;
  kind: ProgramItem["kind"];
  initialSource: ProgramVerseSource;
  initialSettings: ProjectionSettings;
  books: Book[];
  translations: Translation[];
  media: ProjectionMedia[];
  onClose: () => void;
  onSave: (item: ProgramItem, display: boolean) => Promise<void>;
}) {
  const { t, locale } = useI18n();
  const [section, setSection] = useState<"content" | "backgrounds" | "style">(
    item ? "style" : "content",
  );
  const [source, setSource] = useState(item?.source ?? initialSource);
  const [settings, setSettings] = useState(
    item
      ? resolveProgramFrame(item, media).settings
      : { ...initialSettings, ...(kind === "text" ? { secondTr: "" } : {}) },
  );
  const [title, setTitle] = useState(item?.title ?? "");
  const [text, setText] = useState(item?.frame.text ?? "");
  const [saving, setSaving] = useState(false);
  const [error, setError] = useState(false);
  const primary = useQuery({
    ...chapterQuery(source.tr, source.book, source.chapter),
    enabled: kind === "verse",
  });
  const secondary = useQuery({
    ...chapterQuery(settings.secondTr || source.tr, source.book, source.chapter),
    enabled: kind === "verse" && Boolean(settings.secondTr),
  });
  const verse = primary.data?.find((verse) => verse.verse === source.verse);
  const secondVerse = secondary.data?.find((verse) => verse.verse === source.verse);
  const ready =
    kind === "text"
      ? Boolean(text.trim())
      : Boolean(verse) &&
        !primary.isFetching &&
        (!settings.secondTr || (Boolean(secondVerse) && !secondary.isFetching));
  const label =
    kind === "verse"
      ? refLabel(books, source.book, source.chapter, source.verse, locale)
      : title.trim();
  const frame: ProjectionFrame = {
    text: kind === "verse" ? stripTags(verse?.text ?? "") : text.trim(),
    secondText: kind === "verse" && settings.secondTr ? stripTags(secondVerse?.text ?? "") : "",
    reference: label,
    translation:
      kind === "verse" ? (translations.find((tr) => tr.id === source.tr)?.name ?? source.tr) : "",
    secondTranslation:
      kind === "verse" && settings.secondTr
        ? (translations.find((tr) => tr.id === settings.secondTr)?.name ?? settings.secondTr)
        : "",
    blackout: false,
    clearText: false,
    settings,
  };
  const save = async (display: boolean) => {
    if (!ready || saving) return;
    setSaving(true);
    setError(false);
    try {
      const next = snapshotItem(
        kind,
        label || text.trim().split("\n")[0] || t("projection.addText"),
        frame,
        kind === "verse" ? source : undefined,
      );
      await onSave(item ? { ...next, id: item.id } : next, display);
      onClose();
    } catch {
      setError(true);
    } finally {
      setSaving(false);
    }
  };
  const backgrounds = [...bibleshowBackgrounds(), ...exclusiveBackgrounds()];
  return (
    <Dialog
      open
      onOpenChange={(open) => {
        if (!open && !saving) onClose();
      }}
    >
      <DialogContent
        aria-describedby={undefined}
        className="flex max-h-[94dvh] w-[calc(100%-1.5rem)] max-w-lg flex-col gap-3 overflow-hidden p-4"
      >
        <DialogHeader>
          <DialogTitle>
            {item
              ? `${t("projection.editItem")} — ${item.title}`
              : t(kind === "verse" ? "projection.programVerse" : "projection.addText")}
          </DialogTitle>
        </DialogHeader>
        <div className="grid shrink-0 grid-cols-3 gap-1">
          {(["content", "backgrounds", "style"] as const).map((id) => (
            <Button
              type="button"
              size="sm"
              key={id}
              aria-pressed={section === id}
              variant={section === id ? "secondary" : "ghost"}
              onClick={() => setSection(id)}
            >
              {t(id === "content" ? "projection.content" : `projection.tab.${id}`)}
            </Button>
          ))}
        </div>
        <div className="min-h-0 space-y-3 overflow-y-auto">
          {section === "content" &&
            (kind === "verse" ? (
              <ProjectionVersePicker
                books={books}
                translations={translations}
                verses={primary.data ?? []}
                source={source}
                secondTr={settings.secondTr}
                onSource={setSource}
                onSecondTr={(secondTr) => setSettings((prev) => ({ ...prev, secondTr }))}
              />
            ) : (
              <>
                <label className="grid gap-1 text-sm">
                  {t("projection.slideTitle")}
                  <input
                    aria-label={t("projection.slideTitle")}
                    value={title}
                    onChange={(event) => setTitle(event.target.value)}
                    className="rounded-md border border-border bg-background p-2 text-foreground"
                  />
                </label>
                <label className="grid gap-1 text-sm">
                  {t("projection.slideText")}
                  <textarea
                    aria-label={t("projection.slideText")}
                    value={text}
                    rows={3}
                    onChange={(event) => setText(event.target.value)}
                    className="rounded-md border border-border bg-background p-2 text-foreground"
                  />
                </label>
              </>
            ))}
          {section === "backgrounds" && (
            <label className="grid gap-1 text-sm">
              {t("projection.slideBackground")}
              <select
                aria-label={t("projection.slideBackground")}
                value={settings.bgId}
                onChange={(event) => {
                  const bgId = event.target.value;
                  setSettings((prev) => ({
                    ...prev,
                    bgId,
                    bgUrl:
                      media.find((image) => image.id === bgId)?.url ??
                      backgrounds.find((image) => image.id === bgId)?.full ??
                      "",
                  }));
                }}
                className="h-9 w-full rounded-md border border-border bg-background px-2 text-foreground"
              >
                <optgroup label={t("projection.myBackgrounds")}>
                  {media.map((image) => (
                    <option key={image.id} value={image.id}>
                      {image.name}
                    </option>
                  ))}
                </optgroup>
                <optgroup label={t("projection.solids")}>
                  {SOLID_BACKDROPS.map((solid) => (
                    <option key={solid.id} value={solid.id}>
                      {t(`projection.${solid.id}`)}
                    </option>
                  ))}
                  <option value="transparent">{t("projection.transparent")}</option>
                  <option value="chroma-green">{t("projection.chroma")}</option>
                </optgroup>
                <optgroup label={t("projection.tab.backgrounds")}>
                  {backgrounds.map((image) => (
                    <option key={image.id} value={image.id}>
                      {image.id}
                    </option>
                  ))}
                </optgroup>
              </select>
            </label>
          )}
          {section === "style" && (
            <div className="grid items-center gap-3 min-[480px]:grid-cols-[minmax(0,1fr)_8rem]">
              <ProjectionStyleControls
                settings={settings}
                onChangeSettings={(patch) => setSettings((prev) => ({ ...prev, ...patch }))}
              />
              <div className="aspect-video w-full overflow-hidden rounded-md border border-border">
                <ProjectionCanvas frame={frame} />
              </div>
            </div>
          )}
          {kind === "verse" &&
            (primary.isFetching || (Boolean(settings.secondTr) && secondary.isFetching)) && (
              <p role="status" className="text-xs text-muted-foreground">
                {t("projection.loadingVerse")}
              </p>
            )}
          {kind === "verse" &&
            (primary.isError ||
              (Boolean(settings.secondTr) && secondary.isError) ||
              (!primary.isFetching && !verse) ||
              (Boolean(settings.secondTr) && !secondary.isFetching && !secondVerse)) && (
              <div role="alert" className="text-sm text-destructive">
                {t("projection.verseError")}
                <Button
                  type="button"
                  variant="ghost"
                  size="sm"
                  onClick={() => {
                    void primary.refetch();
                    if (settings.secondTr) void secondary.refetch();
                  }}
                >
                  {t("projection.retryVerse")}
                </Button>
              </div>
            )}
          {section !== "style" && (
            <div className="aspect-video w-full overflow-hidden rounded-md border border-border">
              <ProjectionCanvas frame={frame} />
            </div>
          )}
          {error && (
            <p role="alert" className="text-sm text-destructive">
              {t("projection.storageError")}
            </p>
          )}
        </div>
        <div className="grid shrink-0 grid-cols-2 gap-2">
          <Button
            type="button"
            size="sm"
            variant="outline"
            className="h-auto min-h-9 whitespace-normal"
            disabled={!ready || saving}
            onClick={() => void save(false)}
          >
            <Save />
            {t("projection.saveProgram")}
          </Button>
          <Button
            type="button"
            size="sm"
            className="h-auto min-h-9 whitespace-normal"
            disabled={!ready || saving}
            onClick={() => void save(true)}
          >
            <Send />
            {t("projection.saveDisplay")}
          </Button>
        </div>
      </DialogContent>
    </Dialog>
  );
}
