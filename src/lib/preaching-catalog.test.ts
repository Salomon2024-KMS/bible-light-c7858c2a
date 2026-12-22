import { describe, expect, it } from "vitest";
import {
  isJacquesEligible, jacquesTeachingKey, uniqueJacquesTeachings,
  MYLES_VIDEOS, MICHAEL_VIDEOS, JACQUES_VIDEOS,
  MYLES_PLAYLISTS, MICHAEL_PLAYLISTS, JACQUES_PLAYLISTS, preachingPlaylists,
} from "./preaching-catalog";

describe("Supplied Myles and Michael playlists", () => {
  it("keeps videos with no speaker name or duration requirement", () => {
    expect(MYLES_VIDEOS.find((v) => v.id === "sVabdvHRTq8")?.title).toBe("PUISSANTES RÉVÉLATIONS SUR LE JEÛNE");
    expect(MICHAEL_VIDEOS.find((v) => v.id === "BmMZ04Q5jYg")?.duration).toBeLessThan(3600);
    expect(new Set(MYLES_VIDEOS.map((v) => v.id)).size).toBe(MYLES_VIDEOS.length);
  });
  it("keeps Michael's original English teachings apart from the French ones", () => {
    const original = MICHAEL_PLAYLISTS.filter((p) => p.original);
    expect(original.length).toBeGreaterThan(0);
    expect(original.flatMap((p) => p.videos).every((v) => v.lang === "en")).toBe(true);
    expect(MICHAEL_PLAYLISTS.filter((p) => !p.original).flatMap((p) => p.videos).every((v) => v.lang === "fr")).toBe(true);
  });
});

describe("Jacques Amessan channel selection", () => {
  it("requires the name and at least one hour, with no upper limit", () => {
    const video = { title: "Enseignement — Pst Jacques Amessan" };
    for (const duration of [3600, 10799, 10800, 20000]) expect(isJacquesEligible({ ...video, duration })).toBe(true);
    expect(isJacquesEligible({ ...video, duration: 3599 })).toBe(false);
    expect(isJacquesEligible(video)).toBe(false);
    expect(isJacquesEligible({ title: "Un autre prédicateur", duration: 5400 })).toBe(false);
    expect(JACQUES_VIDEOS.every(isJacquesEligible)).toBe(true);
  });
  it("keeps a single matching title but preserves numbered parts and evenings", () => {
    const videos = uniqueJacquesTeachings([
      { id: "a", title: "L’ONCTION — Pst JACQUES AMESSAN", duration: 4000 },
      { id: "b", title: 'L"ONCTION - Ev Jacques Amessan', duration: 7000 },
      { id: "c", title: "(2) L'ONCTION - Pasteur Jacques Amessan", duration: 5000 },
      { id: "d", title: "Soir 2 : L'ONCTION - Jacques Amessan", duration: 5000 },
    ]);
    expect(videos.map((v) => v.id)).toEqual(["b", "c", "d"]);
    expect(jacquesTeachingKey("(1) PRIER - Pst Jacques AMESSAN")).toBe("1 prier");
  });
  it("retains the references explicitly requested by the owner", () => {
    for (const id of ["XS4Ih7phcHQ", "lpUGgzW0n0s"]) expect(JACQUES_VIDEOS.some((v) => v.id === id)).toBe(true);
  });
});

describe("Thematic organization", () => {
  it("places every selected teaching in exactly one nonempty playlist", () => {
    for (const [videos, playlists] of [[MYLES_VIDEOS, MYLES_PLAYLISTS], [MICHAEL_VIDEOS, MICHAEL_PLAYLISTS], [JACQUES_VIDEOS, JACQUES_PLAYLISTS]] as const) {
      expect(playlists.every((p) => p.videos.length > 0)).toBe(true);
      expect(playlists.flatMap((p) => p.videos.map((v) => v.id)).sort()).toEqual(videos.map((v) => v.id).sort());
    }
    expect(preachingPlaylists("athoms-mbuma")).toHaveLength(12);
    expect(preachingPlaylists("michael-orokpo")).toBe(MICHAEL_PLAYLISTS);
  });
});
