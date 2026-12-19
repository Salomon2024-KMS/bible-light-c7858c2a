ALTER TABLE public.communities
  ADD COLUMN photo text,
  ADD COLUMN only_admins_post boolean NOT NULL DEFAULT false,
  ADD COLUMN members_edit_info boolean NOT NULL DEFAULT false;

ALTER TABLE public.community_messages
  ADD COLUMN edited_at timestamptz,
  ADD COLUMN updated_at timestamptz NOT NULL DEFAULT now(),
  ADD COLUMN view_once boolean NOT NULL DEFAULT false,
  ADD COLUMN meta jsonb;
UPDATE public.community_messages SET updated_at = created_at WHERE updated_at <> created_at;
ALTER TABLE public.community_messages DROP CONSTRAINT community_messages_kind_check;
ALTER TABLE public.community_messages ADD CONSTRAINT community_messages_kind_check CHECK (kind IN ('text', 'prayer', 'verse', 'audio'));
CREATE INDEX community_messages_updated_idx ON public.community_messages (community_id, updated_at);
CREATE INDEX community_messages_audio_idx ON public.community_messages (ref) WHERE kind = 'audio';

CREATE TABLE public.community_message_opens (
  message_id uuid NOT NULL REFERENCES public.community_messages(id) ON DELETE CASCADE,
  user_id uuid NOT NULL,
  opened_at timestamptz NOT NULL DEFAULT now(),
  PRIMARY KEY (message_id, user_id)
);
CREATE INDEX community_message_opens_user_idx ON public.community_message_opens (user_id, message_id);
GRANT SELECT ON public.community_message_opens TO authenticated;
GRANT ALL ON public.community_message_opens TO service_role;
ALTER TABLE public.community_message_opens ENABLE ROW LEVEL SECURITY;
CREATE POLICY "Members read their own openings" ON public.community_message_opens FOR SELECT TO authenticated
  USING (user_id = (SELECT auth.uid()));

-- Who may write in a group: everyone, or only the creator and moderators when the group is restricted.
CREATE FUNCTION public.community_can_post(p_community uuid, p_role text) RETURNS boolean
LANGUAGE sql STABLE SECURITY DEFINER SET search_path = public AS $$
  SELECT p_role IN ('owner', 'moderator') OR NOT coalesce((SELECT only_admins_post FROM communities WHERE id = p_community), false)
$$;
REVOKE EXECUTE ON FUNCTION public.community_can_post(uuid, text) FROM public, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.community_can_post(uuid, text) TO service_role;

CREATE OR REPLACE FUNCTION public.post_community_message(p_community uuid, p_kind text, p_body text) RETURNS jsonb
LANGUAGE plpgsql SECURITY DEFINER SET search_path = public AS $$
DECLARE v_uid uuid := auth.uid(); v_me community_members; v_body text := left(btrim(coalesce(p_body, '')), 1000); v_row community_messages;
BEGIN
  IF v_uid IS NULL THEN RAISE EXCEPTION 'auth_required'; END IF;
  SELECT * INTO v_me FROM community_members WHERE community_id = p_community AND user_id = v_uid;
  IF NOT FOUND THEN RAISE EXCEPTION 'not_member'; END IF;
  IF NOT community_can_post(p_community, v_me.role) THEN RAISE EXCEPTION 'admins_only'; END IF;
  IF p_kind NOT IN ('text', 'prayer') OR v_body = '' THEN RAISE EXCEPTION 'invalid_message'; END IF;
  IF (SELECT count(*) FROM community_messages WHERE user_id = v_uid AND created_at > now() - interval '1 minute') >= 30 THEN RAISE EXCEPTION 'too_fast'; END IF;
  INSERT INTO community_messages (community_id, user_id, display_name, avatar_url, kind, body)
  VALUES (p_community, v_uid, v_me.display_name, v_me.avatar_url, p_kind, v_body) RETURNING * INTO v_row;
  RETURN to_jsonb(v_row);
END $$;

