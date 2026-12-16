ALTER TABLE public.call_participants ADD COLUMN removed boolean NOT NULL DEFAULT false;

CREATE OR REPLACE FUNCTION public.call_sync(p_room uuid)
RETURNS jsonb LANGUAGE plpgsql SECURITY DEFINER SET search_path = public AS $$
DECLARE v_uid uuid := auth.uid(); v_room call_rooms; v_signals jsonb; v_people jsonb; v_removed boolean;
BEGIN
  IF v_uid IS NULL THEN RAISE EXCEPTION 'auth_required'; END IF;
  SELECT * INTO v_room FROM call_rooms WHERE id = p_room;
  IF NOT FOUND THEN RETURN NULL; END IF;
  SELECT removed INTO v_removed FROM call_participants WHERE room_id = p_room AND user_id = v_uid;
  IF NOT FOUND THEN RETURN NULL; END IF;
  IF v_room.status <> 'open' THEN RETURN jsonb_build_object('status', 'ended'); END IF;
  IF v_removed THEN RETURN jsonb_build_object('status', 'removed'); END IF;
  UPDATE call_participants SET seen_at = now() WHERE room_id = p_room AND user_id = v_uid;
  WITH taken AS (DELETE FROM call_signals WHERE room_id = p_room AND to_user = v_uid RETURNING id, from_user, kind, payload)
  SELECT coalesce(jsonb_agg(jsonb_build_object('from', from_user, 'kind', kind, 'payload', payload) ORDER BY id), '[]'::jsonb) INTO v_signals FROM taken;
  SELECT coalesce(jsonb_agg(jsonb_build_object(
      'user_id', user_id, 'session', session, 'display_name', display_name, 'avatar_url', avatar_url, 'role', role,
      'mic_on', mic_on, 'can_speak', can_speak, 'hand_raised_at', hand_raised_at, 'joined_at', joined_at) ORDER BY joined_at), '[]'::jsonb)
    INTO v_people FROM call_participants WHERE room_id = p_room AND NOT removed AND seen_at > now() - interval '12 seconds';
  RETURN jsonb_build_object('status', 'open', 'title', v_room.title, 'code', v_room.code, 'owner_id', v_room.owner_id,
    'muted_all', v_room.muted_all, 'participants', v_people, 'signals', v_signals);
END $$;

CREATE OR REPLACE FUNCTION public.join_call(p_code text, p_name text, p_avatar text)
RETURNS uuid LANGUAGE plpgsql SECURITY DEFINER SET search_path = public AS $$
DECLARE v_uid uuid := auth.uid(); v_room call_rooms; v_name text := left(btrim(coalesce(p_name, '')), 80); v_avatar text := nullif(left(coalesce(p_avatar, ''), 500), '');
BEGIN
  IF v_uid IS NULL THEN RAISE EXCEPTION 'auth_required'; END IF;
  SELECT * INTO v_room FROM call_rooms WHERE code = upper(btrim(coalesce(p_code, ''))) AND status = 'open';
  IF NOT FOUND THEN RETURN NULL; END IF;
  IF v_avatar IS NOT NULL AND v_avatar !~ '^https://' THEN v_avatar := NULL; END IF;
  IF (SELECT count(*) FROM call_participants WHERE room_id = v_room.id AND user_id <> v_uid AND NOT removed AND seen_at > now() - interval '12 seconds') >= 30 THEN
    RAISE EXCEPTION 'call_full';
  END IF;
  INSERT INTO call_participants (room_id, user_id, display_name, avatar_url, role)
  VALUES (v_room.id, v_uid, coalesce(nullif(v_name, ''), 'Fidèle'), v_avatar, CASE WHEN v_room.owner_id = v_uid THEN 'host' ELSE 'member' END)
  ON CONFLICT (room_id, user_id) DO UPDATE SET display_name = EXCLUDED.display_name, avatar_url = EXCLUDED.avatar_url,
    session = gen_random_uuid(), mic_on = false, can_speak = false, hand_raised_at = NULL, removed = false, seen_at = now();
  DELETE FROM call_signals WHERE room_id = v_room.id AND (to_user = v_uid OR from_user = v_uid);
  RETURN v_room.id;
END $$;

CREATE OR REPLACE FUNCTION public.set_call_state(p_room uuid, p_mic boolean, p_hand boolean)
RETURNS boolean LANGUAGE plpgsql SECURITY DEFINER SET search_path = public AS $$
DECLARE v_uid uuid := auth.uid(); v_room call_rooms; v_mic boolean;
BEGIN
  IF v_uid IS NULL THEN RAISE EXCEPTION 'auth_required'; END IF;
  SELECT * INTO v_room FROM call_rooms WHERE id = p_room AND status = 'open';
  IF NOT FOUND THEN RETURN false; END IF;
  UPDATE call_participants SET
    mic_on = CASE WHEN p_mic IS NULL THEN mic_on ELSE p_mic AND (role = 'host' OR NOT v_room.muted_all OR can_speak) END,
    hand_raised_at = CASE WHEN p_hand IS NULL THEN hand_raised_at WHEN NOT p_hand THEN NULL ELSE coalesce(hand_raised_at, now()) END,
    seen_at = now()
  WHERE room_id = p_room AND user_id = v_uid AND NOT removed RETURNING mic_on INTO v_mic;
  RETURN coalesce(v_mic, false);
END $$;

CREATE OR REPLACE FUNCTION public.send_call_signal(p_room uuid, p_to uuid, p_kind text, p_payload jsonb)
RETURNS boolean LANGUAGE plpgsql SECURITY DEFINER SET search_path = public AS $$
DECLARE v_uid uuid := auth.uid();
BEGIN
  IF v_uid IS NULL THEN RAISE EXCEPTION 'auth_required'; END IF;
  IF p_kind NOT IN ('offer', 'answer') OR p_payload IS NULL OR pg_column_size(p_payload) > 60000 THEN RETURN false; END IF;
  IF NOT EXISTS (SELECT 1 FROM call_rooms WHERE id = p_room AND status = 'open') THEN RETURN false; END IF;
  IF (SELECT count(*) FROM call_participants WHERE room_id = p_room AND NOT removed AND user_id IN (v_uid, p_to)) < 2 OR v_uid = p_to THEN RETURN false; END IF;
  DELETE FROM call_signals WHERE room_id = p_room AND created_at < now() - interval '2 minutes';
  INSERT INTO call_signals (room_id, from_user, to_user, kind, payload) VALUES (p_room, v_uid, p_to, p_kind, p_payload);
  RETURN true;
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

CREATE OR REPLACE FUNCTION public.list_open_calls()
RETURNS TABLE (id uuid, title text, code text, host_name text, people integer, created_at timestamptz, mine boolean)
LANGUAGE sql STABLE SECURITY DEFINER SET search_path = public AS $$
  SELECT r.id, r.title, r.code,
    coalesce((SELECT p.display_name FROM call_participants p WHERE p.room_id = r.id AND p.role = 'host'), ''),
    (SELECT count(*)::integer FROM call_participants p WHERE p.room_id = r.id AND NOT p.removed AND p.seen_at > now() - interval '12 seconds'),
    r.created_at, r.owner_id = auth.uid()
  FROM call_rooms r
  WHERE auth.uid() IS NOT NULL AND r.status = 'open' AND r.listed
    AND EXISTS (SELECT 1 FROM call_participants p WHERE p.room_id = r.id AND NOT p.removed AND p.seen_at > now() - interval '30 seconds')
  ORDER BY r.created_at DESC LIMIT 50;
$$;