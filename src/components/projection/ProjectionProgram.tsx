import {
  ArrowDown,
  ArrowUp,
  ChevronLeft,
  ChevronRight,
  Pencil,
  Play,
  Plus,
  Trash2,
  Type,
} from "lucide-react";
import { Button } from "@/components/ui/button";
import { useI18n } from "@/i18n/I18nProvider";
import {
  resolveProgramFrame,
  type ProgramItem,
  type ProjectionMedia,
  type ProjectionProgram,
} from "@/lib/projection-program";
import { ProjectionCanvas } from "./ProjectionCanvas";
interface Props {
  program: ProjectionProgram;
  media: ProjectionMedia[];
  activeId: string;
  busy: boolean;
  onName: (name: string) => void;
  onAddVerse: () => void;
  onAddText: () => void;
  onEdit: (item: ProgramItem) => void;
  onMove: (id: string, direction: -1 | 1) => void;
  onRemove: (id: string) => void;
  onClear: () => void;
  onPlay: (item: ProgramItem) => void;
}
export function ProjectionProgramPanel({
  program,
  media,
  activeId,
  busy,
  onName,
  onAddVerse,
  onAddText,
  onEdit,
  onMove,
  onRemove,
  onClear,
  onPlay,
}: Props) {
  const { t } = useI18n();
  const index = program.items.findIndex((item) => item.id === activeId);
  const step = (dir: -1 | 1) => {
    const item = program.items[index < 0 ? 0 : index + dir];
    if (item) onPlay(item);
  };
  return (
    <div className="space-y-2">
      <label className="grid gap-1 text-xs">
        {t("projection.programName")}
        <input
          className="w-full rounded-md border border-border bg-background px-3 py-2 text-foreground"
          disabled={busy}
          value={program.name}
          onChange={(event) => onName(event.target.value)}
        />
      </label>
      <div className="grid grid-cols-2 gap-2">
        <Button
          size="sm"
          className="h-auto min-h-9 whitespace-normal"
          disabled={busy}
          onClick={onAddVerse}
        >
          <Plus />
          {t("projection.programVerse")}
        </Button>
        <Button
          variant="outline"
          size="sm"
          className="h-auto min-h-9 whitespace-normal"
          disabled={busy}
          onClick={onAddText}
        >
          <Type />
          {t("projection.addText")}
        </Button>
      </div>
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
              aria-label={`${t("projection.editItem")} ${item.title}`}
              className="h-auto w-full justify-start gap-2 whitespace-normal p-0 text-left"
              onClick={() => onEdit(item)}
              disabled={busy}
            >
              <span className="relative aspect-video w-20 shrink-0 overflow-hidden rounded-sm">
                <ProjectionCanvas frame={resolveProgramFrame(item, media)} />
              </span>
              <span className="min-w-0 flex-1 break-words text-xs">
                {idx + 1}. {item.title}
              </span>
              <Pencil className="size-4 shrink-0" />
            </Button>
            <div className="mt-1 flex justify-end gap-1">
              <Button
                variant="ghost"
                size="icon"
                title={t("projection.sendLive")}
                aria-label={`${t("projection.sendLive")} ${item.title}`}
                disabled={busy || !item.frame.text}
                onClick={() => onPlay(item)}
              >
                <Play />
              </Button>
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
        <p className="py-3 text-center text-sm opacity-75">{t("projection.queueEmpty")}</p>
      )}
    </div>
  );
}
