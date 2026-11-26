import { readFileSync } from "node:fs";
import { gunzipSync } from "node:zlib";
import { resolve } from "node:path";
import { describe, expect, it } from "vitest";
import { brochureYears, filterBrochures, type BrochureMeta, type BrochureParagraph } from "./brochures";

const sample: BrochureMeta[] = [
  { c: "47-0412", y: 1947, t: "La Foi Est l'Assurance", e: "Faith Is The Substance", d: "12 Avril 1947", l: "Oakland, California, USA", p: 93, s: "SHP" },
  { c: "63-0324E", y: 1963, t: "Le Septième Sceau", e: "The Seventh Seal", d: "24 Mars 1963 soir", l: "Jeffersonville, Indiana, USA", p: 402, s: "SHP" },
  { c: "65-1212", y: 1965, t: "La Communion", e: "Communion", d: "12 Décembre 1965", l: "Tucson, Arizona, USA", p: 42, s: "SHP" },
];

describe("Brochures catalog filtering and sorting", () => {
  it("finds brochures by accent-insensitive French title, English title, code, or city", () => {
    expect(filterBrochures(sample, { query: "septieme sceau" }).map((b) => b.c)).toEqual(["63-0324E"]);
    expect(filterBrochures(sample, { query: "Seventh Seal" }).map((b) => b.c)).toEqual(["63-0324E"]);
    expect(filterBrochures(sample, { query: "47-0412" }).map((b) => b.c)).toEqual(["47-0412"]);
    expect(filterBrochures(sample, { query: "tucson" }).map((b) => b.c)).toEqual(["65-1212"]);
  });

  it("filters by year and sorts chronologically or alphabetically", () => {
    expect(brochureYears(sample)).toEqual([1947, 1963, 1965]);
    expect(filterBrochures(sample, { year: 1963 }).map((b) => b.c)).toEqual(["63-0324E"]);
    expect(filterBrochures(sample, { sort: "date-desc" }).map((b) => b.c)).toEqual(["65-1212", "63-0324E", "47-0412"]);
    expect(filterBrochures(sample, { sort: "title-asc" }).map((b) => b.c)).toEqual(["65-1212", "47-0412", "63-0324E"]);
  });

  it("ships valid offline Shekinah index and gzipped sermon bundles", () => {
    const idxPath = resolve(process.cwd(), "public/brochures/index.json");
    const index = JSON.parse(readFileSync(idxPath, "utf-8")) as BrochureMeta[];
    expect(index.length).toBeGreaterThanOrEqual(1100);
    const seventhSeal = index.find((b) => b.c === "63-0324E");
    expect(seventhSeal?.t).toBe("Le Septième Sceau");
    const y63Path = resolve(process.cwd(), "public/brochures/1963.json.gz");
    const y63 = JSON.parse(gunzipSync(readFileSync(y63Path)).toString("utf-8")) as Record<string, BrochureParagraph[]>;
    expect(y63["63-0324E"]?.length).toBeGreaterThan(300);
    expect(y63["63-0324E"]?.[0]?.[0]).toBe(1);
  });
});