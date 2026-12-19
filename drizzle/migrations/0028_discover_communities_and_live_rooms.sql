CREATE OR REPLACE FUNCTION public.discover_communities(p_query text DEFAULT '', p_after uuid DEFAULT NULL)
RETURNS TABLE(id uuid, name text, description text, avatar text, invite_code text, members bigint, on_air boolean)
LANGUAGE sql STABLE SECURITY DEFINER SET search_path = public AS $$
 SELECT c.id,c.name,c.description,c.avatar,c.invite_code,
 (SELECT count(*) FROM community_members m WHERE m.community_id=c.id),
 EXISTS(SELECT 1 FROM community_sessions s JOIN live_rooms r ON r.id=s.room_id WHERE s.community_id=c.id AND s.kind='live' AND r.status='live')
 FROM communities c WHERE auth.uid() IS NOT NULL AND (p_after IS NULL OR c.id > p_after)
 AND (btrim(coalesce(p_query,''))='' OR strpos(lower(c.name || ' ' || coalesce(c.description,'')),lower(left(btrim(p_query),120)))>0)
 ORDER BY c.id LIMIT 20;
$$;
REVOKE ALL ON FUNCTION public.discover_communities(text,uuid) FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.discover_communities(text,uuid) TO authenticated;
CREATE OR REPLACE FUNCTION public.discover_live_rooms(p_query text DEFAULT '', p_after uuid DEFAULT NULL)
RETURNS TABLE(id uuid, title text, code text, community_name text)
LANGUAGE sql STABLE SECURITY DEFINER SET search_path = public AS $$
 SELECT r.id,r.title,r.code, coalesce((SELECT c.name FROM community_sessions s JOIN communities c ON c.id=s.community_id WHERE s.room_id=r.id AND s.kind='live' ORDER BY s.id LIMIT 1),'')
 FROM live_rooms r WHERE auth.uid() IS NOT NULL AND r.listed AND r.status='live'
 AND (p_after IS NULL OR r.id>p_after)
 AND NOT EXISTS(SELECT 1 FROM live_members m WHERE m.room_id=r.id AND m.user_id=auth.uid() AND m.status='denied')
 AND (btrim(coalesce(p_query,''))='' OR strpos(lower(r.title),lower(left(btrim(p_query),120)))>0
 OR EXISTS(SELECT 1 FROM community_sessions s JOIN communities c ON c.id=s.community_id WHERE s.room_id=r.id AND strpos(lower(c.name),lower(left(btrim(p_query),120)))>0))
 ORDER BY r.id LIMIT 20;
$$;
REVOKE ALL ON FUNCTION public.discover_live_rooms(text,uuid) FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.discover_live_rooms(text,uuid) TO authenticated;