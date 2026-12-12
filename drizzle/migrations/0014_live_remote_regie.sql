CREATE TABLE public.live_control (
  room_id uuid PRIMARY KEY REFERENCES public.live_rooms(id) ON DELETE CASCADE,
  preview jsonb,
  program jsonb,
  version integer NOT NULL DEFAULT 0,
  updated_by uuid,
  updated_at timestamptz NOT NULL DEFAULT now()
);
GRANT SELECT ON public.live_control TO authenticated;
GRANT ALL ON public.live_control TO service_role;
ALTER TABLE public.live_control ENABLE ROW LEVEL SECURITY;

CREATE OR REPLACE FUNCTION public.is_live_regie(_room uuid) RETURNS boolean
LANGUAGE sql STABLE SECURITY DEFINER SET search_path = public AS $$
  SELECT EXISTS (SELECT 1 FROM live_members WHERE room_id = _room AND user_id = auth.uid() AND status = 'approved' AND role = 'regie')
$$;
REVOKE EXECUTE ON FUNCTION public.is_live_regie(uuid) FROM public, anon;
GRANT EXECUTE ON FUNCTION public.is_live_regie(uuid) TO authenticated;

CREATE POLICY "Owner or regie read control" ON public.live_control FOR SELECT TO authenticated
  USING (public.is_live_owner(room_id) OR public.is_live_regie(room_id));

CREATE OR REPLACE FUNCTION public.push_live_control(p_room uuid, p_preview jsonb, p_program jsonb) RETURNS integer
LANGUAGE plpgsql SECURITY DEFINER SET search_path = public AS $$
DECLARE v integer;
BEGIN
  IF NOT (public.is_live_owner(p_room) OR public.is_live_regie(p_room)) THEN RAISE EXCEPTION 'forbidden'; END IF;
  IF octet_length(coalesce(p_preview::text,'')) + octet_length(coalesce(p_program::text,'')) > 200000 THEN RAISE EXCEPTION 'too large'; END IF;
  INSERT INTO live_control(room_id, preview, program, version, updated_by, updated_at)
  VALUES (p_room, p_preview, p_program, 1, auth.uid(), now())
  ON CONFLICT (room_id) DO UPDATE SET preview = EXCLUDED.preview, program = EXCLUDED.program,
    version = live_control.version + 1, updated_by = auth.uid(), updated_at = now()
  RETURNING version INTO v;
  RETURN v;
END $$;

CREATE OR REPLACE FUNCTION public.set_live_regie(p_room uuid, p_user uuid, p_on boolean) RETURNS boolean
LANGUAGE plpgsql SECURITY DEFINER SET search_path = public AS $$
BEGIN
  IF NOT public.is_live_owner(p_room) THEN RAISE EXCEPTION 'forbidden'; END IF;
  UPDATE live_members SET role = CASE WHEN p_on THEN 'regie' ELSE 'viewer' END
  WHERE room_id = p_room AND user_id = p_user AND status = 'approved';
  RETURN FOUND;
END $$;

REVOKE EXECUTE ON FUNCTION public.push_live_control(uuid,jsonb,jsonb), public.set_live_regie(uuid,uuid,boolean) FROM public, anon;
GRANT EXECUTE ON FUNCTION public.push_live_control(uuid,jsonb,jsonb), public.set_live_regie(uuid,uuid,boolean) TO authenticated;