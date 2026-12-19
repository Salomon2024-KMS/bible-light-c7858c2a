-- Calls: the moderator's microphone opens on entry, 30 open microphones, background music flag.
ALTER TABLE public.call_participants ADD COLUMN IF NOT EXISTS music_on boolean NOT NULL DEFAULT false;

CREATE OR REPLACE FUNCTION public.join_call(p_code text, p_name text, p_avatar text)
RETURNS uuid LANGUAGE plpgsql SECURITY DEFINER SET search_path = public AS $$
DECLARE v_uid uuid := auth.uid(); v_room call_rooms; v_name text := left(btrim(coalesce(p_name, '')), 80); v_avatar text := nullif(left(coalesce(p_avatar, ''), 500), '');
  v_host boolean;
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
  v_host := v_room.owner_id = v_uid;
  -- The moderator enters with an open microphone; only the moderator closes it.
  INSERT INTO call_participants (room_id, user_id, display_name, avatar_url, role, mic_on)
  VALUES (v_room.id, v_uid, coalesce(nullif(v_name, ''), 'Fidèle'), v_avatar, CASE WHEN v_host THEN 'host' ELSE 'member' END, v_host)
  ON CONFLICT (room_id, user_id) DO UPDATE SET display_name = EXCLUDED.display_name, avatar_url = EXCLUDED.avatar_url,
    session = gen_random_uuid(), mic_on = v_host, music_on = false, can_speak = false, hand_raised_at = NULL, seen_at = now();
  UPDATE call_participants SET parent_id = call_pick_parent(v_room.id, v_uid, NULL) WHERE room_id = v_room.id AND user_id = v_uid;
  DELETE FROM call_signals WHERE room_id = v_room.id AND (to_user = v_uid OR from_user = v_uid);
  RETURN v_room.id;
END $$;

CREATE OR REPLACE FUNCTION public.set_call_state(p_room uuid, p_mic boolean, p_hand boolean)
RETURNS boolean LANGUAGE plpgsql SECURITY DEFINER SET search_path = public AS $$
DECLARE v_uid uuid := auth.uid(); v_room call_rooms; v_mic boolean; v_full boolean;
BEGIN
  IF v_uid IS NULL THEN RAISE EXCEPTION 'auth_required'; END IF;
  SELECT * INTO v_room FROM call_rooms WHERE id = p_room AND status = 'open';
  IF NOT FOUND THEN RETURN false; END IF;
  v_full := (SELECT count(*) FROM call_participants WHERE room_id = p_room AND user_id <> v_uid AND role <> 'host'
    AND mic_on AND NOT removed AND seen_at > now() - interval '20 seconds') >= 30;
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
  ELSIF p_action = 'end' THEN
    UPDATE call_rooms SET status = 'ended', ended_at = now() WHERE id = p_room;
    DELETE FROM call_signals WHERE room_id = p_room;
  ELSE
    RETURN false;
  END IF;
  RETURN true;
END $$;

-- Background music is the moderator's: listeners keep that line open even while the moderator's microphone is closed.
CREATE FUNCTION public.set_call_music(p_room uuid, p_on boolean)
RETURNS boolean LANGUAGE plpgsql SECURITY DEFINER SET search_path = public AS $$
DECLARE v_uid uuid := auth.uid();
BEGIN
  IF v_uid IS NULL THEN RAISE EXCEPTION 'auth_required'; END IF;
  UPDATE call_participants p SET music_on = coalesce(p_on, false)
    FROM call_rooms r
    WHERE r.id = p_room AND r.status = 'open' AND r.owner_id = v_uid
      AND p.room_id = p_room AND p.user_id = v_uid AND p.role = 'host' AND NOT p.removed;
  RETURN FOUND;
END $$;
REVOKE EXECUTE ON FUNCTION public.set_call_music(uuid, boolean) FROM public, anon;
GRANT EXECUTE ON FUNCTION public.set_call_music(uuid, boolean) TO authenticated, service_role;

CREATE OR REPLACE FUNCTION public.call_sync(p_room uuid, p_avoid uuid DEFAULT NULL)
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
    'muted_all', v_room.muted_all, 'total', v_total, 'participants', v_people, 'parent', v_parent, 'children', v_children, 'signals', v_signals);
END $$;

-- Live chat: corrected messages and voice messages.
ALTER TABLE public.live_messages ADD COLUMN IF NOT EXISTS kind text NOT NULL DEFAULT 'text' CHECK (kind IN ('text', 'audio'));
ALTER TABLE public.live_messages ADD COLUMN IF NOT EXISTS ref text;
ALTER TABLE public.live_messages ADD COLUMN IF NOT EXISTS meta jsonb;
ALTER TABLE public.live_messages ADD COLUMN IF NOT EXISTS edited_at timestamptz;

