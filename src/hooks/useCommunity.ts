import { useCallback, useEffect, useRef, useState } from "react";
import { supabase } from "@/integrations/supabase/client";
import { isCommunityId, mergeMessages, syncCommunity, type CommunityMessage, type CommunitySnapshot, type FileDraft, type VoiceClip } from "@/lib/community";

const SYNC_MS = 3000;
type State = Omit<CommunitySnapshot, "community"> & { community: CommunitySnapshot["community"] & { avatar: string | null } };

/** One member's view of a community: header, running session and the thread, refreshed while the screen is visible. */
export function useCommunity(id: string, userId: string | undefined) {
  const [state, setState] = useState<State | null>(null);
  const [missing, setMissing] = useState(false);
  const last = useRef<string | null>(null);
  const loaded = useRef(false);
  const run = useRef<() => Promise<void>>(async () => {});

  useEffect(() => {
    setState(null); setMissing(false); last.current = null; loaded.current = false;
    if (!userId) return;
    if (!isCommunityId(id)) { setMissing(true); return; }
    let active = true;
    let timer: ReturnType<typeof setTimeout>;
    const once = async () => {
      const first = !loaded.current;
      const snapshot = await syncCommunity(id, first ? null : last.current ?? new Date(0).toISOString());
      if (!active) return;
      if (!snapshot) { setMissing(true); setState(null); return; }
      loaded.current = true;
      // Corrections travel too, so the cursor follows the latest change rather than the latest message.
      for (const m of snapshot.messages) {
        const stamp = m.updated_at ?? m.created_at;
        if (!last.current || Date.parse(stamp) > Date.parse(last.current)) last.current = stamp;
      }
      setMissing(false);
      setState((prev) => ({
        ...snapshot,
        community: { ...snapshot.community, avatar: first ? snapshot.community.avatar ?? null : prev?.community.avatar ?? null },
        messages: first ? snapshot.messages : mergeMessages(prev?.messages ?? [], snapshot.messages),
      }));
    };
    run.current = () => once().catch(() => {});
    const loop = async () => {
      if (!loaded.current || document.visibilityState === "visible") await once().catch(() => {});
      if (active) timer = setTimeout(() => void loop(), SYNC_MS);
    };
    void loop();
    const onVisible = () => { if (document.visibilityState === "visible") void run.current(); };
    document.addEventListener("visibilitychange", onVisible);
    return () => { active = false; clearTimeout(timer); document.removeEventListener("visibilitychange", onVisible); };
  }, [id, userId]);

  const add = (row: unknown) => {
    const message = row as CommunityMessage;
    setState((prev) => (prev ? { ...prev, messages: mergeMessages(prev.messages, [message]) } : prev));
  };
  const send = useCallback(async (kind: "text" | "prayer", body: string) => {
    const { data, error } = await supabase.rpc("post_community_message", { p_community: id, p_kind: kind, p_body: body });
    if (error) throw error;
    add(data);
  }, [id]);
  const sendVerse = useCallback(async (translation: string, book: number, chapter: number, verse: number) => {
    const { data, error } = await supabase.rpc("post_community_verse", { p_community: id, p_translation: translation, p_book: book, p_chapter: chapter, p_verse: verse });
    if (error) throw error;
    add(data);
  }, [id]);
  const edit = useCallback(async (messageId: string, body: string) => {
    const { data, error } = await supabase.rpc("edit_community_message", { p_message: messageId, p_body: body });
    if (error) throw error;
    add(data);
  }, []);
  const sendVoice = useCallback(async (clip: VoiceClip) => {
    if (!userId) throw new Error("auth");
    const path = `${id}/${userId}/${crypto.randomUUID()}.${clip.ext}`;
    const uploaded = await supabase.storage.from("community-media").upload(path, clip.blob, { contentType: clip.blob.type || "audio/webm" });
    if (uploaded.error) throw uploaded.error;
    const { data, error } = await supabase.rpc("post_community_voice", {
      p_community: id, p_path: path, p_seconds: clip.seconds, p_peaks: clip.peaks, p_view_once: clip.viewOnce,
    });
    if (error) throw error;
    add(data);
  }, [id, userId]);
  const sendFile = useCallback(async (draft: FileDraft) => {
    if (!userId) throw new Error("auth");
    const path = `${id}/${userId}/${crypto.randomUUID()}.${draft.ext}`;
    const uploaded = await supabase.storage.from("community-media").upload(path, draft.blob, { contentType: draft.blob.type || "application/octet-stream" });
    if (uploaded.error) throw uploaded.error;
    const { data, error } = await supabase.rpc("post_community_file", {
      p_community: id, p_kind: draft.kind, p_path: path, p_name: draft.name, p_caption: draft.caption, p_view_once: draft.viewOnce,
      p_width: draft.width ?? 0, p_height: draft.height ?? 0,
    });
    if (error) throw error;
    add(data);
  }, [id, userId]);
  /** A listen-once message that has been heard stays closed on this screen. */
  const markOpened = useCallback((messageId: string) => {
    setState((prev) => (prev ? { ...prev, messages: prev.messages.map((m) => (m.id === messageId ? { ...m, opened: true } : m)) } : prev));
  }, []);
  /** After editing the group, reload the header and picture from scratch. */
  const reload = useCallback(async () => { loaded.current = false; last.current = null; await run.current(); }, []);

  return { state, missing, send, sendVerse, edit, sendVoice, sendFile, markOpened, reload };
}