CREATE OR REPLACE FUNCTION public.post_community_verse(p_community uuid, p_translation text, p_book integer, p_chapter integer, p_verse integer) RETURNS jsonb
LANGUAGE plpgsql SECURITY DEFINER SET search_path = public AS $$
DECLARE v_uid uuid := auth.uid(); v_me community_members; v_text text; v_row community_messages;
BEGIN
  IF v_uid IS NULL THEN RAISE EXCEPTION 'auth_required'; END IF;
  SELECT * INTO v_me FROM community_members WHERE community_id = p_community AND user_id = v_uid;
  IF NOT FOUND THEN RAISE EXCEPTION 'not_member'; END IF;
  IF NOT community_can_post(p_community, v_me.role) THEN RAISE EXCEPTION 'admins_only'; END IF;
  SELECT v.text INTO v_text FROM verses v JOIN translations t ON t.id = v.translation_id AND t.published
    WHERE v.translation_id = p_translation AND v.book = p_book AND v.chapter = p_chapter AND v.verse = p_verse;
  IF v_text IS NULL THEN RAISE EXCEPTION 'verse_missing'; END IF;
  IF (SELECT count(*) FROM community_messages WHERE user_id = v_uid AND created_at > now() - interval '1 minute') >= 30 THEN RAISE EXCEPTION 'too_fast'; END IF;
  INSERT INTO community_messages (community_id, user_id, display_name, avatar_url, kind, body, ref)
  VALUES (p_community, v_uid, v_me.display_name, v_me.avatar_url, 'verse', v_text, p_book || '.' || p_chapter || '.' || p_verse || '.' || p_translation)
  RETURNING * INTO v_row;
  RETURN to_jsonb(v_row);
END $$;

-- Only the author corrects a written message; verses and voice messages are never rewritten.
CREATE FUNCTION public.edit_community_message(p_message uuid, p_body text) RETURNS jsonb
LANGUAGE plpgsql SECURITY DEFINER SET search_path = public AS $$
DECLARE v_uid uuid := auth.uid(); v_body text := left(btrim(coalesce(p_body, '')), 1000); v_row community_messages;
BEGIN
  IF v_uid IS NULL THEN RAISE EXCEPTION 'auth_required'; END IF;
  IF v_body = '' THEN RAISE EXCEPTION 'invalid_message'; END IF;
  UPDATE community_messages SET body = v_body, edited_at = now(), updated_at = now()
  WHERE id = p_message AND user_id = v_uid AND kind IN ('text', 'prayer')
    AND community_id IN (SELECT community_id FROM community_members WHERE user_id = v_uid)
  RETURNING * INTO v_row;
  IF NOT FOUND THEN RAISE EXCEPTION 'not_allowed'; END IF;
  RETURN to_jsonb(v_row);
END $$;

-- A voice message points at a recording its author has just uploaded into the group's own folder.
CREATE FUNCTION public.post_community_voice(p_community uuid, p_path text, p_seconds integer, p_peaks jsonb, p_view_once boolean) RETURNS jsonb
LANGUAGE plpgsql SECURITY DEFINER SET search_path = public AS $$
DECLARE v_uid uuid := auth.uid(); v_me community_members; v_row community_messages; v_peaks jsonb := coalesce(p_peaks, '[]'::jsonb);
BEGIN
  IF v_uid IS NULL THEN RAISE EXCEPTION 'auth_required'; END IF;
  SELECT * INTO v_me FROM community_members WHERE community_id = p_community AND user_id = v_uid;
  IF NOT FOUND THEN RAISE EXCEPTION 'not_member'; END IF;
  IF NOT community_can_post(p_community, v_me.role) THEN RAISE EXCEPTION 'admins_only'; END IF;
  IF p_seconds IS NULL OR p_seconds NOT BETWEEN 1 AND 300 OR jsonb_typeof(v_peaks) <> 'array' OR jsonb_array_length(v_peaks) > 64 OR length(v_peaks::text) > 600
    OR p_path IS NULL OR p_path !~ ('^' || p_community::text || '/' || v_uid::text || '/[0-9a-f-]{36}\.(webm|m4a|ogg)$')
    OR NOT EXISTS (SELECT 1 FROM storage.objects o WHERE o.bucket_id = 'community-media' AND o.name = p_path)
    OR EXISTS (SELECT 1 FROM community_messages WHERE kind = 'audio' AND ref = p_path) THEN
    RAISE EXCEPTION 'invalid_message';
  END IF;
  IF (SELECT count(*) FROM community_messages WHERE user_id = v_uid AND created_at > now() - interval '1 minute') >= 30 THEN RAISE EXCEPTION 'too_fast'; END IF;
  INSERT INTO community_messages (community_id, user_id, display_name, avatar_url, kind, body, ref, view_once, meta)
  VALUES (p_community, v_uid, v_me.display_name, v_me.avatar_url, 'audio', '', p_path, coalesce(p_view_once, false),
    jsonb_build_object('seconds', p_seconds, 'peaks', v_peaks))
  RETURNING * INTO v_row;
  RETURN to_jsonb(v_row);
