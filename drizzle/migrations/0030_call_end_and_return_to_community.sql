-- Ending a call for everyone, and returning people to their community when they hang up.
CREATE INDEX IF NOT EXISTS community_sessions_room_idx ON public.community_sessions (room_id);

CREATE FUNCTION public.call_can_end(p_room uuid, p_user uuid) RETURNS boolean
LANGUAGE sql STABLE SECURITY DEFINER SET search_path = public AS $$
  SELECT CASE WHEN EXISTS (SELECT 1 FROM community_sessions s WHERE s.room_id = p_room AND s.kind = 'voice')
    THEN EXISTS (SELECT 1 FROM community_sessions s JOIN community_members m ON m.community_id = s.community_id
      WHERE s.room_id = p_room AND s.kind = 'voice' AND m.user_id = p_user AND m.role IN ('owner', 'moderator'))
    ELSE EXISTS (SELECT 1 FROM call_rooms r WHERE r.id = p_room AND r.owner_id = p_user) END
$$;
REVOKE EXECUTE ON FUNCTION public.call_can_end(uuid, uuid) FROM public, anon, authenticated;

CREATE OR REPLACE FUNCTION public.moderate_call(p_room uuid, p_action text, p_user uuid)
RETURNS boolean LANGUAGE plpgsql SECURITY DEFINER SET search_path = public AS $$
DECLARE v_uid uuid := auth.uid();
BEGIN
  IF v_uid IS NULL THEN RAISE EXCEPTION 'auth_required'; END IF;
  IF p_action = 'end' THEN
    -- Stopping the call for everyone belongs to the community's administrators, or to the creator of a meeting outside a community.
    IF NOT call_can_end(p_room, v_uid) THEN RETURN false; END IF;
    UPDATE call_rooms SET status = 'ended', ended_at = now() WHERE id = p_room AND status = 'open';
    IF NOT FOUND THEN RETURN false; END IF;
    DELETE FROM call_signals WHERE room_id = p_room;
    RETURN true;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM call_rooms WHERE id = p_room AND owner_id = v_uid AND status = 'open') THEN RETURN false; END IF;
  IF p_action = 'mute_all' THEN
    UPDATE call_rooms SET muted_all = true WHERE id = p_room;
    -- Never the moderator: that microphone belongs to the person who opened the call.
    UPDATE call_participants SET mic_on = false, can_speak = false WHERE room_id = p_room AND role <> 'host';
  ELSIF p_action = 'open_all' THEN
    UPDATE call_rooms SET muted_all = false WHERE id = p_room;
    UPDATE call_participants SET can_speak = false WHERE room_id = p_room;
  ELSIF p_action = 'grant' THEN
    IF (SELECT count(*) FROM call_participants WHERE room_id = p_room AND user_id <> p_user AND role <> 'host'
        AND mic_on AND NOT removed AND seen_at > now() - interval '20 seconds') >= 30 THEN RETURN false; END IF;
    UPDATE call_participants SET can_speak = true, mic_on = true, hand_raised_at = NULL WHERE room_id = p_room AND user_id = p_user AND NOT removed;
  ELSIF p_action = 'revoke' THEN
    UPDATE call_participants SET can_speak = false, mic_on = false, hand_raised_at = NULL WHERE room_id = p_room AND user_id = p_user AND role <> 'host';
  ELSIF p_action = 'lower' THEN
    UPDATE call_participants SET hand_raised_at = NULL WHERE room_id = p_room AND user_id = p_user;
  ELSIF p_action = 'kick' THEN
    UPDATE call_participants SET removed = true, can_speak = false, mic_on = false, hand_raised_at = NULL, seen_at = now() - interval '1 hour'
      WHERE room_id = p_room AND user_id = p_user AND role <> 'host';
    IF NOT FOUND THEN RETURN false; END IF;
    DELETE FROM call_signals WHERE room_id = p_room AND (to_user = p_user OR from_user = p_user);
  ELSE
    RETURN false;
  END IF;
  RETURN true;
END $$;

CREATE OR REPLACE FUNCTION public.call_sync(p_room uuid, p_avoid uuid DEFAULT NULL)
RETURNS jsonb LANGUAGE plpgsql SECURITY DEFINER SET search_path = public AS $$
DECLARE v_uid uuid := auth.uid(); v_room call_rooms; v_me call_participants; v_signals jsonb; v_people jsonb;
  v_children jsonb; v_parent jsonb; v_total integer; v_alive boolean; v_new uuid; v_community uuid;
