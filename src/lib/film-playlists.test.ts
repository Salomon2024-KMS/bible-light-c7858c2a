import { describe, expect, it } from "vitest";
import { FILMS, FILM_SECTIONS, playlistCover } from "./films";
import { playlistNeighbor } from "./film-playlists";

describe("film playlists", () => {
  it("selects visible Drive covers without reordering the episodes", () => {
    const chosen = FILMS.filter((film) => film.section === "chosen1");
    const marche = FILMS.filter((film) => film.section === "marche");
    expect(playlistCover(chosen)?.id).toBe("1CFT1p85swjlKI8mg9IvoR6QfzLjoEQm8");
    expect(playlistCover(marche)?.id).toBe("18aQ54MHQZYW4IOW7SNh0UQxXcDep4c-C");
    expect(chosen[0]?.title).toContain("Épisode 1 :");
    expect(marche[0]?.title).toContain("La Nouvelle Naissance");
    expect(playlistCover([])).toBeUndefined();
  });
  it("keeps the first cover for other playlists and falls back when the chosen image is absent", () => {
    const items = FILMS.filter((film) => film.section === "rivka");
    expect(playlistCover(items)).toBe(items[0]);
    const chosen = FILMS.filter((film) => film.section === "chosen1" && !film.title.includes("Épisode 2 :"));
    expect(playlistCover(chosen)).toBe(chosen[0]);
  });
  it("preserves the 34 original videos and 42 Vérités Bibliques videos, showing only the children's film in Superbook", () => {
    expect(FILMS).toHaveLength(76);
    expect(FILMS.filter((film) => film.section === "verites")).toHaveLength(42);
    expect(new Set(FILMS.map((film) => film.id)).size).toBe(76);
    expect(FILMS.filter((film) => film.section === "kids").map((film) => film.id)).toEqual(["F0roNsuZgOk"]);
    expect(FILMS.filter((film) => FILM_SECTIONS.includes(film.section))).toHaveLength(75);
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