CREATE TABLE public.live_presence (session_id uuid PRIMARY KEY, room_id uuid NOT NULL REFERENCES public.live_rooms(id) ON DELETE CASCADE, user_id uuid NOT NULL, seen_at timestamptz NOT NULL DEFAULT now());
ALTER TABLE public.live_presence ENABLE ROW LEVEL SECURITY;
REVOKE ALL ON public.live_presence FROM anon, authenticated;
CREATE INDEX live_presence_room_seen ON public.live_presence(room_id, seen_at);
CREATE OR REPLACE FUNCTION public.touch_live_presence(p_room uuid, p_session uuid, p_leave boolean DEFAULT false) RETURNS boolean LANGUAGE plpgsql SECURITY DEFINER SET search_path = '' AS $$
BEGIN
 IF auth.uid() IS NULL THEN RETURN false; END IF;
 IF p_leave THEN DELETE FROM public.live_presence WHERE session_id=p_session AND user_id=auth.uid() AND room_id=p_room; RETURN true; END IF;
 IF NOT public.is_live_member(p_room) OR public.is_live_owner(p_room) THEN RETURN false; END IF;
 DELETE FROM public.live_presence WHERE room_id=p_room AND seen_at < now()-interval '45 seconds';
 INSERT INTO public.live_presence(session_id,room_id,user_id,seen_at) VALUES(p_session,p_room,auth.uid(),now()) ON CONFLICT(session_id) DO UPDATE SET seen_at=now() WHERE live_presence.user_id=auth.uid() AND live_presence.room_id=p_room;
 RETURN FOUND;
END $$;
CREATE OR REPLACE FUNCTION public.current_live_audience(p_room uuid) RETURNS TABLE(user_id uuid,display_name text,role text) LANGUAGE sql STABLE SECURITY DEFINER SET search_path='' AS $$
 SELECT m.user_id,m.display_name,m.role FROM public.live_members m JOIN public.live_rooms r ON r.id=m.room_id
 WHERE m.room_id=p_room AND r.status='live' AND m.status='approved' AND m.user_id<>r.owner_id
 AND (public.is_live_owner(p_room) OR public.is_live_member(p_room))
 AND EXISTS(SELECT 1 FROM public.live_presence p WHERE p.room_id=m.room_id AND p.user_id=m.user_id AND p.seen_at>now()-interval '30 seconds') ORDER BY m.created_at;
$$;
REVOKE ALL ON FUNCTION public.touch_live_presence(uuid,uuid,boolean),public.current_live_audience(uuid) FROM PUBLIC,anon;
GRANT EXECUTE ON FUNCTION public.touch_live_presence(uuid,uuid,boolean),public.current_live_audience(uuid) TO authenticated;