BEGIN
  IF v_uid IS NULL THEN RAISE EXCEPTION 'auth_required'; END IF;
  SELECT * INTO v_room FROM call_rooms WHERE id = p_room;
  IF NOT FOUND THEN RETURN NULL; END IF;
  SELECT * INTO v_me FROM call_participants WHERE room_id = p_room AND user_id = v_uid;
  IF NOT FOUND THEN RETURN NULL; END IF;
  -- The community this call belongs to, told only to its members, so leaving returns them to that discussion.
  SELECT s.community_id INTO v_community FROM community_sessions s
    JOIN community_members m ON m.community_id = s.community_id AND m.user_id = v_uid
    WHERE s.room_id = p_room AND s.kind = 'voice' LIMIT 1;
  IF v_room.status <> 'open' THEN RETURN jsonb_build_object('status', 'ended', 'community_id', v_community); END IF;
  IF v_me.removed THEN RETURN jsonb_build_object('status', 'removed', 'community_id', v_community); END IF;
  UPDATE call_participants SET seen_at = now() WHERE room_id = p_room AND user_id = v_uid;

  IF v_me.role <> 'host' THEN
    v_alive := v_me.parent_id IS NOT NULL AND EXISTS (SELECT 1 FROM call_participants
      WHERE room_id = p_room AND user_id = v_me.parent_id AND NOT removed AND seen_at > now() - interval '20 seconds');
    IF NOT v_alive OR (p_avoid IS NOT NULL AND v_me.parent_id = p_avoid) THEN
      v_new := call_pick_parent(p_room, v_uid, p_avoid);
      IF v_new IS NULL AND v_alive THEN v_new := v_me.parent_id; END IF;
      IF v_new IS DISTINCT FROM v_me.parent_id THEN
        UPDATE call_participants SET parent_id = v_new WHERE room_id = p_room AND user_id = v_uid;
        v_me.parent_id := v_new;
      END IF;
    END IF;
    SELECT jsonb_build_object('user_id', user_id, 'session', session) INTO v_parent
      FROM call_participants WHERE room_id = p_room AND user_id = v_me.parent_id;
  END IF;

  WITH taken AS (DELETE FROM call_signals WHERE room_id = p_room AND to_user = v_uid RETURNING id, from_user, kind, payload)
  SELECT coalesce(jsonb_agg(jsonb_build_object('from', from_user, 'kind', kind, 'payload', payload) ORDER BY id), '[]'::jsonb) INTO v_signals FROM taken;

  SELECT count(*)::integer INTO v_total FROM call_participants
    WHERE room_id = p_room AND NOT removed AND seen_at > now() - interval '20 seconds';
  SELECT coalesce(jsonb_agg(jsonb_build_object('user_id', user_id, 'session', session)), '[]'::jsonb) INTO v_children
    FROM call_participants WHERE room_id = p_room AND parent_id = v_uid AND NOT removed AND seen_at > now() - interval '20 seconds';

  SELECT coalesce(jsonb_agg(jsonb_build_object(
      'user_id', user_id, 'session', session, 'display_name', display_name, 'avatar_url', avatar_url, 'role', role,
      'mic_on', mic_on, 'music_on', music_on, 'can_speak', can_speak, 'hand_raised_at', hand_raised_at, 'joined_at', joined_at) ORDER BY seq), '[]'::jsonb)
    INTO v_people
    FROM (SELECT p.*, (p.role = 'host' OR p.mic_on OR p.hand_raised_at IS NOT NULL) AS featured,
            row_number() OVER (PARTITION BY (p.role = 'host' OR p.mic_on OR p.hand_raised_at IS NOT NULL) ORDER BY p.seq) AS rn
          FROM call_participants p
          WHERE p.room_id = p_room AND NOT p.removed AND p.seen_at > now() - interval '20 seconds') s
    WHERE s.user_id = v_uid OR s.rn <= CASE WHEN s.featured THEN 150 ELSE 60 END;

  RETURN jsonb_build_object('status', 'open', 'title', v_room.title, 'code', v_room.code, 'owner_id', v_room.owner_id,
    'community_id', v_community, 'can_end', call_can_end(p_room, v_uid),
    'muted_all', v_room.muted_all, 'total', v_total, 'participants', v_people, 'parent', v_parent, 'children', v_children, 'signals', v_signals);
END $$;
