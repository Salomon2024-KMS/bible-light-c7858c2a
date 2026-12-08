CREATE TABLE public.live_rooms (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  owner_id uuid NOT NULL,
  title text NOT NULL,
  code text NOT NULL UNIQUE,
  status text NOT NULL DEFAULT 'preparing' CHECK (status IN ('preparing','live','ended')),
  listed boolean NOT NULL DEFAULT true,
  created_at timestamptz NOT NULL DEFAULT now(),
  updated_at timestamptz NOT NULL DEFAULT now()
);
CREATE INDEX live_rooms_owner_idx ON public.live_rooms(owner_id);
CREATE INDEX live_rooms_status_idx ON public.live_rooms(status);

CREATE TABLE public.live_members (
  room_id uuid NOT NULL REFERENCES public.live_rooms(id) ON DELETE CASCADE,
  user_id uuid NOT NULL,
  role text NOT NULL DEFAULT 'viewer' CHECK (role IN ('viewer','regie')),
  status text NOT NULL DEFAULT 'pending' CHECK (status IN ('pending','approved','denied')),
  via text NOT NULL DEFAULT 'request' CHECK (via IN ('code','request','invite')),
  display_name text NOT NULL DEFAULT '',
  created_at timestamptz NOT NULL DEFAULT now(),
  PRIMARY KEY (room_id, user_id)
);
CREATE INDEX live_members_user_idx ON public.live_members(user_id);

GRANT SELECT ON public.live_rooms TO authenticated;
GRANT SELECT ON public.live_members TO authenticated;
GRANT ALL ON public.live_rooms TO service_role;
GRANT ALL ON public.live_members TO service_role;
ALTER TABLE public.live_rooms ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.live_members ENABLE ROW LEVEL SECURITY;

CREATE OR REPLACE FUNCTION public.is_live_owner(_room uuid) RETURNS boolean
LANGUAGE sql STABLE SECURITY DEFINER SET search_path = public AS $$
  SELECT EXISTS (SELECT 1 FROM live_rooms WHERE id = _room AND owner_id = auth.uid())
$$;
CREATE OR REPLACE FUNCTION public.is_live_member(_room uuid) RETURNS boolean
LANGUAGE sql STABLE SECURITY DEFINER SET search_path = public AS $$
  SELECT EXISTS (SELECT 1 FROM live_members WHERE room_id = _room AND user_id = auth.uid() AND status = 'approved')
$$;
REVOKE EXECUTE ON FUNCTION public.is_live_owner(uuid), public.is_live_member(uuid) FROM public, anon;
GRANT EXECUTE ON FUNCTION public.is_live_owner(uuid), public.is_live_member(uuid) TO authenticated;

CREATE POLICY "Owner or approved members read room" ON public.live_rooms FOR SELECT TO authenticated
  USING (owner_id = auth.uid() OR public.is_live_member(id));
CREATE POLICY "Own row or room owner reads members" ON public.live_members FOR SELECT TO authenticated
  USING (user_id = auth.uid() OR public.is_live_owner(room_id));

CREATE OR REPLACE FUNCTION public.create_live_room(p_title text, p_listed boolean DEFAULT true) RETURNS jsonb
LANGUAGE plpgsql SECURITY DEFINER SET search_path = public AS $$
DECLARE v_code text; v_id uuid;
BEGIN
  IF auth.uid() IS NULL THEN RAISE EXCEPTION 'auth required'; END IF;
  IF length(trim(coalesce(p_title,''))) NOT BETWEEN 1 AND 120 THEN RAISE EXCEPTION 'invalid title'; END IF;
  LOOP
    v_code := 'LGT-' || upper(substr(encode(gen_random_bytes(4),'hex'),1,6));
    EXIT WHEN NOT EXISTS (SELECT 1 FROM live_rooms WHERE code = v_code);
  END LOOP;
  INSERT INTO live_rooms(owner_id,title,code,listed) VALUES (auth.uid(), trim(p_title), v_code, coalesce(p_listed,true)) RETURNING id INTO v_id;
  RETURN jsonb_build_object('id', v_id, 'code', v_code);
END $$;

