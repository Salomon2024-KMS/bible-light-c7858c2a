import { useMemo, useState, type ReactNode } from "react";
import { Save, X } from "lucide-react";
import { useI18n } from "@/i18n/I18nProvider";
import { Button } from "@/components/ui/button";
import { Scan, Square } from "lucide-react";
import {
  BG_CATEGORIES,
  projectionBackgrounds,
  type BgCategory,
  type BackgroundSource,
} from "@/lib/backgrounds";
import { VisualSourceButtons } from "@/components/VisualSourceButtons";
import type { Book, Translation, Verse } from "@/lib/bible";
import { ProjectionVersePicker } from "./ProjectionVersePicker";
import { SOLID_BACKDROPS, type ProjectionSettings } from "@/lib/projection";

export type DrawerTab = "display" | "program";
import { ProjectionStyleControls } from "./ProjectionStyleControls";

interface Props {
  open: boolean;
  tab: DrawerTab;
  onClose: () => void;
  books: Book[];
  translations: Translation[];
  verses: Verse[];
  tr: string;
  book: number;
  chapter: number;
  verse: number;
  onChangeTr: (tr: string) => void;
  onSelectRef: (book: number, chapter: number, verse: number) => void;
  settings: ProjectionSettings;
  onChangeSettings: (patch: Partial<ProjectionSettings>) => void;
  programCount: number;
  programPanel: ReactNode;
  displayPanel: ReactNode;
  onSave: () => void;
  busy: boolean;
  notice: ReactNode;
  mediaGallery: ReactNode;
}

