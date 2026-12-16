CREATE OR REPLACE FUNCTION public.join_call(p_code text, p_name text, p_avatar text)
RETURNS uuid LANGUAGE plpgsql SECURITY DEFINER SET search_path = public AS $$
DECLARE v_uid uuid := auth.uid(); v_room call_rooms; v_name text := left(btrim(coalesce(p_name, '')), 80); v_avatar text := nullif(left(coalesce(p_avatar, ''), 500), '');
BEGIN
  IF v_uid IS NULL THEN RAISE EXCEPTION 'auth_required'; END IF;
  SELECT * INTO v_room FROM call_rooms WHERE code = upper(btrim(coalesce(p_code, ''))) AND status = 'open';
  IF NOT FOUND THEN RETURN NULL; END IF;
  IF EXISTS (SELECT 1 FROM call_participants WHERE room_id = v_room.id AND user_id = v_uid AND removed) THEN
    RAISE EXCEPTION 'call_removed';
  END IF;
  IF v_avatar IS NOT NULL AND v_avatar !~ '^https://' THEN v_avatar := NULL; END IF;
  IF (SELECT count(*) FROM call_participants WHERE room_id = v_room.id AND user_id <> v_uid AND NOT removed AND seen_at > now() - interval '12 seconds') >= 30 THEN
    RAISE EXCEPTION 'call_full';
  END IF;
  INSERT INTO call_participants (room_id, user_id, display_name, avatar_url, role)
  VALUES (v_room.id, v_uid, coalesce(nullif(v_name, ''), 'Fidèle'), v_avatar, CASE WHEN v_room.owner_id = v_uid THEN 'host' ELSE 'member' END)
  ON CONFLICT (room_id, user_id) DO UPDATE SET display_name = EXCLUDED.display_name, avatar_url = EXCLUDED.avatar_url,
    session = gen_random_uuid(), mic_on = false, can_speak = false, hand_raised_at = NULL, seen_at = now();
  DELETE FROM call_signals WHERE room_id = v_room.id AND (to_user = v_uid OR from_user = v_uid);
  RETURN v_room.id;
END $$;