import { describe, expect, it } from "vitest";
import audit from "../../docs/preaching-catalog-audit.json";
import {
  isSuppliedPlaylistEligible, isJacquesEligible, jacquesTeachingKey, uniqueJacquesTeachings,
  MYLES_VIDEOS, MICHAEL_VIDEOS, JACQUES_VIDEOS,
  MYLES_PLAYLISTS, MICHAEL_PLAYLISTS, JACQUES_PLAYLISTS, preachingPlaylists,
} from "./preaching-catalog";

describe("Supplied Myles and Michael playlists", () => {
  it("keeps accessible videos with no speaker name or duration requirement", () => {
    expect(isSuppliedPlaylistEligible({ accessible: true })).toBe(true);
    expect(MYLES_VIDEOS.find((v) => v.id === "sVabdvHRTq8")?.title).toBe("PUISSANTES RÉVÉLATIONS SUR LE JEÛNE");
    expect(MICHAEL_VIDEOS.find((v) => v.id === "EEMt5JZ3CJM")?.title).toBe("La puissance de l'intercession");
    expect(MICHAEL_VIDEOS.find((v) => v.id === "BmMZ04Q5jYg")?.duration).toBeLessThan(3600);
    for (const [videos, verified] of [[MYLES_VIDEOS, audit.myles.verified], [MICHAEL_VIDEOS, audit.michael.verified]] as const) {
      expect(videos.map((v) => v.id)).toEqual(verified.filter((v) => v.accessible).map((v) => v.id));
    }
  });
  it("excludes inaccessible entries, not titles without attribution", () => {
    expect(isSuppliedPlaylistEligible({ accessible: false })).toBe(false);
    const excluded = audit.myles.verified.filter((v) => !v.accessible).map((v) => v.id);
    expect(excluded).toHaveLength(6);
    expect(MYLES_VIDEOS.some((v) => excluded.includes(v.id))).toBe(false);
  });
});

describe("Jacques Amessan channel selection", () => {
  it("requires the name, an accessible entry and one hour to less than three hours", () => {
    const video = { title: "Enseignement — Pst Jacques Amessan", accessible: true };
    for (const duration of [3600, 10740, 10799]) expect(isJacquesEligible({ ...video, duration })).toBe(true);
    for (const duration of [3599, 10800, 12000]) expect(isJacquesEligible({ ...video, duration })).toBe(false);
    expect(isJacquesEligible(video)).toBe(false);
    expect(isJacquesEligible({ ...video, title: "Un autre prédicateur", duration: 5400 })).toBe(false);
    expect(isJacquesEligible({ ...video, accessible: false, duration: 5400 })).toBe(false);
    expect(JACQUES_VIDEOS.every(isJacquesEligible)).toBe(true);
  });
  it("keeps a single matching title but preserves numbered parts and evenings", () => {
    const videos = uniqueJacquesTeachings([
      { id: "a", title: "L’ONCTION — Pst JACQUES AMESSAN", source: "A", duration: 4000 },
      { id: "b", title: 'L"ONCTION - Ev Jacques Amessan', source: "B", duration: 7000 },
      { id: "c", title: "(2) L'ONCTION - Pasteur Jacques Amessan", source: "A", duration: 5000 },
      { id: "d", title: "Soir 2 : L'ONCTION - Jacques Amessan", source: "B", duration: 5000 },
      { id: "e", title: "Soir 3 : L'ONCTION - Jacques Amessan", source: "B", duration: 5000 },
      { id: "f", title: "Un autre enseignement - Jacques Amessan", source: "B", duration: 5000 },
    ]);
    expect(videos.map((v) => v.id)).toEqual(["b", "c", "d", "e", "f"]);
    expect(new Set(JACQUES_VIDEOS.map((v) => jacquesTeachingKey(v.title))).size).toBe(JACQUES_VIDEOS.length);
  });
  it("retains the two references explicitly requested by the owner", () => {
    expect(JACQUES_VIDEOS.some((v) => v.id === "XS4Ih7phcHQ")).toBe(true);
    expect(JACQUES_VIDEOS.some((v) => v.id === "lpUGgzW0n0s")).toBe(true);
    expect(JACQUES_VIDEOS.some((v) => v.id === "XMu7D0Tr7hA")).toBe(true);
  });
});

describe("Thematic organization", () => {
  it("places every selected teaching in exactly one nonempty playlist", () => {
    for (const [videos, playlists, count] of [[MYLES_VIDEOS, MYLES_PLAYLISTS, 6], [MICHAEL_VIDEOS, MICHAEL_PLAYLISTS, 5], [JACQUES_VIDEOS, JACQUES_PLAYLISTS, 6]] as const) {
      expect(playlists).toHaveLength(count);
      expect(playlists.every((p) => p.videos.length > 0)).toBe(true);
      expect(playlists.flatMap((p) => p.videos.map((v) => v.id)).sort()).toEqual(videos.map((v) => v.id).sort());
    }
    expect(preachingPlaylists("athoms-mbuma")).toHaveLength(12);
    expect(preachingPlaylists("myles-munroe")).toBe(MYLES_PLAYLISTS);
    expect(preachingPlaylists("jacques-amessan")).toBe(JACQUES_PLAYLISTS);
    expect(preachingPlaylists("michael-orokpo")).toBe(MICHAEL_PLAYLISTS);
  });
});