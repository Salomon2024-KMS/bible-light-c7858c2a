CREATE OR REPLACE FUNCTION public.rename_live_room(p_room uuid, p_title text)
RETURNS boolean LANGUAGE plpgsql SECURITY DEFINER SET search_path TO 'public' AS $$
DECLARE v_title text := left(btrim(coalesce(p_title,'')), 80);
BEGIN
  IF auth.uid() IS NULL THEN RAISE EXCEPTION 'auth required'; END IF;
  IF v_title = '' THEN RETURN false; END IF;
  UPDATE live_rooms SET title = v_title, updated_at = now() WHERE id = p_room AND owner_id = auth.uid();
  RETURN FOUND;
END $$;
REVOKE ALL ON FUNCTION public.rename_live_room(uuid, text) FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.rename_live_room(uuid, text) TO authenticated;