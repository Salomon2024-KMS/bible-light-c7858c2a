export const LEVEL_SIZE = 6;
export const PASS_RATIO = 0.7;
export type Progress = Record<string, number>; // "part-level" -> best score (0..6), 6 also when rescued

export const key = (p: number, l: number) => `${p}-${l}`;
export const passed = (pr: Progress, p: number, l: number) => (pr[key(p, l)] ?? 0) / LEVEL_SIZE >= PASS_RATIO;
export const isPass = (score: number, total = LEVEL_SIZE) => score / total >= PASS_RATIO;
export const unlocked = (pr: Progress, p: number, l: number) => l === 0 || passed(pr, p, l - 1);
export const doneCount = (pr: Progress, parts = 15, levels = 5) => {
  let n = 0;
  for (let p = 0; p < parts; p++) for (let l = 0; l < levels; l++) if (passed(pr, p, l)) n++;
  return n;
};
export const merge = (a: Progress, b: Progress): Progress => {
  const out = { ...a };
  for (const [k, v] of Object.entries(b)) out[k] = Math.max(out[k] ?? 0, v);
  return out;
};
