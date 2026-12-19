import { describe, expect, it } from "vitest";
import { ATHOMS_VIDEOS, ATHOMS_PLAYLISTS, isAthomsTitle } from "./preaching";

describe("Athom’s Mbuma supplied sources", () => {
  it("keeps the 32 supplied videos naming Athom’s Mbuma, excluding unattributed Talk Table", () => {
    const expected = "MrCEGI-lElk Bx058SWvkaM vIucsvJubB8 27zmc5CuLks CVlKOFfpfDU GzSaTUUE9Hk jP1ntBbKx1I a34eIy9ulgU hrKTs2jrMg0 1ZQx66GtvGE KO66pYkfLlk UXnUyY9JFK8 3owEP67ncbQ hKGSa1Wusv4 PNE5zP8o-Uk 1L8v5xy-B60 F_lOS2jlgpg gyZIccEH5e8 HRfZc9aHJDw x8VV3wvwJe4 wjzcqgGGeRM SVfEPOgQWtc zkNFKnwrld4 3kSDbCkgh9k B_hBfwJOj2A iVctaly9f1k DqEuqAphPPQ KCGDhqS8uSE DTTSgcuZDn8 92uTxg8q8B4 BuW-ZaEwbuI 6Yspu_xb9xo".split(" ");
    expect(ATHOMS_VIDEOS.map((video) => video.id)).toEqual(expected);
    expect(new Set(ATHOMS_VIDEOS.map((video) => video.id)).size).toBe(32);
    expect(ATHOMS_VIDEOS.some((video) => video.id === "wCemSqrDSZk")).toBe(false);
  });
  it("accepts name variants but rejects titles without his attribution", () => {
    for (const title of ["Dr Athoms MBUMA", "Athom's Mbuma, Docteur", "Pst. Athom’s Mbuma"]) expect(isAthomsTitle(title)).toBe(true);
    expect(isAthomsTitle("Talk Table | Salela Bongo | Phila - Cité d’Exaucement")).toBe(false);
    expect(isAthomsTitle("Enseignement du Pasteur Myles Munroe")).toBe(false);
  });
  it("organizes every retained video once into seven internal thematic playlists", () => {
    const ids = ATHOMS_PLAYLISTS.flatMap((playlist) => playlist.videos.map((video) => video.id));
    expect(ATHOMS_PLAYLISTS).toHaveLength(7);
    expect(ids).toHaveLength(32);
    expect([...ids].sort()).toEqual(ATHOMS_VIDEOS.map((video) => video.id).sort());
    expect(ATHOMS_PLAYLISTS.every((playlist) => playlist.videos.length > 0)).toBe(true);
    expect(ATHOMS_PLAYLISTS.find((playlist) => playlist.id === "gifts")?.videos.map((video) => video.id)).toEqual(["B_hBfwJOj2A", "3kSDbCkgh9k", "iVctaly9f1k"]);
  });
});