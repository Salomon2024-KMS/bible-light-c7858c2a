-- Every community member may open a voice call; live broadcasts remain an administrator action.
CREATE OR REPLACE FUNCTION public.start_community_session(p_community uuid, p_kind text, p_room uuid) RETURNS jsonb
LANGUAGE plpgsql SECURITY DEFINER SET search_path = public AS $$
DECLARE v_uid uuid := auth.uid(); v_me community_members; v_code text; v_id uuid;
BEGIN
  IF v_uid IS NULL THEN RAISE EXCEPTION 'auth_required'; END IF;
  SELECT * INTO v_me FROM community_members WHERE community_id = p_community AND user_id = v_uid;
  IF NOT FOUND THEN RAISE EXCEPTION 'not_member'; END IF;
  IF p_kind = 'live' AND v_me.role NOT IN ('owner', 'moderator') THEN RAISE EXCEPTION 'not_moderator'; END IF;
  IF p_kind = 'voice' THEN
    SELECT code INTO v_code FROM call_rooms WHERE id = p_room AND owner_id = v_uid AND status = 'open';
  ELSIF p_kind = 'live' THEN
    SELECT code INTO v_code FROM live_rooms WHERE id = p_room AND owner_id = v_uid AND status <> 'ended';
  ELSE
    RAISE EXCEPTION 'session_kind_invalid';
  END IF;
  IF v_code IS NULL THEN RAISE EXCEPTION 'room_missing'; END IF;
  INSERT INTO community_sessions (community_id, kind, room_id, code, started_by, started_by_name)
  VALUES (p_community, p_kind, p_room, v_code, v_uid, v_me.display_name)
  ON CONFLICT (community_id, room_id) DO UPDATE SET started_at = now()
  RETURNING id INTO v_id;
  RETURN jsonb_build_object('id', v_id, 'code', v_code);
END $$;

-- Hanging up removes the person's presence; the last departure closes the room for everyone.
-- The room lock serializes departures with join_call, which takes the same lock.
CREATE OR REPLACE FUNCTION public.leave_call(p_room uuid)
RETURNS boolean LANGUAGE plpgsql SECURITY DEFINER SET search_path = public AS $$
DECLARE v_uid uuid := auth.uid(); v_status text;
BEGIN
  IF v_uid IS NULL THEN RETURN false; END IF;
  SELECT status INTO v_status FROM call_rooms WHERE id = p_room FOR UPDATE;
  IF NOT FOUND OR v_status <> 'open' THEN RETURN false; END IF;
  UPDATE call_participants SET seen_at = now() - interval '1 hour', mic_on = false, music_on = false,
    hand_raised_at = NULL, can_speak = false
    WHERE room_id = p_room AND user_id = v_uid;
  IF NOT FOUND THEN RETURN false; END IF;
  DELETE FROM call_signals WHERE room_id = p_room AND (to_user = v_uid OR from_user = v_uid);
  IF NOT EXISTS (SELECT 1 FROM call_participants
    WHERE room_id = p_room AND NOT removed AND seen_at > now() - interval '20 seconds') THEN
    UPDATE call_rooms SET status = 'ended', ended_at = now() WHERE id = p_room;
    DELETE FROM call_signals WHERE room_id = p_room;
  END IF;
  RETURN true;
END $$;
