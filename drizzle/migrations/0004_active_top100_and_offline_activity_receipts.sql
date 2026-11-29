DO $migration$ DECLARE definition text; BEGIN SELECT pg_get_functiondef(oid) INTO definition FROM pg_proc WHERE proname='community_stats_summary' AND pronamespace='public'::regnamespace; IF definition IS NULL THEN RAISE EXCEPTION 'Missing summary function'; END IF; EXECUTE replace(definition, 'LIMIT 30', 'LIMIT 100'); END $migration$;
CREATE TABLE public.activity_sync_receipts (user_id uuid NOT NULL, event_id uuid NOT NULL, day date NOT NULL, created_at timestamptz NOT NULL DEFAULT now(), PRIMARY KEY(user_id,event_id));
GRANT SELECT ON public.activity_sync_receipts TO authenticated;
GRANT ALL ON public.activity_sync_receipts TO service_role;
ALTER TABLE public.activity_sync_receipts ENABLE ROW LEVEL SECURITY;
CREATE POLICY "Users read own sync receipts" ON public.activity_sync_receipts FOR SELECT TO authenticated USING (user_id=auth.uid());
CREATE OR REPLACE FUNCTION public.sync_activity_event(event jsonb) RETURNS boolean LANGUAGE plpgsql SECURITY DEFINER SET search_path=pg_catalog,public AS $fn$
DECLARE uid uuid:=auth.uid(); eid uuid; d date; k text; n int; b int; c int; track text; row_id uuid; old_n int; total_n int; rows_n int; allowed int;
BEGIN
 IF uid IS NULL THEN RAISE EXCEPTION 'Authentication required'; END IF;
 eid:=(event->>'id')::uuid; d:=(event->>'day')::date; k:=event->>'kind';
 IF eid IS NULL OR d IS NULL OR d > (now() AT TIME ZONE 'UTC')::date OR d < (now() AT TIME ZONE 'UTC')::date-365 OR k IS NULL OR k NOT IN ('reading','meditation','commentary','dictionary') THEN RAISE EXCEPTION 'Invalid activity'; END IF;
 PERFORM pg_advisory_xact_lock(hashtextextended(uid::text||d::text,0));
 IF EXISTS(SELECT 1 FROM public.activity_sync_receipts WHERE user_id=uid AND event_id=eid) THEN RETURN true; END IF;
 IF k='reading' THEN
   n:=(event->>'seconds')::int; b:=(event->>'book')::int; c:=(event->>'chapter')::int;
   IF n IS NULL OR n NOT BETWEEN 1 AND 600 OR b IS NULL OR b NOT BETWEEN 1 AND 66 OR c IS NULL OR c NOT BETWEEN 1 AND 150 THEN RAISE EXCEPTION 'Invalid reading'; END IF;
   SELECT coalesce(sum(seconds),0), count(*) INTO total_n,rows_n FROM public.reading_log WHERE user_id=uid AND day=d;
   SELECT id,seconds INTO row_id,old_n FROM public.reading_log WHERE user_id=uid AND day=d AND book=b AND chapter=c ORDER BY id LIMIT 1;
   allowed:=greatest(0,least(n,14400-total_n,1800-coalesce(old_n,0)));
   IF row_id IS NOT NULL AND allowed>0 THEN UPDATE public.reading_log SET seconds=seconds+allowed WHERE id=row_id AND user_id=uid;
   ELSIF row_id IS NULL AND rows_n<60 AND allowed>0 THEN INSERT INTO public.reading_log(user_id,day,book,chapter,seconds) VALUES(uid,d,b,c,allowed); END IF;
 ELSIF k='meditation' THEN
   n:=(event->>'seconds')::int; track:=event->>'trackId';
   IF n IS NULL OR n NOT BETWEEN 1 AND 600 OR track IS NULL OR length(track) NOT BETWEEN 1 AND 100 THEN RAISE EXCEPTION 'Invalid listening'; END IF;
   SELECT coalesce(sum(seconds),0) INTO total_n FROM public.meditation_log WHERE user_id=uid AND day=d;
   allowed:=greatest(0,least(n,86400-total_n));
   SELECT id INTO row_id FROM public.meditation_log WHERE user_id=uid AND day=d AND track_id=track ORDER BY id LIMIT 1;
   IF row_id IS NOT NULL AND allowed>0 THEN UPDATE public.meditation_log SET seconds=seconds+allowed WHERE id=row_id AND user_id=uid;
   ELSIF allowed>0 THEN INSERT INTO public.meditation_log(user_id,day,track_id,seconds) VALUES(uid,d,track,allowed); END IF;
 ELSE
   n:=(event->>'delta')::int;
   IF n IS NULL OR n NOT BETWEEN 1 AND 20 THEN RAISE EXCEPTION 'Invalid consultation'; END IF;
   INSERT INTO public.study_activity_log(user_id,day,kind,count) VALUES(uid,d,k,n) ON CONFLICT(user_id,day,kind) DO UPDATE SET count=least(500,public.study_activity_log.count+excluded.count),updated_at=now();
 END IF;
 INSERT INTO public.activity_sync_receipts(user_id,event_id,day) VALUES(uid,eid,d);
 RETURN true;
END $fn$;
REVOKE ALL ON FUNCTION public.sync_activity_event(jsonb) FROM PUBLIC,anon;
GRANT EXECUTE ON FUNCTION public.sync_activity_event(jsonb) TO authenticated;
CREATE INDEX IF NOT EXISTS reading_log_user_day_idx ON public.reading_log(user_id,day);
CREATE INDEX IF NOT EXISTS meditation_log_user_day_idx ON public.meditation_log(user_id,day);