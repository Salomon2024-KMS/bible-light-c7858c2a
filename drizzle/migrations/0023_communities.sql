CREATE TABLE public.communities (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  owner_id uuid NOT NULL,
  name text NOT NULL,
  description text NOT NULL DEFAULT '',
  avatar text,
  invite_code text NOT NULL UNIQUE,
  created_at timestamptz NOT NULL DEFAULT now()
);
CREATE INDEX communities_owner_idx ON public.communities (owner_id);

CREATE TABLE public.community_members (
  community_id uuid NOT NULL REFERENCES public.communities(id) ON DELETE CASCADE,
  user_id uuid NOT NULL,
  role text NOT NULL DEFAULT 'member' CHECK (role IN ('owner', 'moderator', 'member')),
  display_name text NOT NULL DEFAULT 'Fidèle',
  avatar_url text,
  joined_at timestamptz NOT NULL DEFAULT now(),
  PRIMARY KEY (community_id, user_id)
);
CREATE INDEX community_members_user_idx ON public.community_members (user_id, community_id);

CREATE TABLE public.community_messages (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  community_id uuid NOT NULL REFERENCES public.communities(id) ON DELETE CASCADE,
  user_id uuid NOT NULL,
  display_name text NOT NULL,
  avatar_url text,
  kind text NOT NULL DEFAULT 'text' CHECK (kind IN ('text', 'prayer', 'verse')),
  body text NOT NULL,
  ref text,
  created_at timestamptz NOT NULL DEFAULT now()
);
CREATE INDEX community_messages_feed_idx ON public.community_messages (community_id, created_at DESC);
CREATE INDEX community_messages_user_idx ON public.community_messages (user_id, created_at DESC);

CREATE TABLE public.community_sessions (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  community_id uuid NOT NULL REFERENCES public.communities(id) ON DELETE CASCADE,
  kind text NOT NULL CHECK (kind IN ('voice', 'live')),
  room_id uuid NOT NULL,
  code text NOT NULL,
  started_by uuid NOT NULL,
  started_by_name text NOT NULL DEFAULT '',
  started_at timestamptz NOT NULL DEFAULT now(),
  UNIQUE (community_id, room_id)
);
CREATE INDEX community_sessions_feed_idx ON public.community_sessions (community_id, started_at DESC);

GRANT SELECT ON public.communities, public.community_members, public.community_messages, public.community_sessions TO authenticated;
GRANT ALL ON public.communities, public.community_members, public.community_messages, public.community_sessions TO service_role;

ALTER TABLE public.communities ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.community_members ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.community_messages ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.community_sessions ENABLE ROW LEVEL SECURITY;

CREATE FUNCTION public.user_community_ids() RETURNS SETOF uuid
LANGUAGE sql STABLE SECURITY DEFINER SET search_path = public AS $$
  SELECT community_id FROM community_members WHERE user_id = auth.uid()
$$;
REVOKE EXECUTE ON FUNCTION public.user_community_ids() FROM public, anon;
GRANT EXECUTE ON FUNCTION public.user_community_ids() TO authenticated, service_role;

CREATE POLICY "Members read their communities" ON public.communities FOR SELECT TO authenticated
  USING (id IN (SELECT public.user_community_ids()));
CREATE POLICY "Members read their fellow members" ON public.community_members FOR SELECT TO authenticated
  USING (community_id IN (SELECT public.user_community_ids()));
CREATE POLICY "Members read their community messages" ON public.community_messages FOR SELECT TO authenticated
  USING (community_id IN (SELECT public.user_community_ids()));
CREATE POLICY "Members read their community sessions" ON public.community_sessions FOR SELECT TO authenticated
  USING (community_id IN (SELECT public.user_community_ids()));