END $$;

-- Listening once: the first opening is recorded and leaves two minutes to fetch the recording; later ones are refused.
CREATE FUNCTION public.open_community_voice(p_message uuid) RETURNS boolean
LANGUAGE plpgsql SECURITY DEFINER SET search_path = public AS $$
DECLARE v_uid uuid := auth.uid(); v_msg community_messages;
BEGIN
  IF v_uid IS NULL THEN RAISE EXCEPTION 'auth_required'; END IF;
  SELECT m.* INTO v_msg FROM community_messages m
    JOIN community_members cm ON cm.community_id = m.community_id AND cm.user_id = v_uid
    WHERE m.id = p_message AND m.kind = 'audio';
  IF NOT FOUND THEN RETURN false; END IF;
  IF NOT v_msg.view_once THEN RETURN true; END IF;
  IF v_msg.user_id = v_uid THEN RETURN false; END IF;
  INSERT INTO community_message_opens (message_id, user_id) VALUES (p_message, v_uid) ON CONFLICT DO NOTHING;
  RETURN EXISTS (SELECT 1 FROM community_message_opens WHERE message_id = p_message AND user_id = v_uid AND opened_at > now() - interval '2 minutes');
END $$;

CREATE FUNCTION public.can_read_community_media(p_name text) RETURNS boolean
LANGUAGE sql STABLE SECURITY DEFINER SET search_path = public AS $$
  SELECT EXISTS (
    SELECT 1 FROM community_messages m
    JOIN community_members cm ON cm.community_id = m.community_id AND cm.user_id = auth.uid()
    WHERE m.kind = 'audio' AND m.ref = p_name
      AND (NOT m.view_once OR EXISTS (SELECT 1 FROM community_message_opens o
        WHERE o.message_id = m.id AND o.user_id = auth.uid() AND o.opened_at > now() - interval '2 minutes')))
$$;
REVOKE EXECUTE ON FUNCTION public.can_read_community_media(text) FROM public, anon;
GRANT EXECUTE ON FUNCTION public.can_read_community_media(text) TO authenticated, service_role;

CREATE POLICY "Members listen to community recordings" ON storage.objects FOR SELECT TO authenticated
  USING (bucket_id = 'community-media' AND public.can_read_community_media(name));
CREATE POLICY "Members upload community recordings" ON storage.objects FOR INSERT TO authenticated
  WITH CHECK (bucket_id = 'community-media'
    AND (storage.foldername(name))[1] IN (SELECT c::text FROM public.user_community_ids() c)
    AND (storage.foldername(name))[2] = (SELECT auth.uid())::text);

