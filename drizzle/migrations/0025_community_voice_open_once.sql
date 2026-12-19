-- Listening once: only the first opening is granted; it leaves two minutes to fetch the recording.
CREATE OR REPLACE FUNCTION public.open_community_voice(p_message uuid) RETURNS boolean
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
  RETURN FOUND;
END $$;