-- The session a community is in right now: an open voice room with someone in it, or a broadcast on air.
CREATE FUNCTION public.community_active_session(p_community uuid) RETURNS jsonb
LANGUAGE sql STABLE SECURITY DEFINER SET search_path = public AS $$
  SELECT jsonb_build_object('id', s.id, 'kind', s.kind, 'code', s.code, 'room_id', s.room_id,
    'started_by', s.started_by, 'started_by_name', s.started_by_name, 'started_at', s.started_at,
    'people', CASE WHEN s.kind = 'voice'
      THEN (SELECT count(*) FROM call_participants p WHERE p.room_id = s.room_id AND NOT p.removed AND p.seen_at > now() - interval '20 seconds')
      ELSE 1 + (SELECT count(DISTINCT p.user_id) FROM live_presence p WHERE p.room_id = s.room_id AND p.seen_at > now() - interval '30 seconds') END)
  FROM community_sessions s
  WHERE s.community_id = p_community AND (
    (s.kind = 'voice' AND EXISTS (SELECT 1 FROM call_rooms r WHERE r.id = s.room_id AND r.status = 'open')
      AND (s.started_at > now() - interval '2 minutes'
        OR EXISTS (SELECT 1 FROM call_participants p WHERE p.room_id = s.room_id AND NOT p.removed AND p.seen_at > now() - interval '30 seconds')))
    OR (s.kind = 'live' AND EXISTS (SELECT 1 FROM live_rooms r WHERE r.id = s.room_id AND r.status = 'live')))
  ORDER BY s.started_at DESC LIMIT 1
$$;
REVOKE EXECUTE ON FUNCTION public.community_active_session(uuid) FROM public, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.community_active_session(uuid) TO service_role;

CREATE FUNCTION public.create_community(p_name text, p_description text, p_avatar text, p_user_name text, p_user_avatar text) RETURNS jsonb
LANGUAGE plpgsql SECURITY DEFINER SET search_path = public AS $$
DECLARE v_uid uuid := auth.uid(); v_name text := left(btrim(coalesce(p_name, '')), 60); v_code text; v_id uuid;
BEGIN
  IF v_uid IS NULL THEN RAISE EXCEPTION 'auth_required'; END IF;
  IF v_name = '' THEN RAISE EXCEPTION 'name_required'; END IF;
  IF (SELECT count(*) FROM communities WHERE owner_id = v_uid) >= 20 THEN RAISE EXCEPTION 'too_many'; END IF;
  LOOP
    v_code := substr(md5(gen_random_uuid()::text || clock_timestamp()::text), 1, 16);
    EXIT WHEN NOT EXISTS (SELECT 1 FROM communities WHERE invite_code = v_code);
  END LOOP;
  INSERT INTO communities (owner_id, name, description, avatar, invite_code)
  VALUES (v_uid, v_name, left(btrim(coalesce(p_description, '')), 300),
    CASE WHEN p_avatar ~ '^data:image/(jpeg|png|webp);base64,[A-Za-z0-9+/=]+$' AND length(p_avatar) <= 40000 THEN p_avatar END, v_code)
  RETURNING id INTO v_id;
  INSERT INTO community_members (community_id, user_id, role, display_name, avatar_url)
  VALUES (v_id, v_uid, 'owner', coalesce(nullif(left(btrim(coalesce(p_user_name, '')), 80), ''), 'Fidèle'),
    CASE WHEN p_user_avatar ~ '^https://' AND length(p_user_avatar) <= 500 THEN p_user_avatar END);
  RETURN jsonb_build_object('id', v_id, 'invite_code', v_code);
END $$;

-- What an invitation link shows before joining; the code itself is the permission to see it.
CREATE FUNCTION public.community_invite(p_code text) RETURNS jsonb
LANGUAGE sql STABLE SECURITY DEFINER SET search_path = public AS $$
  SELECT jsonb_build_object('name', c.name, 'description', c.description, 'avatar', c.avatar,
    'members', (SELECT count(*) FROM community_members m WHERE m.community_id = c.id),
    'joined_id', (SELECT m.community_id FROM community_members m WHERE m.community_id = c.id AND m.user_id = auth.uid()))
  FROM communities c WHERE c.invite_code = lower(btrim(coalesce(p_code, '')))
$$;

CREATE FUNCTION public.join_community(p_code text, p_name text, p_avatar text) RETURNS uuid
LANGUAGE plpgsql SECURITY DEFINER SET search_path = public AS $$
DECLARE v_uid uuid := auth.uid(); v_id uuid;
BEGIN
  IF v_uid IS NULL THEN RAISE EXCEPTION 'auth_required'; END IF;
  SELECT id INTO v_id FROM communities WHERE invite_code = lower(btrim(coalesce(p_code, '')));
  IF v_id IS NULL THEN RETURN NULL; END IF;
  INSERT INTO community_members (community_id, user_id, role, display_name, avatar_url)
  VALUES (v_id, v_uid, 'member', coalesce(nullif(left(btrim(coalesce(p_name, '')), 80), ''), 'Fidèle'),
    CASE WHEN p_avatar ~ '^https://' AND length(p_avatar) <= 500 THEN p_avatar END)
  ON CONFLICT (community_id, user_id) DO UPDATE SET display_name = EXCLUDED.display_name, avatar_url = EXCLUDED.avatar_url;
  RETURN v_id;