export function ProjectionDrawer({
  open,
  tab,
  onClose,
  books,
  translations,
  verses,
  tr,
  book,
  chapter,
  verse,
  onChangeTr,
  onSelectRef,
  settings,
  onChangeSettings,
  programCount,
  programPanel,
  displayPanel,
  onSave,
  busy,
  notice,
  mediaGallery,
}: Props) {
  const { t } = useI18n();
  const [section, setSection] = useState<"queue" | "backgrounds" | "style">("queue");
  const [displaySection, setDisplaySection] = useState<"passage" | "program">("program");
  const [bgSource, setBgSource] = useState<BackgroundSource>("embedded");
  const [bgCat, setBgCat] = useState<BgCategory | "all">("all");

  const photoList = useMemo(() => {
    const cat = bgCat === "all" ? undefined : bgCat;
    return projectionBackgrounds(cat, bgSource);
  }, [bgCat, bgSource]);

  if (!open) return null;

  return (
    <aside className="projection-hud fixed bottom-0 right-0 top-14 z-50 flex w-full max-w-sm flex-col border-l shadow-2xl">
      <div className="flex items-center justify-between border-b border-border/30 px-4 py-3">
        <h2 className="font-display text-lg font-semibold">
          {tab === "program"
            ? `${t("projection.tab.queue")} (${programCount})`
            : t("projection.tab.display")}
        </h2>
        <Button
          variant="ghost"
          type="button"
          onClick={onClose}
          aria-label={t("projection.quit")}
          className="projection-btn grid h-9 w-9 place-items-center rounded-full"
        >
          <X className="h-4 w-4" />
        </Button>
      </div>

      <div
        className={`grid ${tab === "program" ? "grid-cols-3" : "grid-cols-2"} gap-1 border-b border-border/30 px-2 py-1 text-xs`}
      >
        {tab === "program" ? (
          (["queue", "backgrounds", "style"] as const).map((id) => (
            <Button
              key={id}
              size="sm"
              variant={section === id ? "secondary" : "ghost"}
              onClick={() => setSection(id)}
            >
              {t(id === "queue" ? "projection.slides" : `projection.tab.${id}`)}
            </Button>
          ))
        ) : (
          <>
            <Button
              size="sm"
              variant={displaySection === "program" ? "secondary" : "ghost"}
              onClick={() => setDisplaySection("program")}
            >
              {t("projection.slides")}
            </Button>
            <Button
              size="sm"
              variant={displaySection === "passage" ? "secondary" : "ghost"}
              onClick={() => setDisplaySection("passage")}
            >
              {t("projection.verses")}
            </Button>
          </>
        )}
      </div>
      <div className="min-h-0 flex-1 space-y-2 overflow-y-auto p-3 text-sm">
        {notice}
        {tab === "display" && displaySection === "program" && displayPanel}
        {tab === "display" && displaySection === "passage" && (
          <ProjectionVersePicker
            books={books}
            translations={translations}
            verses={verses}
            source={{ tr, book, chapter, verse }}
            secondTr={settings.secondTr}
            onSource={(source) => {
              if (source.tr !== tr) onChangeTr(source.tr);
              onSelectRef(source.book, source.chapter, source.verse);
            }}
            onSecondTr={(secondTr) => onChangeSettings({ secondTr })}
          />
        )}

        {tab === "program" && section === "backgrounds" && (
          <>
            <VisualSourceButtons value={bgSource} onChange={setBgSource} />
            {bgSource === "embedded" && (<>
              {mediaGallery}
              <div className="grid grid-cols-2 gap-2">
                {(["transparent", "chroma-green"] as const).map((id) => (
                  <Button
                    key={id}
                    variant="outline"
                    aria-pressed={settings.bgId === id}
                    onClick={() => onChangeSettings({ bgId: id, bgUrl: "" })}
                    className={settings.bgId === id ? "border-gold ring-2 ring-gold" : ""}
                  >
                    {id === "transparent" ? (
                      <Scan />
                    ) : (
                      <Square className="projection-chroma-swatch" />
                    )}
                    {t(id === "transparent" ? "projection.transparent" : "projection.chroma")}
                  </Button>
                ))}
              </div>
              <div>
                <p className="mb-2 text-xs font-semibold uppercase tracking-wider opacity-70">
                  {t("projection.solids")}
                </p>
                <div className="grid grid-cols-2 gap-2">
                  {SOLID_BACKDROPS.map((solid) => (
                    <Button
                      key={solid.id}
                      type="button"
                      onClick={() => onChangeSettings({ bgId: solid.id, bgUrl: "" })}
                      style={{ background: solid.css }}
                      className={`h-12 rounded-xl border text-xs font-semibold transition ${
                        settings.bgId === solid.id
                          ? "border-gold ring-2 ring-gold"
                          : "border-border/30"
                      }`}
                    >
                      {t(`projection.${solid.id}`)}
                    </Button>
                  ))}
                </div>
              </div>

            </>)}

            <div className="flex flex-wrap gap-1.5">
              <Button
                type="button"
                onClick={() => setBgCat("all")}
                className={`rounded-full px-2.5 py-1 text-xs ${bgCat === "all" ? "bg-gold text-gold-foreground font-semibold" : "projection-btn"}`}
              >
                {t("projection.all")} ({projectionBackgrounds(undefined, bgSource).length})
              </Button>
              {BG_CATEGORIES.map((c) => (
                <Button
                  key={c.id}
                  type="button"
                  onClick={() => setBgCat(c.id)}
                  className={`rounded-full px-2.5 py-1 text-xs ${bgCat === c.id ? "bg-gold text-gold-foreground font-semibold" : "projection-btn"}`}
                >
                  {c.emoji} {t(`studio.cat.${c.id}`)}
                </Button>
              ))}
            </div>

            <div className="grid grid-cols-3 gap-2">
              {photoList.map((bg) => (
                <Button
                  key={bg.id}
                  type="button"
                  variant="ghost"
                  aria-label={bg.id}
                  aria-pressed={settings.bgId === bg.id}
                  onClick={() => onChangeSettings({ bgId: bg.id, bgUrl: bg.full })}
                  className={`h-auto w-full aspect-video overflow-hidden rounded-lg border p-0 transition ${
                    settings.bgId === bg.id
                      ? "border-gold ring-2 ring-gold"
                      : "border-border/20 opacity-90 hover:opacity-100"
                  }`}
                >
                  <img
                    src={bg.thumb}
                    alt=""
                    loading="lazy"
                    className="h-full w-full object-cover"
                  />
                </Button>
              ))}
            </div>
          </>
        )}

        {tab === "program" && section === "style" && (
          <ProjectionStyleControls settings={settings} onChangeSettings={onChangeSettings} />
        )}

        <div hidden={tab !== "program" || section !== "queue"}>{programPanel}</div>
      </div>
      {tab === "program" && (
        <div className="shrink-0 border-t border-border/30 p-2">
          <Button size="sm" className="w-full" disabled={busy} type="button" onClick={onSave}>
            <Save />
            {t("projection.saveDisplay")}
          </Button>
        </div>
      )}
    </aside>
  );
}
