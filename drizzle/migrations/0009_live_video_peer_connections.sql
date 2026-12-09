CREATE TABLE public.live_video_peers (
 id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
 room_id uuid NOT NULL REFERENCES public.live_rooms(id) ON DELETE CASCADE,
 viewer_id uuid NOT NULL,
 offer jsonb,
 answer jsonb,
 created_at timestamptz NOT NULL DEFAULT now()
);
GRANT SELECT ON public.live_video_peers TO authenticated;
GRANT ALL ON public.live_video_peers TO service_role;
ALTER TABLE public.live_video_peers ENABLE ROW LEVEL SECURITY;
CREATE INDEX live_video_peers_room_created_idx ON public.live_video_peers(room_id, created_at DESC);
CREATE INDEX live_video_peers_viewer_idx ON public.live_video_peers(viewer_id);
CREATE POLICY "Video participants read their connection" ON public.live_video_peers FOR SELECT TO authenticated USING (
 (viewer_id = (select auth.uid()) OR public.is_live_owner(room_id))
 AND EXISTS (SELECT 1 FROM public.live_rooms r WHERE r.id = room_id AND r.status <> 'ended')
);
CREATE OR REPLACE FUNCTION public.begin_live_video(p_room uuid) RETURNS uuid
LANGUAGE plpgsql SECURITY DEFINER SET search_path = public AS $$
DECLARE v_id uuid;
BEGIN
 IF auth.uid() IS NULL OR NOT public.is_live_member(p_room) THEN RAISE EXCEPTION 'forbidden'; END IF;
 IF NOT EXISTS (SELECT 1 FROM public.live_rooms WHERE id = p_room AND status <> 'ended' AND owner_id <> auth.uid()) THEN RAISE EXCEPTION 'not available'; END IF;
 DELETE FROM public.live_video_peers WHERE room_id = p_room AND viewer_id = auth.uid();
 INSERT INTO public.live_video_peers(room_id,viewer_id) VALUES(p_room,auth.uid()) RETURNING id INTO v_id;
 RETURN v_id;
END $$;
CREATE OR REPLACE FUNCTION public.write_live_video(p_peer uuid, p_description jsonb) RETURNS boolean
LANGUAGE plpgsql SECURITY DEFINER SET search_path = public AS $$
DECLARE v_peer public.live_video_peers; v_owner uuid;
BEGIN
 SELECT p.* INTO v_peer FROM public.live_video_peers p JOIN public.live_rooms r ON r.id=p.room_id WHERE p.id=p_peer AND r.status <> 'ended';
 IF NOT FOUND OR auth.uid() IS NULL THEN RAISE EXCEPTION 'not available'; END IF;
 SELECT owner_id INTO v_owner FROM public.live_rooms WHERE id=v_peer.room_id;
 IF NOT public.is_live_member(v_peer.room_id) AND auth.uid() <> v_owner THEN RAISE EXCEPTION 'forbidden'; END IF;
 IF NOT EXISTS (SELECT 1 FROM public.live_members WHERE room_id=v_peer.room_id AND user_id=v_peer.viewer_id AND status='approved') THEN RAISE EXCEPTION 'forbidden'; END IF;
 IF jsonb_typeof(p_description) <> 'object' OR coalesce(length(p_description->>'sdp'),0) NOT BETWEEN 1 AND 65536 THEN RAISE EXCEPTION 'invalid description'; END IF;
 IF auth.uid() = v_owner AND p_description->>'type' = 'offer' AND v_peer.offer IS NULL THEN
  UPDATE public.live_video_peers SET offer=p_description WHERE id=p_peer;
 ELSIF auth.uid() = v_peer.viewer_id AND p_description->>'type' = 'answer' AND v_peer.offer IS NOT NULL AND v_peer.answer IS NULL THEN
  UPDATE public.live_video_peers SET answer=p_description WHERE id=p_peer;
 ELSE RAISE EXCEPTION 'forbidden'; END IF;
 RETURN true;
END $$;
CREATE OR REPLACE FUNCTION public.close_live_video(p_peer uuid) RETURNS boolean
LANGUAGE plpgsql SECURITY DEFINER SET search_path = public AS $$
BEGIN
 DELETE FROM public.live_video_peers WHERE id=p_peer AND (viewer_id=auth.uid() OR public.is_live_owner(room_id));
 RETURN FOUND;
END $$;
REVOKE EXECUTE ON FUNCTION public.begin_live_video(uuid), public.write_live_video(uuid,jsonb), public.close_live_video(uuid) FROM public,anon;
GRANT EXECUTE ON FUNCTION public.begin_live_video(uuid), public.write_live_video(uuid,jsonb), public.close_live_video(uuid) TO authenticated;