END $$;

CREATE FUNCTION public.leave_community(p_community uuid) RETURNS boolean
LANGUAGE plpgsql SECURITY DEFINER SET search_path = public AS $$
BEGIN
  IF auth.uid() IS NULL THEN RAISE EXCEPTION 'auth_required'; END IF;
  DELETE FROM community_members WHERE community_id = p_community AND user_id = auth.uid() AND role <> 'owner';
  RETURN FOUND;
END $$;

-- p_avatar: NULL keeps the picture, '' removes it.
CREATE FUNCTION public.update_community(p_community uuid, p_name text, p_description text, p_avatar text) RETURNS boolean
LANGUAGE plpgsql SECURITY DEFINER SET search_path = public AS $$
DECLARE v_name text := left(btrim(coalesce(p_name, '')), 60);
BEGIN
  IF auth.uid() IS NULL THEN RAISE EXCEPTION 'auth_required'; END IF;
  IF v_name = '' THEN RAISE EXCEPTION 'name_required'; END IF;
  IF NOT EXISTS (SELECT 1 FROM community_members WHERE community_id = p_community AND user_id = auth.uid() AND role IN ('owner', 'moderator')) THEN RETURN false; END IF;
  UPDATE communities SET name = v_name, description = left(btrim(coalesce(p_description, '')), 300),
    avatar = CASE WHEN p_avatar IS NULL THEN avatar
      WHEN p_avatar ~ '^data:image/(jpeg|png|webp);base64,[A-Za-z0-9+/=]+$' AND length(p_avatar) <= 40000 THEN p_avatar END
  WHERE id = p_community;
  RETURN FOUND;
END $$;

CREATE FUNCTION public.manage_community_member(p_community uuid, p_user uuid, p_action text) RETURNS boolean
LANGUAGE plpgsql SECURITY DEFINER SET search_path = public AS $$
DECLARE v_mine text; v_theirs text;
BEGIN
  IF auth.uid() IS NULL THEN RAISE EXCEPTION 'auth_required'; END IF;
  SELECT role INTO v_mine FROM community_members WHERE community_id = p_community AND user_id = auth.uid();
  SELECT role INTO v_theirs FROM community_members WHERE community_id = p_community AND user_id = p_user;
  IF v_mine IS NULL OR v_theirs IS NULL OR v_theirs = 'owner' OR p_user = auth.uid() THEN RETURN false; END IF;
  IF p_action = 'promote' AND v_mine = 'owner' THEN
    UPDATE community_members SET role = 'moderator' WHERE community_id = p_community AND user_id = p_user;
  ELSIF p_action = 'demote' AND v_mine = 'owner' THEN
    UPDATE community_members SET role = 'member' WHERE community_id = p_community AND user_id = p_user;
  ELSIF p_action = 'remove' AND (v_mine = 'owner' OR (v_mine = 'moderator' AND v_theirs = 'member')) THEN
    DELETE FROM community_members WHERE community_id = p_community AND user_id = p_user;
  ELSE
    RETURN false;
  END IF;
  RETURN true;
END $$;

CREATE FUNCTION public.post_community_message(p_community uuid, p_kind text, p_body text) RETURNS jsonb
LANGUAGE plpgsql SECURITY DEFINER SET search_path = public AS $$
DECLARE v_uid uuid := auth.uid(); v_me community_members; v_body text := left(btrim(coalesce(p_body, '')), 1000); v_row community_messages;
BEGIN
  IF v_uid IS NULL THEN RAISE EXCEPTION 'auth_required'; END IF;
  SELECT * INTO v_me FROM community_members WHERE community_id = p_community AND user_id = v_uid;
  IF NOT FOUND THEN RAISE EXCEPTION 'not_member'; END IF;
  IF p_kind NOT IN ('text', 'prayer') OR v_body = '' THEN RAISE EXCEPTION 'invalid_message'; END IF;
  IF (SELECT count(*) FROM community_messages WHERE user_id = v_uid AND created_at > now() - interval '1 minute') >= 30 THEN RAISE EXCEPTION 'too_fast'; END IF;
  INSERT INTO community_messages (community_id, user_id, display_name, avatar_url, kind, body)
  VALUES (p_community, v_uid, v_me.display_name, v_me.avatar_url, p_kind, v_body) RETURNING * INTO v_row;
  RETURN to_jsonb(v_row);
