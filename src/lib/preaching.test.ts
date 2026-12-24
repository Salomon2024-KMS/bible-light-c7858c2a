import { describe, expect, it } from "vitest";
import { ATHOMS_VIDEOS, ATHOMS_PLAYLISTS, isAthomsTitle, isAthomsEligible, uniqueTeachings } from "./preaching";

describe("Athom’s Mbuma sources", () => {
  it("accepts name variants but rejects titles without his attribution", () => {
    for (const title of ["Dr Athoms MBUMA", "Athom's Mbuma, Docteur", "Pst. Athom’s Mbuma"]) expect(isAthomsTitle(title)).toBe(true);
    expect(isAthomsTitle("Enseignement du Pasteur Myles Munroe")).toBe(false);
  });
  it("accepts 20 minutes through 2h59m59s for channel videos naming him", () => {
    const title = "Enseignement | Dr Athom’s Mbuma";
    for (const duration of [1200, 3600, 10799]) expect(isAthomsEligible({ title, duration })).toBe(true);
    for (const duration of [1199, 10800]) expect(isAthomsEligible({ title, duration })).toBe(false);
    expect(isAthomsEligible({ title })).toBe(false);
    expect(isAthomsEligible({ title: "Culte avec un autre prédicateur", duration: 5400 })).toBe(false);
    expect(isAthomsEligible({ title: "Conférence", supplied: true })).toBe(true);
  });
  it("prefers official church recordings over rebroadcast channels", () => {
    const sources = new Set(ATHOMS_VIDEOS.map((video) => video.source));
    for (const copy of ["Viva Congo TV", "PERLE TV", "CHRIST SAUVEUR TV", "Dalo Ministries Tv"]) expect(sources.has(copy)).toBe(false);
    for (const id of ["mzdEwjY-Ys0", "5gdYLaa_Udc", "XWR2w685Vz8"]) expect(ATHOMS_VIDEOS.some((video) => video.id === id)).toBe(true);
  });
  it("keeps only Xpression days 2 and 3, including the explicitly requested long day 3", () => {
    const conference = ATHOMS_VIDEOS.filter((video) => /xpression/i.test(video.title));
    expect(conference.map((video) => video.id).sort()).toEqual(["APJQixtKURk", "VyO6dB0mn_c"]);
    expect(conference.find((video) => video.id === "APJQixtKURk")?.duration).toBeGreaterThan(10800);
  });
  it("organizes every retained video once into nonempty thematic playlists", () => {
    const ids = ATHOMS_PLAYLISTS.flatMap((playlist) => playlist.videos.map((video) => video.id));
    expect(ATHOMS_PLAYLISTS).toHaveLength(12);
    expect([...ids].sort()).toEqual(ATHOMS_VIDEOS.map((video) => video.id).sort());
    expect(ATHOMS_PLAYLISTS.every((playlist) => playlist.videos.length > 0)).toBe(true);
  });
  it("retains one copy of matching teaching titles, preferring the longer known version", () => {
    const videos = uniqueTeachings([
      { id: "clip", title: "Salela Bongo (4) | Athom's Mbuma", duration: 3700 },
      { id: "full", title: "SALELA BONGO (4) | Dr Athom’s Mbuma | Phila", duration: 6800 },
      { id: "part2", title: "Salela Bongo (2) | Athom's Mbuma", duration: 5500 },
    ]);
    expect(videos.map((video) => video.id)).toEqual(["full", "part2"]);
  });
});

import { orderSeries, seriesPart } from "./preaching";
import { manifestoAccepted, manifestoStep, MANIFESTO_KEY, MANIFESTO_STEPS } from "./manifesto";

describe("series order", () => {
  it("makes part 1 and part 2 follow each other where the series first appears", () => {
    const titles = ["La foi (2)", "Le pardon", "Vision | Partie 2", "La foi (1)", "Vision | Partie 1", "La grâce", "Vision | Partie 3"];
    expect(orderSeries(titles.map((title) => ({ title }))).map((v) => v.title))
      .toEqual(["La foi (1)", "La foi (2)", "Le pardon", "Vision | Partie 1", "Vision | Partie 2", "Vision | Partie 3", "La grâce"]);
  });
  it("reads French and English part markers and leaves single teachings alone", () => {
    expect(seriesPart("Prosternés 21 | Jour 12")?.part).toBe(12);
    expect(seriesPart("Understanding the Kingdom Part 2")?.part).toBe(2);
    expect(seriesPart("La puissance de la prière")).toBeUndefined();
  });
});

describe("Fathers' manifesto", () => {
  it("has seven steps read one at a time, forward and back", () => {
    expect(MANIFESTO_STEPS).toBe(7);
    expect(manifestoStep(0, -1)).toBe(0);
    expect(manifestoStep(0, 1)).toBe(1);
    expect(manifestoStep(6, -1)).toBe(5);
    expect(manifestoStep(6, 1)).toBe(6);
  });
  it("is shown until accepted once", () => {
    expect(manifestoAccepted({ getItem: () => null })).toBe(false);
    expect(manifestoAccepted({ getItem: (key) => key === MANIFESTO_KEY ? "1" : null })).toBe(true);
  });
});