-- Group settings belong to the creator and the moderators.
CREATE FUNCTION public.set_community_permissions(p_community uuid, p_only_admins_post boolean, p_members_edit_info boolean) RETURNS boolean
LANGUAGE plpgsql SECURITY DEFINER SET search_path = public AS $$
BEGIN
  IF auth.uid() IS NULL THEN RAISE EXCEPTION 'auth_required'; END IF;
  IF NOT EXISTS (SELECT 1 FROM community_members WHERE community_id = p_community AND user_id = auth.uid() AND role IN ('owner', 'moderator')) THEN RETURN false; END IF;
  UPDATE communities SET only_admins_post = coalesce(p_only_admins_post, only_admins_post),
    members_edit_info = coalesce(p_members_edit_info, members_edit_info) WHERE id = p_community;
  RETURN FOUND;
END $$;

DROP FUNCTION public.create_community(text, text, text, text, text);
CREATE FUNCTION public.create_community(p_name text, p_description text, p_avatar text, p_user_name text, p_user_avatar text, p_photo text DEFAULT NULL) RETURNS jsonb
LANGUAGE plpgsql SECURITY DEFINER SET search_path = public AS $$
DECLARE v_uid uuid := auth.uid(); v_name text := left(btrim(coalesce(p_name, '')), 60); v_code text; v_id uuid;
  v_avatar text := CASE WHEN p_avatar ~ '^data:image/(jpeg|png|webp);base64,[A-Za-z0-9+/=]+$' AND length(p_avatar) <= 40000 THEN p_avatar END;
BEGIN
  IF v_uid IS NULL THEN RAISE EXCEPTION 'auth_required'; END IF;
  IF v_name = '' THEN RAISE EXCEPTION 'name_required'; END IF;
  IF (SELECT count(*) FROM communities WHERE owner_id = v_uid) >= 20 THEN RAISE EXCEPTION 'too_many'; END IF;
  LOOP
    v_code := substr(md5(gen_random_uuid()::text || clock_timestamp()::text), 1, 16);
    EXIT WHEN NOT EXISTS (SELECT 1 FROM communities WHERE invite_code = v_code);
  END LOOP;
  INSERT INTO communities (owner_id, name, description, avatar, photo, invite_code)
  VALUES (v_uid, v_name, left(btrim(coalesce(p_description, '')), 300), v_avatar,
    CASE WHEN v_avatar IS NOT NULL AND p_photo ~ '^data:image/(jpeg|png|webp);base64,[A-Za-z0-9+/=]+$' AND length(p_photo) <= 200000 THEN p_photo END, v_code)
  RETURNING id INTO v_id;
  INSERT INTO community_members (community_id, user_id, role, display_name, avatar_url)
  VALUES (v_id, v_uid, 'owner', coalesce(nullif(left(btrim(coalesce(p_user_name, '')), 80), ''), 'Fidèle'),
    CASE WHEN p_user_avatar ~ '^https://' AND length(p_user_avatar) <= 500 THEN p_user_avatar END);
  RETURN jsonb_build_object('id', v_id, 'invite_code', v_code);
END $$;

-- p_avatar: NULL keeps the picture, '' removes it; the large photo always follows the small one.
DROP FUNCTION public.update_community(uuid, text, text, text);
CREATE FUNCTION public.update_community(p_community uuid, p_name text, p_description text, p_avatar text, p_photo text DEFAULT NULL) RETURNS boolean
LANGUAGE plpgsql SECURITY DEFINER SET search_path = public AS $$
DECLARE v_name text := left(btrim(coalesce(p_name, '')), 60);
  v_avatar text := CASE WHEN p_avatar ~ '^data:image/(jpeg|png|webp);base64,[A-Za-z0-9+/=]+$' AND length(p_avatar) <= 40000 THEN p_avatar END;
BEGIN
  IF auth.uid() IS NULL THEN RAISE EXCEPTION 'auth_required'; END IF;
  IF v_name = '' THEN RAISE EXCEPTION 'name_required'; END IF;
  IF NOT EXISTS (SELECT 1 FROM community_members m JOIN communities c ON c.id = m.community_id
    WHERE m.community_id = p_community AND m.user_id = auth.uid() AND (m.role IN ('owner', 'moderator') OR c.members_edit_info)) THEN RETURN false; END IF;
  UPDATE communities SET name = v_name, description = left(btrim(coalesce(p_description, '')), 300),
    avatar = CASE WHEN p_avatar IS NULL THEN avatar ELSE v_avatar END,
    photo = CASE WHEN p_avatar IS NULL THEN photo
      WHEN v_avatar IS NOT NULL AND p_photo ~ '^data:image/(jpeg|png|webp);base64,[A-Za-z0-9+/=]+$' AND length(p_photo) <= 200000 THEN p_photo END
  WHERE id = p_community;
  RETURN FOUND;
