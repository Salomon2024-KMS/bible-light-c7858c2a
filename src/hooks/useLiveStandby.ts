import { useEffect, useRef, useState, type SetStateAction } from "react";
import { useMutation, useQuery, useQueryClient } from "@tanstack/react-query";
import { defaultStandby, loadLiveStandby, saveLiveStandby, standbyForTitle, type SavedStandby } from "@/lib/live-standby";
import type { LiveScene } from "@/lib/live-scene";

/** Hydrate before writing, serialize saves, and never overwrite a room with startup defaults. */
export function useLiveStandby(roomId: string | null, ownerId: string | undefined, title: string, enabled: boolean) {
  const client = useQueryClient();
  const [value, setValue] = useState<SavedStandby>(() => defaultStandby(""));
  const [loadedRoom, setLoadedRoom] = useState<string | null>(null);
  const [dirty, setDirty] = useState(false);
  const paths = useRef(new Map<string, string>());
  const lastSaved = useRef("");
  const current = useRef(value);
  current.current = value;
  const query = useQuery({ queryKey: ["live-standby", roomId, ownerId], enabled: enabled && Boolean(roomId && ownerId),
    staleTime: Infinity, gcTime: 0, retry: false, queryFn: () => loadLiveStandby(roomId!, title) });
  useEffect(() => {
    if (!query.data || !roomId || loadedRoom === roomId) return;
    paths.current.clear();
    if (query.data.imagePath) paths.current.set(query.data.scene.settings.bgId, query.data.imagePath);
    setValue(query.data); setLoadedRoom(roomId); setDirty(false);
    lastSaved.current = JSON.stringify(query.data);
  }, [query.data, roomId, loadedRoom]);
  useEffect(() => {
    if (loadedRoom !== roomId || !roomId) return;
    setValue((previous) => standbyForTitle(previous, title));
  }, [title, loadedRoom, roomId]);
  const mutation = useMutation({
    scope: { id: `live-standby-${roomId}` },
    mutationFn: async (next: SavedStandby) => {
      const saved = await saveLiveStandby(roomId!, ownerId!, next.scene, next.followsTitle, paths.current.get(next.scene.settings.bgId));
      if (saved.imagePath) paths.current.set(saved.scene.settings.bgId, saved.imagePath);
      return { next, saved };
    },
    onSuccess: ({ next, saved }) => {
      lastSaved.current = JSON.stringify(next);
      if (JSON.stringify(current.current) === lastSaved.current) setDirty(false);
      client.setQueryData(["live-standby", roomId, ownerId], { ...saved, scene: next.scene });
    },
  });
  const json = JSON.stringify(value);
  const canEdit = enabled && loadedRoom === roomId && Boolean(roomId);
  const mutate = mutation.mutate;
  useEffect(() => {
    if (!canEdit || json === lastSaved.current) return;
    setDirty(true);
    const timer = setTimeout(() => mutate(JSON.parse(json) as SavedStandby), 400);
    return () => clearTimeout(timer);
  }, [canEdit, json, mutate]);
  const setScene = (next: SetStateAction<LiveScene>) => {
    if (!canEdit) return;
    setValue((previous) => {
      const scene = typeof next === "function" ? next(previous.scene) : next;
      return { ...previous, scene: { ...scene, kind: "slide", poster: scene.poster ?? false } };
    });
  };
  const setText = (text: string) => {
    if (canEdit) setValue((previous) => ({ ...previous, followsTitle: false, scene: { ...previous.scene, text } }));
  };
  const useTitle = () => {
    if (canEdit) setValue((previous) => ({ ...previous, followsTitle: true, scene: { ...previous.scene, text: title } }));
  };
  return { scene: enabled ? value.scene : defaultStandby(title).scene, setScene, setText, useTitle, canEdit, loading: !canEdit && !query.isError,
    error: query.isError || mutation.isError, saving: dirty || mutation.isPending, saved: mutation.isSuccess && !dirty,
    retry: () => query.isError ? void query.refetch() : mutate(value) };
}