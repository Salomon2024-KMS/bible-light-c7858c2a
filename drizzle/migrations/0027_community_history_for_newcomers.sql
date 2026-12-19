-- A newcomer finds the 50 messages that preceded their arrival, then everything posted since.
CREATE FUNCTION public.community_history_start(p_community uuid, p_user uuid) RETURNS timestamptz
LANGUAGE sql STABLE SECURITY DEFINER SET search_path = public AS $$
  SELECT coalesce((SELECT min(h.created_at) FROM (
      SELECT m.created_at FROM community_messages m
      WHERE m.community_id = p_community AND m.created_at < cm.joined_at
      ORDER BY m.created_at DESC LIMIT 50) h), cm.joined_at)
  FROM community_members cm WHERE cm.community_id = p_community AND cm.user_id = p_user
$$;
REVOKE EXECUTE ON FUNCTION public.community_history_start(uuid, uuid) FROM public, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.community_history_start(uuid, uuid) TO service_role;

CREATE OR REPLACE FUNCTION public.community_sync(p_community uuid, p_after timestamptz) RETURNS jsonb
LANGUAGE plpgsql SECURITY DEFINER SET search_path = public AS $$
DECLARE v_uid uuid := auth.uid(); v_role text; v_c communities; v_msgs jsonb; v_start timestamptz;
BEGIN
  IF v_uid IS NULL THEN RAISE EXCEPTION 'auth_required'; END IF;
  SELECT role INTO v_role FROM community_members WHERE community_id = p_community AND user_id = v_uid;
  IF NOT FOUND THEN RETURN NULL; END IF;
  SELECT * INTO v_c FROM communities WHERE id = p_community;
  v_start := community_history_start(p_community, v_uid);
  IF p_after IS NULL THEN
    SELECT coalesce(jsonb_agg(to_jsonb(m) ORDER BY m.created_at, m.id), '[]'::jsonb) INTO v_msgs
    FROM (SELECT x.id, x.user_id, x.display_name, x.avatar_url, x.kind, x.body, x.ref, x.created_at, x.edited_at, x.updated_at, x.view_once, x.meta,
            (x.view_once AND EXISTS (SELECT 1 FROM community_message_opens o WHERE o.message_id = x.id AND o.user_id = v_uid)) AS opened
          FROM community_messages x WHERE x.community_id = p_community AND x.created_at >= v_start ORDER BY x.created_at DESC LIMIT 100) m;
  ELSE
    SELECT coalesce(jsonb_agg(to_jsonb(m) ORDER BY m.created_at, m.id), '[]'::jsonb) INTO v_msgs
    FROM (SELECT x.id, x.user_id, x.display_name, x.avatar_url, x.kind, x.body, x.ref, x.created_at, x.edited_at, x.updated_at, x.view_once, x.meta,
            (x.view_once AND EXISTS (SELECT 1 FROM community_message_opens o WHERE o.message_id = x.id AND o.user_id = v_uid)) AS opened
          FROM community_messages x WHERE x.community_id = p_community AND x.created_at >= v_start AND x.updated_at > p_after ORDER BY x.updated_at LIMIT 200) m;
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

-- Files follow the same window as the messages that carry them.
CREATE OR REPLACE FUNCTION public.can_read_community_media(p_name text) RETURNS boolean
LANGUAGE sql STABLE SECURITY DEFINER SET search_path = public AS $$
  SELECT EXISTS (
    SELECT 1 FROM community_messages m
    JOIN community_members cm ON cm.community_id = m.community_id AND cm.user_id = auth.uid()
    WHERE m.kind IN ('audio', 'image', 'video', 'document') AND m.ref = p_name
      AND m.created_at >= community_history_start(m.community_id, auth.uid())
      AND (NOT m.view_once OR EXISTS (SELECT 1 FROM community_message_opens o
        WHERE o.message_id = m.id AND o.user_id = auth.uid() AND o.opened_at > now() - interval '2 minutes')))
$$;
