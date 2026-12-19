import { describe, expect, it } from "vitest";
import { ATHOMS_VIDEOS, ATHOMS_PLAYLISTS, ATHOMS_ANALYSIS_IDS, preachingPlaylistEmbed } from "./preaching";

describe("Athom’s Mbuma supplied sources", () => {
  it("keeps all 33 supplied videos without duplicates in supplied order", () => {
    const expected = "MrCEGI-lElk Bx058SWvkaM vIucsvJubB8 wCemSqrDSZk 27zmc5CuLks CVlKOFfpfDU GzSaTUUE9Hk jP1ntBbKx1I a34eIy9ulgU hrKTs2jrMg0 1ZQx66GtvGE KO66pYkfLlk UXnUyY9JFK8 3owEP67ncbQ hKGSa1Wusv4 PNE5zP8o-Uk 1L8v5xy-B60 F_lOS2jlgpg gyZIccEH5e8 HRfZc9aHJDw x8VV3wvwJe4 wjzcqgGGeRM SVfEPOgQWtc zkNFKnwrld4 3kSDbCkgh9k B_hBfwJOj2A iVctaly9f1k DqEuqAphPPQ KCGDhqS8uSE DTTSgcuZDn8 92uTxg8q8B4 BuW-ZaEwbuI 6Yspu_xb9xo".split(" ");
    expect(ATHOMS_VIDEOS.map((video) => video.id)).toEqual(expected);
    expect(new Set(ATHOMS_VIDEOS.map((video) => video.id)).size).toBe(33);
    expect(ATHOMS_VIDEOS.filter((video) => ATHOMS_ANALYSIS_IDS.has(video.id)).map((video) => video.id)).toEqual(["wCemSqrDSZk"]);
  });
  it("embeds the two provided playlists without converting them into invented videos", () => {
    expect(ATHOMS_PLAYLISTS.map((playlist) => playlist.id)).toEqual(["PLxU_YB0r_HwqD4CoU6o7g_Gkqg2w9aqX4", "PL3h7YyLNi6CSb62DBaSh2n3JAKodV9Fku"]);
    for (const playlist of ATHOMS_PLAYLISTS) {
      expect(new URL(preachingPlaylistEmbed(playlist.id)).searchParams.get("list")).toBe(playlist.id);
    }
  });
});