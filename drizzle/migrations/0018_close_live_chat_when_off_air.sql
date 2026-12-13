CREATE OR REPLACE FUNCTION public.set_live_status(p_room uuid, p_status text) RETURNS boolean LANGUAGE plpgsql SECURITY DEFINER SET search_path TO public AS $function$
DECLARE next_status text;
BEGIN
 IF p_status NOT IN ('preparing','live','ended') THEN RAISE EXCEPTION 'invalid status'; END IF;
 SELECT CASE WHEN status='live' AND p_status='preparing' THEN 'ended' ELSE p_status END INTO next_status FROM public.live_rooms WHERE id=p_room AND owner_id=auth.uid() AND status<>'ended' FOR UPDATE;
 IF NOT FOUND THEN RETURN false; END IF;
 UPDATE public.live_rooms SET status=next_status,updated_at=now() WHERE id=p_room AND owner_id=auth.uid();
 RETURN true;
END $function$;
ALTER POLICY "Room participants read chat" ON public.live_messages USING ((public.is_live_owner(room_id) OR public.is_live_member(room_id)) AND EXISTS (SELECT 1 FROM public.live_rooms r WHERE r.id=room_id AND r.status='live'));
ALTER POLICY "Room participants write own chat" ON public.live_messages WITH CHECK (user_id=auth.uid() AND (public.is_live_owner(room_id) OR public.is_live_member(room_id)) AND EXISTS (SELECT 1 FROM public.live_rooms r WHERE r.id=room_id AND r.status='live'));