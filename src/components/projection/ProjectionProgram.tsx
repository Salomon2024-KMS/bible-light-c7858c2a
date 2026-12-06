import { useEffect, useState } from "react";
import {
  ArrowDown,
  ArrowUp,
  ChevronLeft,
  ChevronRight,
  Pencil,
  Play,
  Plus,
  Save,
  Trash2,
  Type,
  X,
} from "lucide-react";
import { Button } from "@/components/ui/button";
import { useI18n } from "@/i18n/I18nProvider";
import {
  resolveProgramFrame,
  type ProgramItem,
  type ProjectionMedia,
  type ProjectionProgram,
} from "@/lib/projection-program";
import { SOLID_BACKDROPS, type ProjectionSettings } from "@/lib/projection";
import { bibleshowBackgrounds, exclusiveBackgrounds } from "@/lib/backgrounds";
import { ProjectionCanvas } from "./ProjectionCanvas";
import { ProjectionStyleControls } from "./ProjectionStyleControls";
interface Props {
  settings: ProjectionSettings;
  program: ProjectionProgram;
  media: ProjectionMedia[];
  activeId: string;
  busy: boolean;
  canAddVerse: boolean;
  onName: (name: string) => void;
  onAddVerse: () => void;
  onText: (
    title: string,
    text: string,
    id?: string,
    settings?: ProjectionSettings,
  ) => Promise<void>;
  onMove: (id: string, direction: -1 | 1) => void;
  onRemove: (id: string) => void;
  onClear: () => void;
  onPlay: (item: ProgramItem) => void;
  onEditing: (editing: boolean) => void;
}
export function ProjectionProgramPanel({
  settings,
  program,
  media,
  activeId,
  busy,
  canAddVerse,
  onName,
  onAddVerse,
  onText,
  onMove,
  onRemove,
  onClear,
  onPlay,
  onEditing,
}: Props) {
  const { t } = useI18n();
  const [editing, setEditing] = useState(false);
  const [saving, setSaving] = useState(false);
  useEffect(() => {
    onEditing(editing);
  }, [editing, onEditing]);
  const [editId, setEditId] = useState<string | undefined>();
  const [title, setTitle] = useState("");
  const [text, setText] = useState("");
  const [draftSettings, setDraftSettings] = useState(settings);
  const backgrounds = [...bibleshowBackgrounds(), ...exclusiveBackgrounds()];
  const index = program.items.findIndex((item) => item.id === activeId);
  const step = (dir: -1 | 1) => {
    const item = program.items[index < 0 ? 0 : index + dir];
    if (item) onPlay(item);
  };
  return (
    <div className="space-y-2">
      <label className="block space-y-1">
        <span className="text-xs opacity-75">{t("projection.programName")}</span>
        <input
          className="w-full rounded-md border border-border bg-background px-3 py-2 text-foreground"
          disabled={busy}
          value={program.name}
          onChange={(e) => onName(e.target.value)}
        />
      </label>
      <div className="flex flex-wrap gap-2">
        <Button size="sm" disabled={busy || !canAddVerse} onClick={onAddVerse}>
          <Plus />
          {t("projection.addToQueue")}
        </Button>
        <Button
          variant="outline"
          size="sm"
          disabled={busy}
          onClick={() => {
            setEditing(true);
            setEditId(undefined);
            setTitle("");
            setText("");
            setDraftSettings({ ...settings });
          }}
        >
          <Type />
          {t("projection.addText")}
        </Button>
      </div>
      {editing && (
        <form
          id="projection-text-editor"
          className="space-y-3 border-y border-border py-3"
          onSubmit={async (e) => {
            e.preventDefault();
            if (!text.trim()) return;
            setSaving(true);
            try {
              await onText(title.trim(), text.trim(), editId, draftSettings);
              setEditing(false);
            } catch {
              /* The parent displays the storage error; retain the draft. */
            } finally {
              setSaving(false);
            }
          }}
        >
          <label className="block space-y-1">
            <span>{t("projection.slideTitle")}</span>
            <input
              required
              aria-label={t("projection.slideTitle")}
              value={title}
              onChange={(e) => setTitle(e.target.value)}
              className="w-full rounded-md border border-border bg-background p-2 text-foreground"
            />
          </label>
          <label className="block space-y-1">
            <span>{t("projection.slideText")}</span>
            <textarea
              aria-label={t("projection.slideText")}
              required
              rows={3}
              value={text}
              onChange={(e) => setText(e.target.value)}
              className="w-full resize-y rounded-md border border-border bg-background p-2 text-foreground"
            />
          </label>
          <label className="block space-y-1">
            <span>{t("projection.slideBackground")}</span>
            <select
              aria-label={t("projection.slideBackground")}
              value={draftSettings.bgId}
              className="w-full rounded-md border border-border bg-background p-2 text-foreground"
              onChange={(e) => {
                const id = e.target.value;
                const personal = media.find((image) => image.id === id);
                const photo = backgrounds.find((image) => image.id === id);
                setDraftSettings((prev) => ({
                  ...prev,
                  bgId: id,
                  bgUrl: personal?.url ?? photo?.full ?? "",
                }));
              }}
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
          <ProjectionStyleControls
            settings={draftSettings}
            onChangeSettings={(patch) => setDraftSettings((prev) => ({ ...prev, ...patch }))}
          />
          <div className="aspect-video overflow-hidden rounded-md">
            <ProjectionCanvas
              frame={{
                text,
                secondText: "",
                reference: title,
                translation: "",
                secondTranslation: "",
                blackout: false,
                clearText: false,
                settings: { ...draftSettings, showRef: true },
              }}
            />
          </div>
          <div className="flex gap-2">
            <Button size="sm" type="submit" disabled={busy || saving || !text.trim()}>
              <Save />
              {t("projection.saveSlide")}
            </Button>
            <Button variant="ghost" size="sm" onClick={() => setEditing(false)} type="button">
              <X />
              {t("projection.cancel")}
            </Button>
          </div>
        </form>
      )}
      <div className="flex items-center justify-between gap-2">
        <div className="flex gap-1">
          <Button
            variant="outline"
            size="icon"
            title={t("projection.programPrev")}
            aria-label={t("projection.programPrev")}
            disabled={index <= 0}
            onClick={() => step(-1)}
          >
            <ChevronLeft />
          </Button>
          <Button
            variant="outline"
            size="icon"
            title={t("projection.programNext")}
            aria-label={t("projection.programNext")}
            disabled={!program.items.length || index === program.items.length - 1}
            onClick={() => step(1)}
          >
            <ChevronRight />
          </Button>
        </div>
        <Button
          variant="ghost"
          size="sm"
          disabled={busy || !program.items.length}
          onClick={() => {
            if (window.confirm(t("projection.clearConfirm"))) onClear();
          }}
        >
          <Trash2 />
          {t("projection.clearProgram")}
        </Button>
      </div>
      <ol className="space-y-2">
        {program.items.map((item, idx) => (
          <li
            key={item.id}
            className={`rounded-md border p-2 ${activeId === item.id ? "border-gold bg-gold/10" : "border-border/40"}`}
          >
            <Button
              variant="ghost"
              className="h-auto w-full justify-start gap-2 whitespace-normal p-0 text-left"
              onClick={() => onPlay(item)}
              disabled={!item.frame.text}
            >
              <span className="relative aspect-video w-20 shrink-0 overflow-hidden rounded-sm">
                <ProjectionCanvas frame={resolveProgramFrame(item, media)} />
              </span>
              <span className="min-w-0 flex-1 break-words text-xs">
                {idx + 1}. {item.title}
              </span>
              <Play className="size-4 shrink-0" />
            </Button>
            <div className="mt-2 flex justify-end gap-1">
              <Button
                variant="ghost"
                size="icon"
                title={t("projection.moveUp")}
                aria-label={t("projection.moveUp")}
                disabled={busy || idx === 0}
                onClick={() => onMove(item.id, -1)}
              >
                <ArrowUp />
              </Button>
              <Button
                variant="ghost"
                size="icon"
                title={t("projection.moveDown")}
                aria-label={t("projection.moveDown")}
                disabled={busy || idx === program.items.length - 1}
                onClick={() => onMove(item.id, 1)}
              >
                <ArrowDown />
              </Button>
              {item.kind === "text" && (
                <Button
                  variant="ghost"
                  size="icon"
                  title={t("projection.editSlide")}
                  aria-label={t("projection.editSlide")}
                  onClick={() => {
                    setEditing(true);
                    setEditId(item.id);
                    setTitle(item.title);
                    setText(item.frame.text);
                    setDraftSettings(resolveProgramFrame(item, media).settings);
                  }}
                >
                  <Pencil />
                </Button>
              )}
              <Button
                variant="ghost"
                size="icon"
                title={t("projection.remove")}
                aria-label={t("projection.remove")}
                disabled={busy}
                onClick={() => onRemove(item.id)}
              >
                <Trash2 />
              </Button>
            </div>
          </li>
        ))}
      </ol>
      {!program.items.length && (
        <p className="py-4 text-center text-sm opacity-75">{t("projection.queueEmpty")}</p>
      )}
    </div>
  );
}