-- Written messages are inserted directly; voice messages only through send_live_voice, which checks the recording's place.
ALTER POLICY "Room participants write own chat" ON public.live_messages
  WITH CHECK (user_id = auth.uid() AND kind = 'text' AND ref IS NULL AND meta IS NULL AND edited_at IS NULL
    AND char_length(body) BETWEEN 1 AND 500
    AND (is_live_owner(room_id) OR is_live_member(room_id))
    AND EXISTS (SELECT 1 FROM live_rooms r WHERE r.id = live_messages.room_id AND r.status = 'live'));

CREATE FUNCTION public.edit_live_message(p_message uuid, p_body text)
RETURNS boolean LANGUAGE plpgsql SECURITY DEFINER SET search_path = public AS $$
DECLARE v_uid uuid := auth.uid(); v_body text := left(btrim(coalesce(p_body, '')), 500);
BEGIN
  IF v_uid IS NULL THEN RAISE EXCEPTION 'auth_required'; END IF;
  IF v_body = '' THEN RETURN false; END IF;
  -- Only the author, only written messages, only while the service is on air.
  UPDATE live_messages m SET body = v_body, edited_at = now()
    WHERE m.id = p_message AND m.user_id = v_uid AND m.kind = 'text'
      AND EXISTS (SELECT 1 FROM live_rooms r WHERE r.id = m.room_id AND r.status = 'live');
  RETURN FOUND;
END $$;
REVOKE EXECUTE ON FUNCTION public.edit_live_message(uuid, text) FROM public, anon;
GRANT EXECUTE ON FUNCTION public.edit_live_message(uuid, text) TO authenticated, service_role;

-- Recordings are stored as "<room>/<author>/<file>" in the private live-voice bucket.
CREATE FUNCTION public.can_use_live_voice(p_name text, p_write boolean)
RETURNS boolean LANGUAGE plpgsql STABLE SECURITY DEFINER SET search_path = public AS $$
DECLARE v_parts text[] := string_to_array(coalesce(p_name, ''), '/'); v_room uuid;
BEGIN
  IF auth.uid() IS NULL OR array_length(v_parts, 1) <> 3
     OR v_parts[1] !~ '^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$' THEN RETURN false; END IF;
  v_room := v_parts[1]::uuid;
  IF p_write AND v_parts[2] <> auth.uid()::text THEN RETURN false; END IF;
  RETURN (is_live_owner(v_room) OR is_live_member(v_room))
    AND EXISTS (SELECT 1 FROM live_rooms r WHERE r.id = v_room AND r.status = 'live');
END $$;
REVOKE EXECUTE ON FUNCTION public.can_use_live_voice(text, boolean) FROM public, anon;
GRANT EXECUTE ON FUNCTION public.can_use_live_voice(text, boolean) TO authenticated, service_role;

CREATE POLICY "Live participants send voice messages" ON storage.objects FOR INSERT TO authenticated
  WITH CHECK (bucket_id = 'live-voice' AND public.can_use_live_voice(name, true));
CREATE POLICY "Live participants hear voice messages" ON storage.objects FOR SELECT TO authenticated
  USING (bucket_id = 'live-voice' AND public.can_use_live_voice(name, false));

CREATE FUNCTION public.send_live_voice(p_room uuid, p_path text, p_seconds integer, p_peaks jsonb, p_name text, p_avatar text)
RETURNS jsonb LANGUAGE plpgsql SECURITY DEFINER SET search_path = public AS $$
DECLARE v_uid uuid := auth.uid(); v_row live_messages; v_avatar text := nullif(left(coalesce(p_avatar, ''), 1000), '');
BEGIN
  IF v_uid IS NULL THEN RAISE EXCEPTION 'auth_required'; END IF;
  IF NOT can_use_live_voice(p_path, true) OR split_part(p_path, '/', 1) <> p_room::text
     OR p_path !~ '\.(webm|m4a|ogg)$' OR length(p_path) > 200 THEN RAISE EXCEPTION 'voice_refused'; END IF;
  IF v_avatar IS NOT NULL AND v_avatar !~ '^https://' THEN v_avatar := NULL; END IF;
  IF jsonb_typeof(coalesce(p_peaks, '[]'::jsonb)) <> 'array' OR jsonb_array_length(coalesce(p_peaks, '[]'::jsonb)) > 64 THEN p_peaks := '[]'::jsonb; END IF;
  INSERT INTO live_messages (room_id, user_id, display_name, avatar_url, body, kind, ref, meta)
  VALUES (p_room, v_uid, coalesce(nullif(left(btrim(coalesce(p_name, '')), 80), ''), 'Fidèle'), v_avatar, 'Message vocal', 'audio', p_path,
    jsonb_build_object('seconds', greatest(1, least(120, coalesce(p_seconds, 1))), 'peaks', coalesce(p_peaks, '[]'::jsonb)))
  RETURNING * INTO v_row;
  RETURN to_jsonb(v_row);
END $$;
REVOKE EXECUTE ON FUNCTION public.send_live_voice(uuid, text, integer, jsonb, text, text) FROM public, anon;
GRANT EXECUTE ON FUNCTION public.send_live_voice(uuid, text, integer, jsonb, text, text) TO authenticated, service_role;
