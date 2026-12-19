-- Community attachments: photos, videos and documents shared in the thread.
-- Needs the private storage bucket "community-media" (50 MB per file, any type); buckets are created outside migrations.
ALTER TABLE public.community_messages DROP CONSTRAINT community_messages_kind_check;
ALTER TABLE public.community_messages ADD CONSTRAINT community_messages_kind_check
  CHECK (kind IN ('text', 'prayer', 'verse', 'audio', 'image', 'video', 'document'));
CREATE INDEX community_messages_media_idx ON public.community_messages (ref) WHERE kind IN ('image', 'video', 'document');

-- A photo, video or document points at a file its author has just uploaded into the group's own folder.
-- Size and type are read from the stored file, never from the sender.
CREATE FUNCTION public.post_community_file(p_community uuid, p_kind text, p_path text, p_name text, p_caption text,
  p_view_once boolean, p_width integer, p_height integer) RETURNS jsonb
LANGUAGE plpgsql SECURITY DEFINER SET search_path = public AS $$
DECLARE v_uid uuid := auth.uid(); v_me community_members; v_row community_messages; v_file jsonb; v_size bigint; v_mime text;
  v_name text := left(btrim(regexp_replace(coalesce(p_name, ''), '[/\\[:cntrl:]]', '', 'g')), 120);
BEGIN
  IF v_uid IS NULL THEN RAISE EXCEPTION 'auth_required'; END IF;
  SELECT * INTO v_me FROM community_members WHERE community_id = p_community AND user_id = v_uid;
  IF NOT FOUND THEN RAISE EXCEPTION 'not_member'; END IF;
  IF NOT community_can_post(p_community, v_me.role) THEN RAISE EXCEPTION 'admins_only'; END IF;
  IF p_kind IS NULL OR p_kind NOT IN ('image', 'video', 'document') OR p_path IS NULL
    OR p_path !~ ('^' || p_community::text || '/' || v_uid::text || '/[0-9a-f-]{36}\.[a-z0-9]{1,8}$') THEN
    RAISE EXCEPTION 'invalid_message';
  END IF;
  SELECT o.metadata INTO v_file FROM storage.objects o WHERE o.bucket_id = 'community-media' AND o.name = p_path;
  IF NOT FOUND THEN RAISE EXCEPTION 'invalid_message'; END IF;
  v_size := coalesce((v_file->>'size')::bigint, 0);
  v_mime := lower(coalesce(v_file->>'mimetype', ''));
  IF v_size <= 0
    OR (p_kind = 'image' AND (v_mime !~ '^image/(jpeg|png|webp)$' OR v_size > 8388608))
    OR (p_kind = 'video' AND (v_mime !~ '^video/' OR v_size > 52428800))
    OR (p_kind = 'document' AND (v_name = '' OR v_size > 26214400))
    OR EXISTS (SELECT 1 FROM community_messages WHERE kind IN ('image', 'video', 'document') AND ref = p_path) THEN
    RAISE EXCEPTION 'invalid_message';
  END IF;
  IF (SELECT count(*) FROM community_messages WHERE user_id = v_uid AND created_at > now() - interval '1 minute') >= 30 THEN RAISE EXCEPTION 'too_fast'; END IF;
  INSERT INTO community_messages (community_id, user_id, display_name, avatar_url, kind, body, ref, view_once, meta)
  VALUES (p_community, v_uid, v_me.display_name, v_me.avatar_url, p_kind, left(btrim(coalesce(p_caption, '')), 1000), p_path,
    coalesce(p_view_once, false) AND p_kind <> 'document',
    jsonb_strip_nulls(jsonb_build_object('name', nullif(v_name, ''), 'size', v_size, 'mime', v_mime,
      'width', CASE WHEN p_width BETWEEN 1 AND 20000 THEN p_width END,
      'height', CASE WHEN p_height BETWEEN 1 AND 20000 THEN p_height END)))
  RETURNING * INTO v_row;
  RETURN to_jsonb(v_row);
END $$;
REVOKE EXECUTE ON FUNCTION public.post_community_file(uuid, text, text, text, text, boolean, integer, integer) FROM public, anon;
GRANT EXECUTE ON FUNCTION public.post_community_file(uuid, text, text, text, text, boolean, integer, integer) TO authenticated, service_role;

-- Opening once now covers photos and videos as well as voice messages: only the first opening is granted.
CREATE OR REPLACE FUNCTION public.open_community_voice(p_message uuid) RETURNS boolean
LANGUAGE plpgsql SECURITY DEFINER SET search_path = public AS $$
DECLARE v_uid uuid := auth.uid(); v_msg community_messages;
BEGIN
  IF v_uid IS NULL THEN RAISE EXCEPTION 'auth_required'; END IF;
  SELECT m.* INTO v_msg FROM community_messages m
    JOIN community_members cm ON cm.community_id = m.community_id AND cm.user_id = v_uid
    WHERE m.id = p_message AND m.kind IN ('audio', 'image', 'video');
  IF NOT FOUND THEN RETURN false; END IF;
  IF NOT v_msg.view_once THEN RETURN true; END IF;
  IF v_msg.user_id = v_uid THEN RETURN false; END IF;
  INSERT INTO community_message_opens (message_id, user_id) VALUES (p_message, v_uid) ON CONFLICT DO NOTHING;
  RETURN FOUND;
END $$;

-- Members read the files of their groups; a view-once file only during the two minutes after its single opening.
CREATE OR REPLACE FUNCTION public.can_read_community_media(p_name text) RETURNS boolean
LANGUAGE sql STABLE SECURITY DEFINER SET search_path = public AS $$
  SELECT EXISTS (
    SELECT 1 FROM community_messages m
    JOIN community_members cm ON cm.community_id = m.community_id AND cm.user_id = auth.uid()
    WHERE m.kind IN ('audio', 'image', 'video', 'document') AND m.ref = p_name
      AND (NOT m.view_once OR EXISTS (SELECT 1 FROM community_message_opens o
        WHERE o.message_id = m.id AND o.user_id = auth.uid() AND o.opened_at > now() - interval '2 minutes')))
$$;
