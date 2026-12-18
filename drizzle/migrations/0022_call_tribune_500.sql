ALTER TABLE public.call_participants ADD COLUMN seq bigint GENERATED ALWAYS AS IDENTITY;
ALTER TABLE public.call_participants ADD COLUMN parent_id uuid;
CREATE INDEX call_participants_parent_idx ON public.call_participants (room_id, parent_id);

-- Who relays the sound to p_user: the moderator first, then earlier arrivals, at most 5 listeners each.
-- A relay always comes before its listener in (moderator, arrival order), so the chain can never loop.
CREATE FUNCTION public.call_pick_parent(p_room uuid, p_user uuid, p_avoid uuid)
RETURNS uuid LANGUAGE sql VOLATILE SECURITY DEFINER SET search_path = public AS $$
  WITH me AS (SELECT seq, role FROM call_participants WHERE room_id = p_room AND user_id = p_user),
  live AS (SELECT user_id, seq, role, parent_id FROM call_participants
           WHERE room_id = p_room AND NOT removed AND seen_at > now() - interval '20 seconds'),
  load AS (SELECT parent_id, count(*) AS n FROM live WHERE parent_id IS NOT NULL AND user_id <> p_user GROUP BY parent_id)
  SELECT c.user_id FROM live c CROSS JOIN me LEFT JOIN load l ON l.parent_id = c.user_id
  WHERE me.role <> 'host' AND c.user_id <> p_user AND (p_avoid IS NULL OR c.user_id <> p_avoid)
    AND (c.role = 'host' OR c.seq < me.seq)
  ORDER BY (coalesce(l.n, 0) >= 5), CASE WHEN coalesce(l.n, 0) >= 5 THEN l.n ELSE 0 END, (c.role = 'host') DESC, c.seq
  LIMIT 1;
$$;
REVOKE EXECUTE ON FUNCTION public.call_pick_parent(uuid, uuid, uuid) FROM public, anon, authenticated;

CREATE OR REPLACE FUNCTION public.join_call(p_code text, p_name text, p_avatar text)
RETURNS uuid LANGUAGE plpgsql SECURITY DEFINER SET search_path = public AS $$
DECLARE v_uid uuid := auth.uid(); v_room call_rooms; v_name text := left(btrim(coalesce(p_name, '')), 80); v_avatar text := nullif(left(coalesce(p_avatar, ''), 500), '');
BEGIN
  IF v_uid IS NULL THEN RAISE EXCEPTION 'auth_required'; END IF;
  SELECT * INTO v_room FROM call_rooms WHERE code = upper(btrim(coalesce(p_code, ''))) AND status = 'open' FOR UPDATE;
  IF NOT FOUND THEN RETURN NULL; END IF;
  IF EXISTS (SELECT 1 FROM call_participants WHERE room_id = v_room.id AND user_id = v_uid AND removed) THEN
    RAISE EXCEPTION 'call_removed';
  END IF;
  IF v_avatar IS NOT NULL AND v_avatar !~ '^https://' THEN v_avatar := NULL; END IF;
  IF (SELECT count(*) FROM call_participants WHERE room_id = v_room.id AND user_id <> v_uid AND NOT removed AND seen_at > now() - interval '20 seconds') >= 500 THEN
    RAISE EXCEPTION 'call_full';
  END IF;
  INSERT INTO call_participants (room_id, user_id, display_name, avatar_url, role)
  VALUES (v_room.id, v_uid, coalesce(nullif(v_name, ''), 'Fidèle'), v_avatar, CASE WHEN v_room.owner_id = v_uid THEN 'host' ELSE 'member' END)
  ON CONFLICT (room_id, user_id) DO UPDATE SET display_name = EXCLUDED.display_name, avatar_url = EXCLUDED.avatar_url,
    session = gen_random_uuid(), mic_on = false, can_speak = false, hand_raised_at = NULL, seen_at = now();
  UPDATE call_participants SET parent_id = call_pick_parent(v_room.id, v_uid, NULL) WHERE room_id = v_room.id AND user_id = v_uid;
  DELETE FROM call_signals WHERE room_id = v_room.id AND (to_user = v_uid OR from_user = v_uid);
  RETURN v_room.id;
END $$;

DROP FUNCTION public.call_sync(uuid);
CREATE FUNCTION public.call_sync(p_room uuid, p_avoid uuid DEFAULT NULL)
RETURNS jsonb LANGUAGE plpgsql SECURITY DEFINER SET search_path = public AS $$
DECLARE v_uid uuid := auth.uid(); v_room call_rooms; v_me call_participants; v_signals jsonb; v_people jsonb;
  v_children jsonb; v_parent jsonb; v_total integer; v_alive boolean; v_new uuid;
