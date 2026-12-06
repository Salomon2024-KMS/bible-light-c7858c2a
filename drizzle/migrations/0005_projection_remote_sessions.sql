CREATE TABLE public.projection_sessions (
 id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
 owner_id uuid NOT NULL,
 viewer_id uuid NOT NULL UNIQUE DEFAULT gen_random_uuid(),
 code text NOT NULL UNIQUE,
 frame jsonb NOT NULL,
 revision bigint NOT NULL DEFAULT 1,
 active boolean NOT NULL DEFAULT true,
 updated_at timestamptz NOT NULL DEFAULT now(),
 expires_at timestamptz NOT NULL DEFAULT (now() + interval '12 hours')
);
GRANT SELECT ON public.projection_sessions TO authenticated;
GRANT ALL ON public.projection_sessions TO service_role;
ALTER TABLE public.projection_sessions ENABLE ROW LEVEL SECURITY;
CREATE POLICY projection_owner_read ON public.projection_sessions FOR SELECT TO authenticated USING (owner_id = auth.uid());
CREATE INDEX projection_sessions_owner ON public.projection_sessions(owner_id);

CREATE FUNCTION public.start_projection_session(p_frame jsonb) RETURNS jsonb
LANGUAGE plpgsql SECURITY DEFINER SET search_path = '' AS $$
DECLARE s public.projection_sessions; uid uuid := auth.uid(); short_code text;
BEGIN
 IF uid IS NULL THEN RAISE EXCEPTION 'Authentication required'; END IF;
 IF jsonb_typeof(p_frame) IS DISTINCT FROM 'object' OR octet_length(p_frame::text) > 64000 THEN RAISE EXCEPTION 'Invalid frame'; END IF;
 PERFORM pg_advisory_xact_lock(hashtextextended(uid::text, 0));
 UPDATE public.projection_sessions SET active = false WHERE owner_id = uid AND active;
 LOOP
  short_code := 'LGT-' || upper(substr(replace(gen_random_uuid()::text, '-', ''), 1, 6));
  BEGIN
   INSERT INTO public.projection_sessions(owner_id, code, frame) VALUES (uid, short_code, p_frame) RETURNING * INTO s;
   EXIT;
  EXCEPTION WHEN unique_violation THEN NULL;
  END;
 END LOOP;
 RETURN jsonb_build_object('id', s.id, 'viewerId', s.viewer_id, 'code', s.code, 'expiresAt', s.expires_at);
END $$;
REVOKE ALL ON FUNCTION public.start_projection_session(jsonb) FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.start_projection_session(jsonb) TO authenticated;

CREATE FUNCTION public.publish_projection_frame(p_id uuid, p_frame jsonb) RETURNS boolean
LANGUAGE plpgsql SECURITY DEFINER SET search_path = '' AS $$
BEGIN
 IF auth.uid() IS NULL THEN RAISE EXCEPTION 'Authentication required'; END IF;
 IF jsonb_typeof(p_frame) IS DISTINCT FROM 'object' OR octet_length(p_frame::text) > 64000 THEN RAISE EXCEPTION 'Invalid frame'; END IF;
 UPDATE public.projection_sessions SET frame = p_frame, updated_at = now(), revision = revision + CASE WHEN frame IS DISTINCT FROM p_frame THEN 1 ELSE 0 END
 WHERE id = p_id AND owner_id = auth.uid() AND active AND expires_at > now();
 RETURN FOUND;
END $$;
REVOKE ALL ON FUNCTION public.publish_projection_frame(uuid,jsonb) FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.publish_projection_frame(uuid,jsonb) TO authenticated;

CREATE FUNCTION public.stop_projection_session(p_id uuid) RETURNS boolean
LANGUAGE plpgsql SECURITY DEFINER SET search_path = '' AS $$
BEGIN
 UPDATE public.projection_sessions SET active = false, updated_at = now() WHERE id = p_id AND owner_id = auth.uid() AND active;
 RETURN FOUND;
END $$;
REVOKE ALL ON FUNCTION public.stop_projection_session(uuid) FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.stop_projection_session(uuid) TO authenticated;

CREATE FUNCTION public.read_projection_session(p_key text) RETURNS jsonb
LANGUAGE plpgsql STABLE SECURITY DEFINER SET search_path = '' AS $$
DECLARE s public.projection_sessions;
BEGIN
 IF length(p_key) > 50 THEN RETURN NULL; END IF;
 SELECT * INTO s FROM public.projection_sessions WHERE viewer_id::text = lower(p_key) OR code = upper(regexp_replace(p_key, '\s', '', 'g')) LIMIT 1;
 IF NOT FOUND THEN RETURN NULL; END IF;
 IF NOT s.active OR s.expires_at <= now() THEN RETURN jsonb_build_object('status', 'ended'); END IF;
 RETURN jsonb_build_object('status', 'live', 'viewerId', s.viewer_id, 'frame', s.frame, 'revision', s.revision, 'updatedAt', s.updated_at);
END $$;
REVOKE ALL ON FUNCTION public.read_projection_session(text) FROM PUBLIC;
GRANT EXECUTE ON FUNCTION public.read_projection_session(text) TO anon, authenticated;