END $$;

-- The verse text always comes from the stored Bible, never from the sender.
CREATE FUNCTION public.post_community_verse(p_community uuid, p_translation text, p_book integer, p_chapter integer, p_verse integer) RETURNS jsonb
LANGUAGE plpgsql SECURITY DEFINER SET search_path = public AS $$
DECLARE v_uid uuid := auth.uid(); v_me community_members; v_text text; v_row community_messages;
BEGIN
  IF v_uid IS NULL THEN RAISE EXCEPTION 'auth_required'; END IF;
  SELECT * INTO v_me FROM community_members WHERE community_id = p_community AND user_id = v_uid;
  IF NOT FOUND THEN RAISE EXCEPTION 'not_member'; END IF;
  SELECT v.text INTO v_text FROM verses v JOIN translations t ON t.id = v.translation_id AND t.published
    WHERE v.translation_id = p_translation AND v.book = p_book AND v.chapter = p_chapter AND v.verse = p_verse;
  IF v_text IS NULL THEN RAISE EXCEPTION 'verse_missing'; END IF;
  IF (SELECT count(*) FROM community_messages WHERE user_id = v_uid AND created_at > now() - interval '1 minute') >= 30 THEN RAISE EXCEPTION 'too_fast'; END IF;
  INSERT INTO community_messages (community_id, user_id, display_name, avatar_url, kind, body, ref)
  VALUES (p_community, v_uid, v_me.display_name, v_me.avatar_url, 'verse', v_text, p_book || '.' || p_chapter || '.' || p_verse || '.' || p_translation)
  RETURNING * INTO v_row;
  RETURN to_jsonb(v_row);
END $$;

-- Links a room the moderator has just opened to the community, so members see it and are called.
CREATE FUNCTION public.start_community_session(p_community uuid, p_kind text, p_room uuid) RETURNS jsonb
LANGUAGE plpgsql SECURITY DEFINER SET search_path = public AS $$
DECLARE v_uid uuid := auth.uid(); v_me community_members; v_code text; v_id uuid;
BEGIN
  IF v_uid IS NULL THEN RAISE EXCEPTION 'auth_required'; END IF;
  SELECT * INTO v_me FROM community_members WHERE community_id = p_community AND user_id = v_uid;
  IF NOT FOUND OR v_me.role NOT IN ('owner', 'moderator') THEN RAISE EXCEPTION 'not_moderator'; END IF;
  IF p_kind = 'voice' THEN
    SELECT code INTO v_code FROM call_rooms WHERE id = p_room AND owner_id = v_uid AND status = 'open';
  ELSIF p_kind = 'live' THEN
    SELECT code INTO v_code FROM live_rooms WHERE id = p_room AND owner_id = v_uid AND status <> 'ended';
  END IF;
  IF v_code IS NULL THEN RAISE EXCEPTION 'room_missing'; END IF;
  INSERT INTO community_sessions (community_id, kind, room_id, code, started_by, started_by_name)
  VALUES (p_community, p_kind, p_room, v_code, v_uid, v_me.display_name)
  ON CONFLICT (community_id, room_id) DO UPDATE SET started_at = now()
  RETURNING id INTO v_id;
  RETURN jsonb_build_object('id', v_id, 'code', v_code);
END $$;