BEGIN
  IF v_uid IS NULL THEN RAISE EXCEPTION 'auth_required'; END IF;
  SELECT * INTO v_room FROM call_rooms WHERE id = p_room;
  IF NOT FOUND THEN RETURN NULL; END IF;
  SELECT * INTO v_me FROM call_participants WHERE room_id = p_room AND user_id = v_uid;
  IF NOT FOUND THEN RETURN NULL; END IF;
  IF v_room.status <> 'open' THEN RETURN jsonb_build_object('status', 'ended'); END IF;
  IF v_me.removed THEN RETURN jsonb_build_object('status', 'removed'); END IF;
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

  -- The stage, raised hands and the caller always travel; the silent audience is capped so 500 phones stay light.
  SELECT coalesce(jsonb_agg(jsonb_build_object(
      'user_id', user_id, 'session', session, 'display_name', display_name, 'avatar_url', avatar_url, 'role', role,
      'mic_on', mic_on, 'can_speak', can_speak, 'hand_raised_at', hand_raised_at, 'joined_at', joined_at) ORDER BY seq), '[]'::jsonb)
    INTO v_people
    FROM (SELECT p.*, (p.role = 'host' OR p.mic_on OR p.hand_raised_at IS NOT NULL) AS featured,
            row_number() OVER (PARTITION BY (p.role = 'host' OR p.mic_on OR p.hand_raised_at IS NOT NULL) ORDER BY p.seq) AS rn
          FROM call_participants p
          WHERE p.room_id = p_room AND NOT p.removed AND p.seen_at > now() - interval '20 seconds') s
    WHERE s.user_id = v_uid OR s.rn <= CASE WHEN s.featured THEN 150 ELSE 60 END;

  RETURN jsonb_build_object('status', 'open', 'title', v_room.title, 'code', v_room.code, 'owner_id', v_room.owner_id,
    'muted_all', v_room.muted_all, 'total', v_total, 'participants', v_people, 'parent', v_parent, 'children', v_children, 'signals', v_signals);
END $$;
REVOKE EXECUTE ON FUNCTION public.call_sync(uuid, uuid) FROM public, anon;
GRANT EXECUTE ON FUNCTION public.call_sync(uuid, uuid) TO authenticated, service_role;

CREATE OR REPLACE FUNCTION public.set_call_state(p_room uuid, p_mic boolean, p_hand boolean)
RETURNS boolean LANGUAGE plpgsql SECURITY DEFINER SET search_path = public AS $$
DECLARE v_uid uuid := auth.uid(); v_room call_rooms; v_mic boolean; v_full boolean;
BEGIN
  IF v_uid IS NULL THEN RAISE EXCEPTION 'auth_required'; END IF;
  SELECT * INTO v_room FROM call_rooms WHERE id = p_room AND status = 'open';
  IF NOT FOUND THEN RETURN false; END IF;
  v_full := (SELECT count(*) FROM call_participants WHERE room_id = p_room AND user_id <> v_uid AND role <> 'host'
    AND mic_on AND NOT removed AND seen_at > now() - interval '20 seconds') >= 8;
  UPDATE call_participants SET
    mic_on = CASE WHEN p_mic IS NULL THEN mic_on
      ELSE p_mic AND (role = 'host' OR ((NOT v_room.muted_all OR can_speak) AND (mic_on OR NOT v_full))) END,
    hand_raised_at = CASE WHEN p_hand IS NULL THEN hand_raised_at WHEN NOT p_hand THEN NULL ELSE coalesce(hand_raised_at, now()) END,
    seen_at = now()
  WHERE room_id = p_room AND user_id = v_uid AND NOT removed RETURNING mic_on INTO v_mic;
  RETURN coalesce(v_mic, false);
END $$;

CREATE OR REPLACE FUNCTION public.moderate_call(p_room uuid, p_action text, p_user uuid)
RETURNS boolean LANGUAGE plpgsql SECURITY DEFINER SET search_path = public AS $$
DECLARE v_uid uuid := auth.uid();
BEGIN
  IF v_uid IS NULL THEN RAISE EXCEPTION 'auth_required'; END IF;
  IF NOT EXISTS (SELECT 1 FROM call_rooms WHERE id = p_room AND owner_id = v_uid AND status = 'open') THEN RETURN false; END IF;
  IF p_action = 'mute_all' THEN
    UPDATE call_rooms SET muted_all = true WHERE id = p_room;
    UPDATE call_participants SET mic_on = false, can_speak = false WHERE room_id = p_room AND role <> 'host';
  ELSIF p_action = 'open_all' THEN
    UPDATE call_rooms SET muted_all = false WHERE id = p_room;
    UPDATE call_participants SET can_speak = false WHERE room_id = p_room;
  ELSIF p_action = 'grant' THEN
    IF (SELECT count(*) FROM call_participants WHERE room_id = p_room AND user_id <> p_user AND role <> 'host'
        AND mic_on AND NOT removed AND seen_at > now() - interval '20 seconds') >= 8 THEN RETURN false; END IF;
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
  ELSIF p_action = 'end' THEN
    UPDATE call_rooms SET status = 'ended', ended_at = now() WHERE id = p_room;
    DELETE FROM call_signals WHERE room_id = p_room;
  ELSE
    RETURN false;
  END IF;
  RETURN true;
END $$;