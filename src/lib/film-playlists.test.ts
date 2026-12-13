import { describe, expect, it } from "vitest";
import { FILMS, FILM_SECTIONS } from "./films";
import { playlistNeighbor } from "./film-playlists";

describe("film playlists", () => {
  it("preserves all 34 videos, showing only the children's film in Superbook", () => {
    expect(FILMS).toHaveLength(34);
    expect(new Set(FILMS.map((film) => film.id)).size).toBe(34);
    expect(FILMS.filter((film) => film.section === "kids").map((film) => film.id)).toEqual(["F0roNsuZgOk"]);
    expect(FILMS.filter((film) => FILM_SECTIONS.includes(film.section))).toHaveLength(33);
  });
  it("keeps all eight Chosen episodes and their Drive source in order", () => {
    const items = FILMS.filter((film) => film.section === "chosen1");
    expect(items).toHaveLength(8);
    items.forEach((film, index) => {
      expect(film.title).toContain(`Épisode ${index + 1} :`);
      expect(film.drive).toBe(true);
    });
  });
  it("orders the introduction then the five Walking with Jesus episodes", () => {
    const items = FILMS.filter((film) => film.section === "marche");
    expect(items).toHaveLength(6);
    expect(items[0]?.title).toContain("La Nouvelle Naissance");
    items.slice(1).forEach((film, index) => expect(film.title).toContain(`Épisode ${index + 1}`));
  });
  it("navigates within one playlist without wrapping at its ends", () => {
    const items = FILMS.filter((film) => film.section === "commandments");
    expect(items.map((item) => item.id)).toEqual(["7QQRXZPuelg", "FdbIPTSx520"]);
    const first = items[0]!;
    const last = items[1]!;
    expect(playlistNeighbor(items, first.id, 1)).toEqual(last);
    expect(playlistNeighbor(items, last.id, -1)).toEqual(first);
    expect(playlistNeighbor(items, first.id, -1)).toBeUndefined();
    expect(playlistNeighbor(items, last.id, 1)).toBeUndefined();
    expect(playlistNeighbor(items, "unknown", 1)).toBeUndefined();
  });
});