-- One refresh of a community screen: header, running session and the messages since p_after.
CREATE FUNCTION public.community_sync(p_community uuid, p_after timestamptz) RETURNS jsonb
LANGUAGE plpgsql SECURITY DEFINER SET search_path = public AS $$
DECLARE v_uid uuid := auth.uid(); v_role text; v_c communities; v_msgs jsonb;
BEGIN
  IF v_uid IS NULL THEN RAISE EXCEPTION 'auth_required'; END IF;
  SELECT role INTO v_role FROM community_members WHERE community_id = p_community AND user_id = v_uid;
  IF NOT FOUND THEN RETURN NULL; END IF;
  SELECT * INTO v_c FROM communities WHERE id = p_community;
  IF p_after IS NULL THEN
    SELECT coalesce(jsonb_agg(to_jsonb(m) ORDER BY m.created_at, m.id), '[]'::jsonb) INTO v_msgs
    FROM (SELECT id, user_id, display_name, avatar_url, kind, body, ref, created_at FROM community_messages
          WHERE community_id = p_community ORDER BY created_at DESC LIMIT 100) m;
  ELSE
    SELECT coalesce(jsonb_agg(to_jsonb(m) ORDER BY m.created_at, m.id), '[]'::jsonb) INTO v_msgs
    FROM (SELECT id, user_id, display_name, avatar_url, kind, body, ref, created_at FROM community_messages
          WHERE community_id = p_community AND created_at > p_after ORDER BY created_at LIMIT 200) m;
  END IF;
  RETURN jsonb_build_object(
    'community', jsonb_build_object('id', v_c.id, 'name', v_c.name, 'description', v_c.description, 'invite_code', v_c.invite_code, 'owner_id', v_c.owner_id)
      || CASE WHEN p_after IS NULL THEN jsonb_build_object('avatar', v_c.avatar) ELSE '{}'::jsonb END,
    'role', v_role,
    'members', (SELECT count(*) FROM community_members WHERE community_id = p_community),
    'session', community_active_session(p_community),
    'messages', v_msgs);
END $$;

CREATE FUNCTION public.my_communities() RETURNS jsonb
LANGUAGE sql STABLE SECURITY DEFINER SET search_path = public AS $$
  SELECT coalesce(jsonb_agg(q.item ORDER BY q.sort_at DESC), '[]'::jsonb) FROM (
    SELECT jsonb_build_object('id', c.id, 'name', c.name, 'avatar', c.avatar, 'role', m.role,
        'members', (SELECT count(*) FROM community_members x WHERE x.community_id = c.id),
        'session', community_active_session(c.id),
        'last', (SELECT jsonb_build_object('kind', l.kind, 'body', left(l.body, 120), 'display_name', l.display_name, 'created_at', l.created_at)
                 FROM community_messages l WHERE l.community_id = c.id ORDER BY l.created_at DESC LIMIT 1)) AS item,
      coalesce((SELECT max(l.created_at) FROM community_messages l WHERE l.community_id = c.id), c.created_at) AS sort_at
    FROM communities c JOIN community_members m ON m.community_id = c.id
    WHERE m.user_id = auth.uid()) q
$$;

-- Sessions other people have started in my communities: what makes the phone ring.
CREATE FUNCTION public.community_incoming() RETURNS jsonb
LANGUAGE sql STABLE SECURITY DEFINER SET search_path = public AS $$
  SELECT coalesce(jsonb_agg(jsonb_build_object('community_id', q.id, 'name', q.name, 'avatar', q.avatar, 'session', q.sess)), '[]'::jsonb) FROM (
    SELECT c.id, c.name, c.avatar, community_active_session(c.id) AS sess
    FROM communities c JOIN community_members m ON m.community_id = c.id
    WHERE m.user_id = auth.uid()) q
  WHERE q.sess IS NOT NULL AND (q.sess->>'started_by')::uuid <> auth.uid()
$$;

REVOKE EXECUTE ON FUNCTION public.create_community(text, text, text, text, text), public.join_community(text, text, text),
  public.leave_community(uuid), public.update_community(uuid, text, text, text), public.manage_community_member(uuid, uuid, text),
  public.post_community_message(uuid, text, text), public.post_community_verse(uuid, text, integer, integer, integer),
  public.start_community_session(uuid, text, uuid), public.community_sync(uuid, timestamptz), public.my_communities(),
  public.community_incoming() FROM public, anon;
GRANT EXECUTE ON FUNCTION public.create_community(text, text, text, text, text), public.join_community(text, text, text),
  public.leave_community(uuid), public.update_community(uuid, text, text, text), public.manage_community_member(uuid, uuid, text),
  public.post_community_message(uuid, text, text), public.post_community_verse(uuid, text, integer, integer, integer),
  public.start_community_session(uuid, text, uuid), public.community_sync(uuid, timestamptz), public.my_communities(),
  public.community_incoming() TO authenticated, service_role;
REVOKE EXECUTE ON FUNCTION public.community_invite(text) FROM public;
GRANT EXECUTE ON FUNCTION public.community_invite(text) TO anon, authenticated, service_role;