export type PlaylistVideo = { id: string; title: string; drive?: boolean };

/** Stay inside the active playlist; never wrap or jump to another saga. */
export function playlistNeighbor<T extends PlaylistVideo>(items: readonly T[], id: string, direction: -1 | 1): T | undefined {
  const index = items.findIndex((item) => item.id === id);
  return index < 0 ? undefined : items[index + direction];
}