import { z } from "zod";
import { projectionFrameSchema, type ProjectionFrame } from "./projection-sync";
import { passageForImage } from "./passage";
import {
  DEFAULT_PROJECTION_SETTINGS,
  loadProjectionQueue,
  loadProjectionSettings,
  type ProjectionSettings,
} from "./projection";

const sourceSchema = z.object({
  book: z.number().int(),
  chapter: z.number().int(),
  verse: z.number().int(),
  tr: z.string(),
});
export type ProgramVerseSource = z.infer<typeof sourceSchema>;
const itemSchema = z.object({
  id: z.string(),
  kind: z.enum(["verse", "text"]),
  title: z.string(),
  frame: projectionFrameSchema,
  source: sourceSchema.optional(),
});
const programSchema = z.object({ name: z.string(), items: z.array(itemSchema) });
export type ProgramItem = z.infer<typeof itemSchema>;
export type ProjectionProgram = z.infer<typeof programSchema>;
export interface ProjectionMedia {
  id: string;
  name: string;
  url: string;
}

function database(): Promise<IDBDatabase> {
  return new Promise((resolve, reject) => {
    const request = indexedDB.open("bible-light.projection-program", 1);
    request.onupgradeneeded = () => {
      request.result.createObjectStore("data");
    };
    request.onsuccess = () => resolve(request.result);
    request.onerror = () => reject(request.error);
  });
}
async function read<T>(key: string): Promise<T | undefined> {
  const db = await database();
  try {
    return await new Promise((resolve, reject) => {
      const request = db.transaction("data").objectStore("data").get(key);
      request.onsuccess = () => resolve(request.result as T | undefined);
      request.onerror = () => reject(request.error);
    });
  } finally {
    db.close();
  }
}
async function write(key: string, value: unknown): Promise<void> {
  const db = await database();
  try {
    await new Promise<void>((resolve, reject) => {
      const transaction = db.transaction("data", "readwrite");
      transaction.objectStore("data").put(value, key);
      transaction.oncomplete = () => resolve();
      transaction.onerror = () => reject(transaction.error);
      transaction.onabort = () => reject(transaction.error);
    });
  } finally {
    db.close();
  }
}
export async function loadProgram(): Promise<ProjectionProgram> {
  const result = programSchema.safeParse(await read("program"));
  if (result.success) return result.data;
  return {
    name: "",
    items: loadProjectionQueue().map((item, index) => ({
      id: `legacy-${index}`,
      kind: "verse",
      title: item.label,
      source: { book: item.book, chapter: item.chapter, verse: item.verse, tr: item.tr },
      frame: {
        text: "",
        secondText: "",
        reference: item.label,
        translation: item.tr,
        secondTranslation: "",
        blackout: false,
        clearText: false,
        settings: { ...DEFAULT_PROJECTION_SETTINGS },
      },
    })),
  };
}
export const saveProgram = (program: ProjectionProgram) =>
  write("program", programSchema.parse(program));
/** An edit replaces one stable ID; new preparation appends without touching live items. */
export function upsertProgramItem(
  program: ProjectionProgram,
  item: ProgramItem,
): ProjectionProgram {
  const exists = program.items.some((entry) => entry.id === item.id);
  return {
    ...program,
    items: exists
      ? program.items.map((entry) => (entry.id === item.id ? item : entry))
      : [...program.items, item],
  };
}
export async function loadProjectionMedia(): Promise<ProjectionMedia[]> {
  return (await read<ProjectionMedia[]>("media")) ?? [];
}
export const saveProjectionMedia = (media: ProjectionMedia[]) => write("media", media);
export function snapshotItem(
  kind: ProgramItem["kind"],
  title: string,
  frame: ProjectionFrame,
  source?: ProgramVerseSource,
): ProgramItem {
  const clean = projectionFrameSchema.parse(frame);
  return {
    id: crypto.randomUUID(),
    kind,
    title,
    ...(source ? { source } : {}),
    frame: {
      ...clean,
      blackout: false,
      clearText: false,
      settings: {
        ...clean.settings,
        bgUrl: clean.settings.bgId.startsWith("custom-") ? "" : clean.settings.bgUrl,
      },
    },
  };
}
/** A screen holds less than a shared picture: longer paragraphs are cut on a word. */
export const PASSAGE_PROJECTION_MAX = 600;
/** A tapped paragraph of a book becomes a free-text program item signed with its source. */
export function passageProgramItem(
  text: string,
  source: string,
  settings: ProjectionSettings,
): ProgramItem {
  return snapshotItem("text", source, {
    text: passageForImage(text, PASSAGE_PROJECTION_MAX),
    secondText: "",
    reference: source,
    translation: "",
    secondTranslation: "",
    blackout: false,
    clearText: false,
    settings: { ...settings, secondTr: "" },
  });
}
/** Appends the paragraph to the saved program and returns the item to display. */
export async function addPassageToProgram(text: string, source: string): Promise<string> {
  const item = passageProgramItem(text, source, loadProjectionSettings());
  await saveProgram(upsertProgramItem(await loadProgram(), item));
  return item.id;
}
export function resolveProgramFrame(item: ProgramItem, media: ProjectionMedia[]): ProjectionFrame {
  const background = media.find((entry) => entry.id === item.frame.settings.bgId);
  return {
    ...item.frame,
    settings: { ...item.frame.settings, bgUrl: background?.url ?? item.frame.settings.bgUrl },
  };
}
/** Change only the live item's saved presentation, retaining its text and source. */
export function updateProgramPresentation(
  program: ProjectionProgram,
  activeId: string,
  settings: ProjectionSettings,
): ProjectionProgram {
  return {
    ...program,
    items: program.items.map((item) =>
      item.id !== activeId
        ? item
        : {
            ...item,
            frame: {
              ...item.frame,
              settings: {
                ...settings,
                bgUrl: settings.bgId.startsWith("custom-") ? "" : settings.bgUrl,
              },
            },
          },
    ),
  };
}
export function moveProgramItem(
  items: ProgramItem[],
  id: string,
  direction: -1 | 1,
): ProgramItem[] {
  const index = items.findIndex((item) => item.id === id);
  const target = index + direction;
  if (index < 0 || target < 0 || target >= items.length) return items;
  const next = [...items];
  const item = next[index];
  const other = next[target];
  if (!item || !other) return items;
  next[index] = other;
  next[target] = item;
  return next;
}
export function mediaInUse(id: string, program: ProjectionProgram, currentId: string): boolean {
  return id === currentId || program.items.some((item) => item.frame.settings.bgId === id);
}
export async function importProjectionImage(file: File): Promise<ProjectionMedia> {
  if (!["image/jpeg", "image/png", "image/webp"].includes(file.type)) throw new Error("format");
  const source = URL.createObjectURL(file);
  try {
    const image = new Image();
    image.src = source;
    await image.decode();
    const ratio = Math.min(1, 1920 / Math.max(image.naturalWidth, image.naturalHeight));
    const canvas = document.createElement("canvas");
    canvas.width = Math.max(1, Math.round(image.naturalWidth * ratio));
    canvas.height = Math.max(1, Math.round(image.naturalHeight * ratio));
    const context = canvas.getContext("2d");
    if (!context) throw new Error("image");
    context.drawImage(image, 0, 0, canvas.width, canvas.height);
    return {
      id: `custom-${crypto.randomUUID()}`,
      name: file.name,
      url: canvas.toDataURL("image/webp", 0.88),
    };
  } finally {
    URL.revokeObjectURL(source);
  }
}