CREATE OR REPLACE FUNCTION public.set_live_status(p_room uuid, p_status text) RETURNS boolean
LANGUAGE plpgsql SECURITY DEFINER SET search_path = public AS $$
BEGIN
  IF p_status NOT IN ('preparing','live','ended') THEN RAISE EXCEPTION 'invalid status'; END IF;
  UPDATE live_rooms SET status = p_status, updated_at = now() WHERE id = p_room AND owner_id = auth.uid();
  RETURN FOUND;
END $$;

CREATE OR REPLACE FUNCTION public.join_live_by_code(p_code text, p_name text DEFAULT '') RETURNS uuid
LANGUAGE plpgsql SECURITY DEFINER SET search_path = public AS $$
DECLARE v_id uuid;
BEGIN
  IF auth.uid() IS NULL THEN RAISE EXCEPTION 'auth required'; END IF;
  SELECT id INTO v_id FROM live_rooms WHERE code = upper(trim(p_code)) AND status <> 'ended';
  IF v_id IS NULL THEN RETURN NULL; END IF;
  INSERT INTO live_members(room_id,user_id,status,via,display_name) VALUES (v_id, auth.uid(), 'approved', 'code', left(coalesce(p_name,''),80))
  ON CONFLICT (room_id,user_id) DO UPDATE SET status = 'approved', via = 'code';
  RETURN v_id;
END $$;

CREATE OR REPLACE FUNCTION public.list_open_lives() RETURNS TABLE(id uuid, title text, status text, created_at timestamptz, my_status text)
LANGUAGE sql STABLE SECURITY DEFINER SET search_path = public AS $$
  SELECT r.id, r.title, r.status, r.created_at, m.status
  FROM live_rooms r LEFT JOIN live_members m ON m.room_id = r.id AND m.user_id = auth.uid()
  WHERE r.listed AND r.status = 'live' AND r.owner_id <> auth.uid()
  ORDER BY r.created_at DESC LIMIT 50
$$;

CREATE OR REPLACE FUNCTION public.request_live_access(p_room uuid, p_name text DEFAULT '') RETURNS text
LANGUAGE plpgsql SECURITY DEFINER SET search_path = public AS $$
DECLARE v_status text;
BEGIN
  IF auth.uid() IS NULL THEN RAISE EXCEPTION 'auth required'; END IF;
  IF NOT EXISTS (SELECT 1 FROM live_rooms WHERE id = p_room AND listed AND status = 'live') THEN RAISE EXCEPTION 'not available'; END IF;
  INSERT INTO live_members(room_id,user_id,status,via,display_name) VALUES (p_room, auth.uid(), 'pending', 'request', left(coalesce(p_name,''),80))
  ON CONFLICT (room_id,user_id) DO NOTHING;
  SELECT status INTO v_status FROM live_members WHERE room_id = p_room AND user_id = auth.uid();
  RETURN v_status;
END $$;

CREATE OR REPLACE FUNCTION public.decide_live_member(p_room uuid, p_user uuid, p_status text, p_role text DEFAULT 'viewer') RETURNS boolean
LANGUAGE plpgsql SECURITY DEFINER SET search_path = public AS $$
BEGIN
  IF NOT public.is_live_owner(p_room) THEN RAISE EXCEPTION 'forbidden'; END IF;
  IF p_status NOT IN ('approved','denied') OR p_role NOT IN ('viewer','regie') THEN RAISE EXCEPTION 'invalid'; END IF;
  UPDATE live_members SET status = p_status, role = p_role WHERE room_id = p_room AND user_id = p_user;
  RETURN FOUND;
END $$;

REVOKE EXECUTE ON FUNCTION public.create_live_room(text,boolean), public.set_live_status(uuid,text), public.join_live_by_code(text,text), public.list_open_lives(), public.request_live_access(uuid,text), public.decide_live_member(uuid,uuid,text,text) FROM public, anon;
GRANT EXECUTE ON FUNCTION public.create_live_room(text,boolean), public.set_live_status(uuid,text), public.join_live_by_code(text,text), public.list_open_lives(), public.request_live_access(uuid,text), public.decide_live_member(uuid,uuid,text,text) TO authenticated;