CREATE OR REPLACE FUNCTION public.community_stats_summary(period text DEFAULT 'week')
RETURNS jsonb
LANGUAGE plpgsql
STABLE
SECURITY DEFINER
SET search_path = pg_catalog, public
AS $$
DECLARE
  since_day date;
  result jsonb;
BEGIN
  IF period IS NULL OR period NOT IN ('day', 'week', 'month', 'year') THEN
    RAISE EXCEPTION 'Invalid period' USING ERRCODE = '22023';
  END IF;
  since_day := (current_timestamp AT TIME ZONE 'UTC')::date -
    CASE period WHEN 'day' THEN 0 WHEN 'week' THEN 6 WHEN 'month' THEN 29 ELSE 364 END;
  WITH
  reads AS MATERIALIZED (
    SELECT user_id, seconds FROM public.reading_log WHERE day >= since_day LIMIT 50000
  ),
  meds AS MATERIALIZED (
    SELECT user_id, track_id, seconds FROM public.meditation_log WHERE day >= since_day LIMIT 50000
  ),
  quiz_rows AS MATERIALIZED (
    SELECT user_id, data FROM public.quiz_progress
    WHERE (updated_at AT TIME ZONE 'UTC')::date >= since_day LIMIT 5000
  ),
  quiz_values AS (
    SELECT q.user_id, CASE WHEN jsonb_typeof(e.value) = 'number' THEN e.value::text::numeric ELSE NULL END AS score
    FROM quiz_rows q
    CROSS JOIN LATERAL jsonb_each(CASE WHEN jsonb_typeof(q.data) = 'object' THEN q.data ELSE '{}'::jsonb END) e
    WHERE e.key ~ '^([0-9]|1[0-4])-[0-4]$'
  ),
  quizzes AS (
    SELECT user_id, sum(score) AS score, count(*) FILTER (WHERE score >= 5) AS levels
    FROM quiz_values WHERE score BETWEEN 0 AND 6 AND score = trunc(score) GROUP BY user_id
  ),
  readers AS (
    SELECT user_id, sum(least(seconds, 1800)) AS seconds,
      count(*) FILTER (WHERE seconds >= 30) AS chapters FROM reads GROUP BY user_id
  ),
  tracks AS (
    SELECT track_id, sum(seconds) AS seconds FROM meds GROUP BY track_id ORDER BY sum(seconds) DESC, track_id LIMIT 3
  ),
  points AS (
    SELECT user_id, round(seconds / 60.0) + chapters * 2 AS points FROM readers
    UNION ALL SELECT user_id, score FROM quizzes
  ),
  leaders AS (
    SELECT user_id, sum(points) AS points FROM points GROUP BY user_id ORDER BY sum(points) DESC, user_id LIMIT 10
  ),
  quiz_leaders AS (
    SELECT * FROM quizzes WHERE score > 0 ORDER BY score DESC, user_id LIMIT 10
  )
  SELECT jsonb_build_object(
    'reading', jsonb_build_object(
      'chapters', (SELECT count(*) FROM reads),
      'minutes', (SELECT round(coalesce(sum(seconds), 0) / 60.0) FROM reads),
      'readers', (SELECT count(*) FROM readers)),
    'meditation', jsonb_build_object(
      'minutes', (SELECT round(coalesce(sum(seconds), 0) / 60.0) FROM meds),
      'listeners', (SELECT count(DISTINCT user_id) FROM meds),
      'topTracks', coalesce((SELECT jsonb_agg(jsonb_build_object('id', track_id, 'minutes', round(seconds / 60.0)) ORDER BY seconds DESC, track_id) FROM tracks), '[]'::jsonb)),
    'quiz', coalesce((SELECT jsonb_agg(jsonb_build_object(
      'name', '#' || upper(left(replace(user_id::text, '-', ''), 6)), 'score', score, 'levels', levels) ORDER BY score DESC, user_id) FROM quiz_leaders), '[]'::jsonb),
    'top', coalesce((SELECT jsonb_agg(jsonb_build_object(
      'name', '#' || upper(left(replace(user_id::text, '-', ''), 6)), 'points', points) ORDER BY points DESC, user_id) FROM leaders), '[]'::jsonb)
  ) INTO result;
  RETURN result;
END;
$$;
REVOKE ALL ON FUNCTION public.community_stats_summary(text) FROM PUBLIC;
GRANT EXECUTE ON FUNCTION public.community_stats_summary(text) TO anon, authenticated, service_role;
COMMENT ON FUNCTION public.community_stats_summary(text) IS 'Public anonymous community aggregates only. Never return private activity rows or full user identifiers; direct activity tables remain protected by owner RLS.';