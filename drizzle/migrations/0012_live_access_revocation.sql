CREATE OR REPLACE FUNCTION public.decide_live_member(p_room uuid, p_user uuid, p_status text, p_role text DEFAULT 'viewer') RETURNS boolean
LANGUAGE plpgsql SECURITY DEFINER SET search_path = public AS $$
BEGIN
  IF NOT public.is_live_owner(p_room) THEN RAISE EXCEPTION 'forbidden'; END IF;
  IF p_status NOT IN ('approved','denied') OR p_role NOT IN ('viewer','regie') THEN RAISE EXCEPTION 'invalid'; END IF;
  UPDATE live_members SET status = p_status, role = p_role WHERE room_id = p_room AND user_id = p_user;
  IF p_status = 'denied' THEN
    DELETE FROM live_video_peers WHERE room_id = p_room AND viewer_id = p_user;
  END IF;
  RETURN FOUND;
END $$;

CREATE OR REPLACE FUNCTION public.join_live_by_code(p_code text, p_name text DEFAULT '') RETURNS uuid
LANGUAGE plpgsql SECURITY DEFINER SET search_path = public AS $$
DECLARE v_id uuid; v_name text := left(split_part(btrim(coalesce(p_name,'')), '@', 1), 80); v_status text;
BEGIN
  IF auth.uid() IS NULL THEN RAISE EXCEPTION 'auth required'; END IF;
  SELECT id INTO v_id FROM live_rooms WHERE code = upper(trim(p_code)) AND status <> 'ended';
  IF v_id IS NULL THEN RETURN NULL; END IF;
  SELECT status INTO v_status FROM live_members WHERE room_id = v_id AND user_id = auth.uid();
  IF v_status = 'denied' THEN RETURN NULL; END IF;
  INSERT INTO live_members(room_id,user_id,status,via,display_name) VALUES (v_id, auth.uid(), 'approved', 'code', v_name)
  ON CONFLICT (room_id,user_id) DO UPDATE SET status = 'approved', via = 'code',
    display_name = CASE WHEN EXCLUDED.display_name <> '' THEN EXCLUDED.display_name ELSE live_members.display_name END
  WHERE live_members.status <> 'denied';
  RETURN v_id;
END $$;
REVOKE EXECUTE ON FUNCTION public.join_live_by_code(text,text) FROM public, anon;
GRANT EXECUTE ON FUNCTION public.join_live_by_code(text,text) TO authenticated;
REVOKE EXECUTE ON FUNCTION public.decide_live_member(uuid,uuid,text,text) FROM public, anon;
GRANT EXECUTE ON FUNCTION public.decide_live_member(uuid,uuid,text,text) TO authenticated;

DELETE FROM public.live_video_peers p WHERE NOT EXISTS (
  SELECT 1 FROM public.live_members m WHERE m.room_id = p.room_id AND m.user_id = p.viewer_id AND m.status = 'approved');

DROP POLICY IF EXISTS "Video participants read their connection" ON public.live_video_peers;
CREATE POLICY "Video participants read their connection" ON public.live_video_peers FOR SELECT TO authenticated USING (
 ((viewer_id = (select auth.uid()) AND public.is_live_member(room_id)) OR public.is_live_owner(room_id))
 AND EXISTS (SELECT 1 FROM public.live_rooms r WHERE r.id = room_id AND r.status <> 'ended')
);