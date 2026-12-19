import { describe, expect, it } from "vitest";
import supplied from "./athoms-videos.json";
import { teachingKey, ATHOMS_VIDEOS, ATHOMS_PLAYLISTS, ATHOMS_PHILA_VIDEOS, isAthomsTitle, isPhilaEligible, uniqueTeachings } from "./preaching";

describe("Athom’s Mbuma supplied sources", () => {
  it("preserves supplied teachings while excluding unattributed Talk Table and duplicate titles", () => {
    for (const video of supplied) expect(ATHOMS_VIDEOS.some((item) => item.id === video.id || teachingKey(item.title) === teachingKey(video.title))).toBe(true);
    expect(new Set(ATHOMS_VIDEOS.map((video) => video.id)).size).toBe(ATHOMS_VIDEOS.length);
    expect(ATHOMS_VIDEOS.some((video) => video.id === "wCemSqrDSZk")).toBe(false);
  });
  it("accepts name variants but rejects titles without his attribution", () => {
    for (const title of ["Dr Athoms MBUMA", "Athom's Mbuma, Docteur", "Pst. Athom’s Mbuma"]) expect(isAthomsTitle(title)).toBe(true);
    expect(isAthomsTitle("Talk Table | Salela Bongo | Phila - Cité d’Exaucement")).toBe(false);
    expect(isAthomsTitle("Enseignement du Pasteur Myles Munroe")).toBe(false);
  });
  it("organizes every retained video once into internal thematic playlists", () => {
    const ids = ATHOMS_PLAYLISTS.flatMap((playlist) => playlist.videos.map((video) => video.id));
    expect(ATHOMS_PLAYLISTS).toHaveLength(12);
    expect(ids).toHaveLength(ATHOMS_VIDEOS.length);
    expect([...ids].sort()).toEqual(ATHOMS_VIDEOS.map((video) => video.id).sort());
    expect(ATHOMS_PLAYLISTS.every((playlist) => playlist.videos.length > 0)).toBe(true);
    expect(ATHOMS_PLAYLISTS.find((playlist) => playlist.id === "gifts")?.videos.map((video) => video.id)).toEqual(["B_hBfwJOj2A", "3kSDbCkgh9k", "iVctaly9f1k", "P83-aJ-pfbk"]);
  });
  it("accepts one hour through 2h59m59s, excluding three hours and unknown durations", () => {
    const title = "Enseignement | Dr Athom’s Mbuma";
    for (const duration of [3600, 10740, 10799]) expect(isPhilaEligible({ title, duration })).toBe(true);
    for (const duration of [3599, 10800, 12000]) expect(isPhilaEligible({ title, duration })).toBe(false);
    expect(isPhilaEligible({ title })).toBe(false);
    expect(isPhilaEligible({ title: "Culte avec un autre prédicateur", duration: 5400 })).toBe(false);
    expect(ATHOMS_PHILA_VIDEOS.every(isPhilaEligible)).toBe(true);
  });
  it("retains one copy of matching teaching titles, preferring the longer known version", () => {
    const videos = uniqueTeachings([
      { id: "clip", title: "Salela Bongo (4) | Athom's Mbuma", source: "A", duration: 3700 },
      { id: "full", title: "SALELA BONGO (4) | Dr Athom’s Mbuma | Phila", source: "B", duration: 6800 },
      { id: "part2", title: "Salela Bongo (2) | Athom's Mbuma", source: "A", duration: 5500 },
    ]);
    expect(videos.map((video) => video.id)).toEqual(["full", "part2"]);
  });
  it("keeps different sessions and different teachings within the same theme", () => {
    expect(uniqueTeachings([
      { id: "s2", title: "Enracinés | S2 | Athom's Mbuma", source: "A" },
      { id: "s3", title: "Enracinés | S3 | Athom's Mbuma", source: "B" },
      { id: "other", title: "Retrouve ton fardeau | Athom's Mbuma", source: "B" },
    ])).toHaveLength(3);
  });
});