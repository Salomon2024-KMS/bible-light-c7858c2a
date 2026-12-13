ALTER TABLE public.live_rooms ADD COLUMN standby jsonb;
CREATE OR REPLACE FUNCTION public.save_live_standby(p_room uuid, p_standby jsonb) RETURNS boolean LANGUAGE plpgsql SECURITY DEFINER SET search_path = public AS $$
BEGIN
 IF auth.uid() IS NULL OR NOT public.is_live_owner(p_room) THEN RAISE EXCEPTION 'forbidden'; END IF;
 IF jsonb_typeof(p_standby) IS DISTINCT FROM 'object' OR jsonb_typeof(p_standby->'scene') IS DISTINCT FROM 'object' OR jsonb_typeof(p_standby->'scene'->'settings') IS DISTINCT FROM 'object' OR octet_length(p_standby::text)>64000 OR length(coalesce(p_standby->'scene'->>'text',''))>600 THEN RAISE EXCEPTION 'invalid visual'; END IF;
 IF coalesce(p_standby->>'imagePath','') <> '' AND split_part(p_standby->>'imagePath','/',1) <> auth.uid()::text THEN RAISE EXCEPTION 'forbidden image'; END IF;
 IF coalesce(p_standby->'scene'->'settings'->>'bgUrl','') ~ '^(data:|blob:)' THEN RAISE EXCEPTION 'image must use storage'; END IF;
 UPDATE public.live_rooms SET standby=p_standby, updated_at=now() WHERE id=p_room AND owner_id=auth.uid();
 RETURN FOUND;
END $$;
REVOKE ALL ON FUNCTION public.save_live_standby(uuid,jsonb) FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.save_live_standby(uuid,jsonb) TO authenticated;
CREATE POLICY "Owners read live visuals" ON storage.objects FOR SELECT TO authenticated USING (bucket_id='live-visuals' AND (storage.foldername(name))[1]=(SELECT auth.uid())::text);
CREATE POLICY "Owners upload live visuals" ON storage.objects FOR INSERT TO authenticated WITH CHECK (bucket_id='live-visuals' AND (storage.foldername(name))[1]=(SELECT auth.uid())::text);
CREATE POLICY "Owners delete live visuals" ON storage.objects FOR DELETE TO authenticated USING (bucket_id='live-visuals' AND (storage.foldername(name))[1]=(SELECT auth.uid())::text);