import { useMemo, useState, type ReactNode } from "react";
import { Plus, Save, X } from "lucide-react";
import { useI18n } from "@/i18n/I18nProvider";
import { Button } from "@/components/ui/button";
import { Scan, Square } from "lucide-react";
import {
  BG_CATEGORIES,
  bibleshowBackgrounds,
  exclusiveBackgrounds,
  type BgCategory,
} from "@/lib/backgrounds";
import { refLabel, type Book, type Translation, type Verse } from "@/lib/bible";
import { filterBooksForTranslation } from "@/lib/embedded-bibles";
import { SOLID_BACKDROPS, type ProjectionSettings } from "@/lib/projection";

export type DrawerTab = "display" | "program";
import { ProjectionStyleControls } from "./ProjectionStyleControls";

interface Props {
  open: boolean;
  tab: DrawerTab;
  onTabChange: (tab: DrawerTab) => void;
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
  editorOpen: boolean;
  busy: boolean;
  notice: ReactNode;
  mediaGallery: ReactNode;
  onAddToQueue: () => void;
}

export function ProjectionDrawer({
  open,
  tab,
  onTabChange,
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
  editorOpen,
  busy,
  notice,
  mediaGallery,
  onAddToQueue,
}: Props) {
  const { t, locale } = useI18n();
  const [section, setSection] = useState<"queue" | "backgrounds" | "style">("queue");
  const [displaySection, setDisplaySection] = useState<"passage" | "program">("program");
  const [bgCat, setBgCat] = useState<BgCategory | "all">("all");

  const availableBooks = useMemo(() => filterBooksForTranslation(books, tr), [books, tr]);
  const curBook = books.find((b) => b.num === book);
  const chapterNums = useMemo(
    () => Array.from({ length: curBook?.chapters ?? 1 }, (_, i) => i + 1),
    [curBook?.chapters],
  );
  const photoList = useMemo(() => {
    const cat = bgCat === "all" ? undefined : bgCat;
    return [...bibleshowBackgrounds(cat), ...exclusiveBackgrounds(cat)];
  }, [bgCat]);

  if (!open) return null;

  const tabs: { id: DrawerTab; label: string }[] = [
    { id: "display", label: t("projection.tab.display") },
    { id: "program", label: `${t("projection.tab.queue")} (${programCount})` },
  ];

  return (
    <aside className="projection-hud fixed inset-y-0 right-0 z-50 flex w-full max-w-sm flex-col border-l shadow-2xl">
      <div className="flex items-center justify-between border-b border-border/30 px-4 py-3">
        <h2 className="font-display text-lg font-semibold">{t("projection.title")}</h2>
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

      <div className="grid grid-cols-2 gap-1 border-b border-border/30 p-2 text-xs font-medium">
        {tabs.map((item) => (
          <Button
            key={item.id}
            variant="ghost"
            aria-pressed={tab === item.id}
            type="button"
            onClick={() => onTabChange(item.id)}
            className={`rounded-lg px-2 py-2 transition ${tab === item.id ? "bg-gold text-gold-foreground font-semibold" : "opacity-80 hover:opacity-100"}`}
          >
            {item.label}
          </Button>
        ))}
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
          <>
            <div className="space-y-1.5">
              <label className="text-xs opacity-75">{t("projection.version")}</label>
              <select
                value={tr}
                onChange={(e) => onChangeTr(e.target.value)}
                className="w-full rounded-xl border border-border/40 bg-card/20 px-3 py-2 text-sm text-inherit"
              >
                {translations.map((item) => (
                  <option key={item.id} value={item.id} className="bg-card text-card-foreground">
                    {item.name}
                  </option>
                ))}
              </select>
            </div>

            <div className="space-y-1.5">
              <label className="text-xs opacity-75">{t("projection.secondVersion")}</label>
              <select
                value={settings.secondTr}
                onChange={(e) => onChangeSettings({ secondTr: e.target.value })}
                className="w-full rounded-xl border border-border/40 bg-card/20 px-3 py-2 text-sm text-inherit"
              >
                <option value="" className="bg-card text-card-foreground">
                  {t("projection.none")}
                </option>
                {translations
                  .filter((item) => item.id !== tr)
                  .map((item) => (
                    <option key={item.id} value={item.id} className="bg-card text-card-foreground">
                      {item.name}
                    </option>
                  ))}
              </select>
            </div>

            <div className="grid grid-cols-[1fr_5.5rem] gap-2">
              <select
                value={book}
                onChange={(e) => onSelectRef(Number(e.target.value), 1, 1)}
                className="rounded-xl border border-border/40 bg-card/20 px-3 py-2 text-sm text-inherit"
              >
                {availableBooks.map((b) => (
                  <option key={b.num} value={b.num} className="bg-card text-card-foreground">
                    {locale === "en" ? b.name_en : b.name_fr}
                  </option>
                ))}
              </select>
              <select
                value={chapter}
                onChange={(e) => onSelectRef(book, Number(e.target.value), 1)}
                className="rounded-xl border border-border/40 bg-card/20 px-3 py-2 text-sm text-inherit"
              >
                {chapterNums.map((c) => (
                  <option key={c} value={c} className="bg-card text-card-foreground">
                    Ch. {c}
                  </option>
                ))}
              </select>
            </div>

            <Button
              type="button"
              onClick={onAddToQueue}
              className="flex w-full items-center justify-center gap-2 rounded-xl bg-gold px-3 py-2.5 text-xs font-semibold text-gold-foreground"
            >
              <Plus className="h-4 w-4" />
              {t("projection.addToQueue")} ({refLabel(books, book, chapter, verse, locale)})
            </Button>

            <div className="grid grid-cols-6 gap-1.5">
              {verses.map((v) => (
                <Button
                  key={v.verse}
                  type="button"
                  onClick={() => onSelectRef(book, chapter, v.verse)}
                  className={`rounded-lg py-2 text-xs font-semibold transition ${
                    v.verse === verse ? "bg-gold text-gold-foreground" : "projection-btn"
                  }`}
                >
                  {v.verse}
                </Button>
              ))}
            </div>
          </>
        )}

        {tab === "program" && section === "backgrounds" && (
          <>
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

            <div className="flex flex-wrap gap-1.5">
              <Button
                type="button"
                onClick={() => setBgCat("all")}
                className={`rounded-full px-2.5 py-1 text-xs ${bgCat === "all" ? "bg-gold text-gold-foreground font-semibold" : "projection-btn"}`}
              >
                {t("projection.all")} ({photoList.length})
              </Button>
              {BG_CATEGORIES.map((c) => (
                <Button
                  key={c.id}
                  type="button"
                  onClick={() => setBgCat(c.id)}
                  className={`rounded-full px-2.5 py-1 text-xs ${bgCat === c.id ? "bg-gold text-gold-foreground font-semibold" : "projection-btn"}`}
                >
                  {c.emoji} {c.id}
                </Button>
              ))}
            </div>

            <div className="grid grid-cols-3 gap-2">
              {photoList.map((bg) => (
                <Button
                  key={bg.id}
                  type="button"
                  onClick={() => onChangeSettings({ bgId: bg.id, bgUrl: bg.full })}
                  className={`aspect-video overflow-hidden rounded-lg border transition ${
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
          <Button
            size="sm"
            className="w-full"
            disabled={busy}
            type={editorOpen && section === "queue" ? "submit" : "button"}
            form={editorOpen && section === "queue" ? "projection-text-editor" : undefined}
            onClick={editorOpen && section === "queue" ? undefined : onSave}
          >
            <Save />
            {t("projection.saveDisplay")}
          </Button>
        </div>
      )}
    </aside>
  );
}
