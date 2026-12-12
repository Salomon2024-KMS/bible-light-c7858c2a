DROP POLICY IF EXISTS "Approved members read room members" ON public.live_members;
DROP POLICY IF EXISTS "Own row or room owner reads members" ON public.live_members;
CREATE POLICY "Participants read room members" ON public.live_members FOR SELECT TO authenticated
  USING (user_id = (select auth.uid()) OR (select public.is_live_owner(room_id)) OR (status = 'approved' AND (select public.is_live_member(room_id))));

DROP POLICY IF EXISTS "Room participants read chat" ON public.live_messages;
DROP POLICY IF EXISTS "Room participants write own chat" ON public.live_messages;
CREATE POLICY "Room participants read chat" ON public.live_messages FOR SELECT TO authenticated
  USING ((select public.is_live_owner(room_id)) OR (select public.is_live_member(room_id)));
CREATE POLICY "Room participants write own chat" ON public.live_messages FOR INSERT TO authenticated
  WITH CHECK (user_id = (select auth.uid()) AND ((select public.is_live_owner(room_id)) OR (select public.is_live_member(room_id))));

UPDATE public.live_members SET display_name = split_part(display_name, '@', 1) WHERE display_name LIKE '%@%';

CREATE OR REPLACE FUNCTION public.join_live_by_code(p_code text, p_name text DEFAULT '') RETURNS uuid
LANGUAGE plpgsql SECURITY DEFINER SET search_path = public AS $$
DECLARE v_id uuid; v_name text := left(split_part(btrim(coalesce(p_name,'')), '@', 1), 80);
BEGIN
  IF auth.uid() IS NULL THEN RAISE EXCEPTION 'auth required'; END IF;
  SELECT id INTO v_id FROM live_rooms WHERE code = upper(trim(p_code)) AND status <> 'ended';
  IF v_id IS NULL THEN RETURN NULL; END IF;
  INSERT INTO live_members(room_id,user_id,status,via,display_name) VALUES (v_id, auth.uid(), 'approved', 'code', v_name)
  ON CONFLICT (room_id,user_id) DO UPDATE SET status = 'approved', via = 'code',
    display_name = CASE WHEN EXCLUDED.display_name <> '' THEN EXCLUDED.display_name ELSE live_members.display_name END;
  RETURN v_id;
END $$;
REVOKE EXECUTE ON FUNCTION public.join_live_by_code(text,text) FROM public, anon;
GRANT EXECUTE ON FUNCTION public.join_live_by_code(text,text) TO authenticated;