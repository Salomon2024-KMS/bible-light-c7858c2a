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