END $$;

-- One refresh of a community screen: header, running session and the messages written or corrected since p_after.
CREATE OR REPLACE FUNCTION public.community_sync(p_community uuid, p_after timestamptz) RETURNS jsonb
LANGUAGE plpgsql SECURITY DEFINER SET search_path = public AS $$
DECLARE v_uid uuid := auth.uid(); v_role text; v_c communities; v_msgs jsonb;
BEGIN
  IF v_uid IS NULL THEN RAISE EXCEPTION 'auth_required'; END IF;
  SELECT role INTO v_role FROM community_members WHERE community_id = p_community AND user_id = v_uid;
  IF NOT FOUND THEN RETURN NULL; END IF;
  SELECT * INTO v_c FROM communities WHERE id = p_community;
  IF p_after IS NULL THEN
    SELECT coalesce(jsonb_agg(to_jsonb(m) ORDER BY m.created_at, m.id), '[]'::jsonb) INTO v_msgs
    FROM (SELECT x.id, x.user_id, x.display_name, x.avatar_url, x.kind, x.body, x.ref, x.created_at, x.edited_at, x.updated_at, x.view_once, x.meta,
            (x.view_once AND EXISTS (SELECT 1 FROM community_message_opens o WHERE o.message_id = x.id AND o.user_id = v_uid)) AS opened
          FROM community_messages x WHERE x.community_id = p_community ORDER BY x.created_at DESC LIMIT 100) m;
  ELSE
    SELECT coalesce(jsonb_agg(to_jsonb(m) ORDER BY m.created_at, m.id), '[]'::jsonb) INTO v_msgs
    FROM (SELECT x.id, x.user_id, x.display_name, x.avatar_url, x.kind, x.body, x.ref, x.created_at, x.edited_at, x.updated_at, x.view_once, x.meta,
            (x.view_once AND EXISTS (SELECT 1 FROM community_message_opens o WHERE o.message_id = x.id AND o.user_id = v_uid)) AS opened
          FROM community_messages x WHERE x.community_id = p_community AND x.updated_at > p_after ORDER BY x.updated_at LIMIT 200) m;
  END IF;
  RETURN jsonb_build_object(
    'community', jsonb_build_object('id', v_c.id, 'name', v_c.name, 'description', v_c.description, 'invite_code', v_c.invite_code,
        'owner_id', v_c.owner_id, 'created_at', v_c.created_at, 'only_admins_post', v_c.only_admins_post, 'members_edit_info', v_c.members_edit_info)
      || CASE WHEN p_after IS NULL THEN jsonb_build_object('avatar', v_c.avatar) ELSE '{}'::jsonb END,
    'role', v_role,
    'members', (SELECT count(*) FROM community_members WHERE community_id = p_community),
    'session', community_active_session(p_community),
    'messages', v_msgs);
END $$;

REVOKE EXECUTE ON FUNCTION public.create_community(text, text, text, text, text, text), public.update_community(uuid, text, text, text, text),
  public.edit_community_message(uuid, text), public.post_community_voice(uuid, text, integer, jsonb, boolean),
  public.open_community_voice(uuid), public.set_community_permissions(uuid, boolean, boolean) FROM public, anon;
GRANT EXECUTE ON FUNCTION public.create_community(text, text, text, text, text, text), public.update_community(uuid, text, text, text, text),
  public.edit_community_message(uuid, text), public.post_community_voice(uuid, text, integer, jsonb, boolean),
  public.open_community_voice(uuid), public.set_community_permissions(uuid, boolean, boolean) TO authenticated, service_role;