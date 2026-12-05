import { useMemo, useState } from "react";
import { Plus, Trash2, X } from "lucide-react";
import { useI18n } from "@/i18n/I18nProvider";
import { Button } from "@/components/ui/button";
import { Monitor, RectangleHorizontal, Scan, Square } from "lucide-react";
import { BG_CATEGORIES, bibleshowBackgrounds, exclusiveBackgrounds, type BgCategory } from "@/lib/backgrounds";
import { refLabel, type Book, type Translation, type Verse } from "@/lib/bible";
import { filterBooksForTranslation } from "@/lib/embedded-bibles";
import {
  SOLID_BACKDROPS,
  type ProjectionAlign,
  type ProjectionFont,
  type ProjectionQueueItem,
  type ProjectionSettings,
} from "@/lib/projection";

export type DrawerTab = "passage" | "backgrounds" | "style" | "queue";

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
  queue: ProjectionQueueItem[];
  onAddToQueue: () => void;
  onRemoveQueueItem: (index: number) => void;
  onClearQueue: () => void;
  onJumpQueueItem: (item: ProjectionQueueItem) => void;
}

export function ProjectionDrawer({
  open, tab, onTabChange, onClose, books, translations, verses,
  tr, book, chapter, verse, onChangeTr, onSelectRef,
  settings, onChangeSettings, queue, onAddToQueue, onRemoveQueueItem, onClearQueue, onJumpQueueItem,
}: Props) {
  const { t, locale } = useI18n();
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
    { id: "passage", label: t("projection.tab.passage") },
    { id: "backgrounds", label: t("projection.tab.backgrounds") },
    { id: "style", label: t("projection.tab.style") },
    { id: "queue", label: `${t("projection.tab.queue")} (${queue.length})` },
  ];

  return (
    <aside className="projection-hud fixed inset-y-0 right-0 z-50 flex w-full max-w-sm flex-col border-l shadow-2xl">
      <div className="flex items-center justify-between border-b border-border/30 px-4 py-3">
        <h2 className="font-display text-lg font-semibold">{t("projection.title")}</h2>
        <button type="button" onClick={onClose} aria-label={t("projection.quit")} className="projection-btn grid h-9 w-9 place-items-center rounded-full">
          <X className="h-4 w-4" />
        </button>
      </div>

      <div className="grid grid-cols-4 gap-1 border-b border-border/30 p-2 text-xs font-medium">
        {tabs.map((item) => (
          <button
            key={item.id}
            type="button"
            onClick={() => onTabChange(item.id)}
            className={`rounded-lg px-2 py-2 transition ${tab === item.id ? "bg-gold text-gold-foreground font-semibold" : "opacity-80 hover:opacity-100"}`}
          >
            {item.label}
          </button>
        ))}
      </div>

      <div className="flex-1 space-y-4 overflow-y-auto p-4 text-sm">
        {tab === "passage" && (
          <>
            <div className="space-y-1.5">
              <label className="text-xs opacity-75">Version</label>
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
                <option value="" className="bg-card text-card-foreground">{t("projection.none")}</option>
                {translations.filter((item) => item.id !== tr).map((item) => (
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
                  <option key={c} value={c} className="bg-card text-card-foreground">Ch. {c}</option>
                ))}
              </select>
            </div>

            <button
              type="button"
              onClick={onAddToQueue}
              className="flex w-full items-center justify-center gap-2 rounded-xl bg-gold px-3 py-2.5 text-xs font-semibold text-gold-foreground"
            >
              <Plus className="h-4 w-4" />
              {t("projection.addToQueue")} ({refLabel(books, book, chapter, verse, locale)})
            </button>

            <div className="grid grid-cols-6 gap-1.5">
              {verses.map((v) => (
                <button
                  key={v.verse}
                  type="button"
                  onClick={() => onSelectRef(book, chapter, v.verse)}
                  className={`rounded-lg py-2 text-xs font-semibold transition ${
                    v.verse === verse ? "bg-gold text-gold-foreground" : "projection-btn"
                  }`}
                >
                  {v.verse}
                </button>
              ))}
            </div>
          </>
        )}

        {tab === "backgrounds" && (
          <>
            <div className="grid grid-cols-2 gap-2">
              {(["transparent", "chroma-green"] as const).map((id) => (
                <Button key={id} variant="outline" aria-pressed={settings.bgId === id}
                  onClick={() => onChangeSettings({ bgId: id, bgUrl: "" })}
                  className={settings.bgId === id ? "border-gold ring-2 ring-gold" : ""}>
                  {id === "transparent" ? <Scan /> : <Square className="projection-chroma-swatch" />}
                  {t(id === "transparent" ? "projection.transparent" : "projection.chroma")}
                </Button>
              ))}
            </div>
            <div>
              <p className="mb-2 text-xs font-semibold uppercase tracking-wider opacity-70">{t("projection.solids")}</p>
              <div className="grid grid-cols-2 gap-2">
                {SOLID_BACKDROPS.map((solid) => (
                  <button
                    key={solid.id}
                    type="button"
                    onClick={() => onChangeSettings({ bgId: solid.id, bgUrl: "" })}
                    style={{ background: solid.css }}
                    className={`h-12 rounded-xl border text-xs font-semibold transition ${
                      settings.bgId === solid.id ? "border-gold ring-2 ring-gold" : "border-border/30"
                    }`}
                  >
                    {solid.label}
                  </button>
                ))}
              </div>
            </div>

            <div className="flex flex-wrap gap-1.5">
              <button
                type="button"
                onClick={() => setBgCat("all")}
                className={`rounded-full px-2.5 py-1 text-xs ${bgCat === "all" ? "bg-gold text-gold-foreground font-semibold" : "projection-btn"}`}
              >
                {t("projection.all")} ({photoList.length})
              </button>
              {BG_CATEGORIES.map((c) => (
                <button
                  key={c.id}
                  type="button"
                  onClick={() => setBgCat(c.id)}
                  className={`rounded-full px-2.5 py-1 text-xs ${bgCat === c.id ? "bg-gold text-gold-foreground font-semibold" : "projection-btn"}`}
                >
                  {c.emoji} {c.id}
                </button>
              ))}
            </div>

            <div className="grid grid-cols-3 gap-2">
              {photoList.map((bg) => (
                <button
                  key={bg.id}
                  type="button"
                  onClick={() => onChangeSettings({ bgId: bg.id, bgUrl: bg.full })}
                  className={`aspect-video overflow-hidden rounded-lg border transition ${
                    settings.bgId === bg.id ? "border-gold ring-2 ring-gold" : "border-border/20 opacity-90 hover:opacity-100"
                  }`}
                >
                  <img src={bg.thumb} alt="" loading="lazy" className="h-full w-full object-cover" />
                </button>
              ))}
            </div>
          </>
        )}

        {tab === "style" && (
          <div className="space-y-4">
            <div className="space-y-1.5">
              <span className="text-xs opacity-80">{t("projection.layout")}</span>
              <div className="grid grid-cols-2 gap-2">
                {(["full", "lower-third"] as const).map((layout) => (
                  <Button key={layout} variant="outline" aria-pressed={settings.layout === layout}
                    onClick={() => onChangeSettings({ layout })}
                    className={`h-auto min-h-10 whitespace-normal ${settings.layout === layout ? "border-gold ring-2 ring-gold" : ""}`}>
                    {layout === "full" ? <Monitor /> : <RectangleHorizontal />}
                    {t(layout === "full" ? "projection.fullLayout" : "projection.lowerThird")}
                  </Button>
                ))}
              </div>
            </div>
            <label className="block space-y-1.5">
              <span className="flex justify-between text-xs opacity-80">
                <span>{t("projection.fontSize")}</span>
                <span>{settings.fontSize} px</span>
              </span>
              <input
                type="range" min={22} max={96} step={2} value={settings.fontSize}
                onChange={(e) => onChangeSettings({ fontSize: Number(e.target.value) })}
                className="w-full accent-gold"
              />
            </label>

            <label className="block space-y-1.5">
              <span className="flex justify-between text-xs opacity-80">
                <span>{t("projection.overlay")}</span>
                <span>{Math.round(settings.overlay * 100)}%</span>
              </span>
              <input
                type="range" min={0} max={90} step={5} value={Math.round(settings.overlay * 100)}
                onChange={(e) => onChangeSettings({ overlay: Number(e.target.value) / 100 })}
                className="w-full accent-gold"
              />
            </label>

            <label className="block space-y-1.5">
              <span className="flex justify-between text-xs opacity-80">
                <span>{t("projection.blur")}</span>
                <span>{settings.blur} px</span>
              </span>
              <input
                type="range" min={0} max={16} step={1} value={settings.blur}
                onChange={(e) => onChangeSettings({ blur: Number(e.target.value) })}
                className="w-full accent-gold"
              />
            </label>

            <div className="space-y-1.5">
              <span className="text-xs opacity-80">{t("projection.font")}</span>
              <div className="grid grid-cols-3 gap-2">
                {(["serif", "sans", "display"] as ProjectionFont[]).map((font) => (
                  <button
                    key={font}
                    type="button"
                    onClick={() => onChangeSettings({ font })}
                    className={`rounded-xl py-2 text-xs font-semibold capitalize ${
                      settings.font === font ? "bg-gold text-gold-foreground" : "projection-btn"
                    }`}
                  >
                    {font}
                  </button>
                ))}
              </div>
            </div>

            <div className="space-y-1.5">
              <span className="text-xs opacity-80">{t("projection.align")}</span>
              <div className="grid grid-cols-2 gap-2">
                {(["center", "left"] as ProjectionAlign[]).map((align) => (
                  <button
                    key={align}
                    type="button"
                    onClick={() => onChangeSettings({ align })}
                    className={`rounded-xl py-2 text-xs font-semibold capitalize ${
                      settings.align === align ? "bg-gold text-gold-foreground" : "projection-btn"
                    }`}
                  >
                    {align === "center" ? "Centré" : "Gauche"}
                  </button>
                ))}
              </div>
            </div>

            <label className="flex items-center justify-between rounded-xl border border-border/30 px-3 py-2.5">
              <span className="text-xs">{t("projection.showRef")}</span>
              <input
                type="checkbox"
                checked={settings.showRef}
                onChange={(e) => onChangeSettings({ showRef: e.target.checked })}
                className="h-4 w-4 accent-gold"
              />
            </label>
          </div>
        )}

        {tab === "queue" && (
          <div className="space-y-2.5">
            <div className="flex items-center justify-between">
              <button
                type="button"
                onClick={onAddToQueue}
                className="inline-flex items-center gap-1.5 rounded-xl bg-gold px-3 py-2 text-xs font-semibold text-gold-foreground"
              >
                <Plus className="h-3.5 w-3.5" /> {t("projection.addToQueue")}
              </button>
              {queue.length > 0 && (
                <button type="button" onClick={onClearQueue} className="text-xs opacity-70 hover:text-gold">
                  Vider
                </button>
              )}
            </div>

            {queue.length === 0 ? (
              <p className="py-8 text-center text-xs opacity-70">{t("projection.queueEmpty")}</p>
            ) : (
              <ul className="space-y-1.5">
                {queue.map((item, idx) => (
                  <li key={`${item.book}-${item.chapter}-${item.verse}-${idx}`} className="flex items-center gap-2 rounded-xl border border-border/30 p-2">
                    <button
                      type="button"
                      onClick={() => onJumpQueueItem(item)}
                      className="min-w-0 flex-1 truncate text-left text-xs font-medium hover:text-gold"
                    >
                      {idx + 1}. {item.label}
                    </button>
                    <button
                      type="button"
                      onClick={() => onRemoveQueueItem(idx)}
                      aria-label="Supprimer"
                      className="opacity-60 hover:text-gold"
                    >
                      <Trash2 className="h-3.5 w-3.5" />
                    </button>
                  </li>
                ))}
              </ul>
            )}
          </div>
        )}
      </div>
    </aside>
  );
}