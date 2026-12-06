import { ChevronLeft, ChevronRight, Pencil, Play } from "lucide-react";
import { Button } from "@/components/ui/button";
import { useI18n } from "@/i18n/I18nProvider";
import {
  resolveProgramFrame,
  type ProgramItem,
  type ProjectionMedia,
  type ProjectionProgram,
} from "@/lib/projection-program";
import { ProjectionCanvas } from "./ProjectionCanvas";

export function ProjectionDisplay({
  program,
  media,
  activeId,
  onPlay,
  onEdit,
}: {
  program: ProjectionProgram;
  media: ProjectionMedia[];
  activeId: string;
  onPlay: (item: ProgramItem) => void;
  onEdit: (item: ProgramItem) => void;
}) {
  const { t } = useI18n();
  const index = program.items.findIndex((item) => item.id === activeId);
  const step = (offset: number) => {
    const item = program.items[index < 0 ? 0 : index + offset];
    if (item) onPlay(item);
  };
  return (
    <div className="space-y-2">
      <div className="flex items-center justify-between gap-2">
        <span className="min-w-0 truncate text-sm font-semibold">{program.name}</span>
        <div className="flex gap-1">
          <Button
            variant="outline"
            size="icon"
            aria-label={t("projection.programPrev")}
            disabled={index <= 0}
            onClick={() => step(-1)}
          >
            <ChevronLeft />
          </Button>
          <Button
            variant="outline"
            size="icon"
            aria-label={t("projection.programNext")}
            disabled={!program.items.length || index === program.items.length - 1}
            onClick={() => step(1)}
          >
            <ChevronRight />
          </Button>
        </div>
      </div>
      <ol className="space-y-1.5">
        {program.items.map((item, index) => (
          <li key={item.id} className="flex items-center gap-1">
            <Button
              variant="outline"
              aria-label={`${t("projection.editItem")} ${item.title}`}
              disabled={!item.frame.text}
              className={`h-auto min-w-0 flex-1 justify-start gap-2 whitespace-normal p-2 text-left ${activeId === item.id ? "border-gold bg-gold/10" : ""}`}
              onClick={() => onEdit(item)}
            >
              <span className="aspect-video w-16 shrink-0 overflow-hidden rounded-sm">
                <ProjectionCanvas frame={resolveProgramFrame(item, media)} />
              </span>
              <span className="min-w-0 flex-1 break-words text-xs">
                {index + 1}. {item.title}
              </span>
              <Pencil className="size-4 shrink-0" />
            </Button>
            <Button
              size="icon"
              variant="outline"
              className="shrink-0"
              title={t("projection.sendLive")}
              aria-label={`${t("projection.sendLive")} ${item.title}`}
              disabled={!item.frame.text}
              onClick={() => onPlay(item)}
            >
              <Play />
            </Button>
          </li>
        ))}
      </ol>
      {!program.items.length && (
        <p className="py-3 text-center text-sm opacity-75">{t("projection.queueEmpty")}</p>
      )}
    </div>
  );
}
