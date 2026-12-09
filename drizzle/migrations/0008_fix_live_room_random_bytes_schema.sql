CREATE OR REPLACE FUNCTION public.create_live_room(p_title text, p_listed boolean DEFAULT true) RETURNS jsonb
LANGUAGE plpgsql SECURITY DEFINER SET search_path = public AS $$
DECLARE v_code text; v_id uuid;
BEGIN
  IF auth.uid() IS NULL THEN RAISE EXCEPTION 'auth required'; END IF;
  IF length(trim(coalesce(p_title,''))) NOT BETWEEN 1 AND 120 THEN RAISE EXCEPTION 'invalid title'; END IF;
  LOOP
    v_code := 'LGT-' || upper(substr(encode(extensions.gen_random_bytes(4),'hex'),1,6));
    EXIT WHEN NOT EXISTS (SELECT 1 FROM live_rooms WHERE code = v_code);
  END LOOP;
  INSERT INTO live_rooms(owner_id,title,code,listed) VALUES (auth.uid(), trim(p_title), v_code, coalesce(p_listed,true)) RETURNING id INTO v_id;
  RETURN jsonb_build_object('id', v_id, 'code', v_code);
END $$;

REVOKE EXECUTE ON FUNCTION public.create_live_room(text,boolean) FROM public, anon;
GRANT EXECUTE ON FUNCTION public.create_live_room(text,boolean) TO authenticated;