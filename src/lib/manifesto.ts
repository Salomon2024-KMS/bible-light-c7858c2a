import medardPortrait from "@/assets/manifesto/medard-dienda.jpg.asset.json";
import { PREACHERS } from "./films";

/** Accepted once for the lifetime of the installation, like terms of use. */
export const MANIFESTO_KEY = "bible-light.manifesto-accepted";

const portrait = (id: (typeof PREACHERS)[number]["id"]) => {
  const preacher = PREACHERS.find((item) => item.id === id);
  return { portrait: preacher?.portrait ?? "", position: preacher?.position ?? "50% 0%" };
};

/** The five Fathers, in the owner's fixed order (steps 2 to 6 of the seven-step manifesto). */
export const MANIFESTO_FATHERS = [
  { key: "p1", ...portrait("myles-munroe") },
  { key: "p2", ...portrait("jacques-amessan") },
  { key: "p3", ...portrait("athoms-mbuma") },
  { key: "p4", ...portrait("michael-orokpo") },
  { key: "p5", portrait: medardPortrait.url, position: "50% 20%" },
] as const;

/** Prologue, five Fathers, epilogue. */
export const MANIFESTO_STEPS = MANIFESTO_FATHERS.length + 2;

/** Sequential reading: one step at a time, never before the prologue nor past the epilogue. */
export function manifestoStep(current: number, direction: -1 | 1) {
  return Math.min(MANIFESTO_STEPS - 1, Math.max(0, current + direction));
}

export function manifestoAccepted(storage: Pick<Storage, "getItem">) {
  try { return storage.getItem(MANIFESTO_KEY) === "1"; } catch { return false; }
}
