CREATE TABLE IF NOT EXISTS public.study_activity_log (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id uuid NOT NULL,
  day date NOT NULL DEFAULT (current_timestamp AT TIME ZONE 'UTC')::date,
  kind text NOT NULL CHECK (kind IN ('commentary', 'dictionary')),
  count integer NOT NULL DEFAULT 1 CHECK (count > 0 AND count <= 10000),
  updated_at timestamptz NOT NULL DEFAULT now(),
  UNIQUE (user_id, day, kind)
);

CREATE INDEX IF NOT EXISTS study_activity_log_day_kind_idx
  ON public.study_activity_log (day, kind);

GRANT SELECT, INSERT, UPDATE ON public.study_activity_log TO authenticated;
GRANT ALL ON public.study_activity_log TO service_role;

ALTER TABLE public.study_activity_log ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "Users read own study activity" ON public.study_activity_log;
CREATE POLICY "Users read own study activity"
  ON public.study_activity_log
  FOR SELECT
  TO authenticated
  USING (auth.uid() = user_id);

DROP POLICY IF EXISTS "Users insert own study activity" ON public.study_activity_log;
CREATE POLICY "Users insert own study activity"
  ON public.study_activity_log
  FOR INSERT
  TO authenticated
  WITH CHECK (auth.uid() = user_id);

DROP POLICY IF EXISTS "Users update own study activity" ON public.study_activity_log;
CREATE POLICY "Users update own study activity"
  ON public.study_activity_log
  FOR UPDATE
  TO authenticated
  USING (auth.uid() = user_id)
  WITH CHECK (auth.uid() = user_id);

CREATE OR REPLACE FUNCTION public.community_stats_summary(period text DEFAULT 'week'::text)
 RETURNS jsonb
 LANGUAGE plpgsql
 STABLE SECURITY DEFINER
 SET search_path TO 'pg_catalog', 'public'
AS $function$
DECLARE
  since_day date;
  result jsonb;
BEGIN
  IF period IS NULL OR period NOT IN ('day', 'week', 'month', 'quarter', 'semester', 'year') THEN
    RAISE EXCEPTION 'Invalid period' USING ERRCODE = '22023';
  END IF;
  since_day := (current_timestamp AT TIME ZONE 'UTC')::date -
    CASE period
      WHEN 'day' THEN 0
      WHEN 'week' THEN 6
      WHEN 'month' THEN 29
      WHEN 'quarter' THEN 89
      WHEN 'semester' THEN 179
      ELSE 364
    END;
  WITH
  reads AS MATERIALIZED (
    SELECT user_id, book, chapter, seconds
    FROM public.reading_log
    WHERE day >= since_day
    LIMIT 100000
  ),
  meds AS MATERIALIZED (
    SELECT user_id, track_id, seconds
    FROM public.meditation_log
    WHERE day >= since_day
    LIMIT 100000
  ),
  hls AS MATERIALIZED (
    SELECT user_id
    FROM public.highlights
    WHERE (created_at AT TIME ZONE 'UTC')::date >= since_day
    LIMIT 100000
  ),
  acts AS MATERIALIZED (
    SELECT user_id, kind, count
    FROM public.study_activity_log
    WHERE day >= since_day
    LIMIT 100000
  ),
  quiz_rows AS MATERIALIZED (
    SELECT user_id, data
    FROM public.quiz_progress
    WHERE (updated_at AT TIME ZONE 'UTC')::date >= since_day
    LIMIT 10000
  ),
  quiz_values AS (
    SELECT q.user_id,
      CASE WHEN jsonb_typeof(e.value) = 'number' THEN e.value::text::numeric ELSE NULL END AS score
    FROM quiz_rows q
    CROSS JOIN LATERAL jsonb_each(CASE WHEN jsonb_typeof(q.data) = 'object' THEN q.data ELSE '{}'::jsonb END) e
    WHERE e.key ~ '^([0-9]|1[0-4])-[0-4]$'
  ),
  quizzes AS (
    SELECT user_id, sum(score)::int AS score, count(*) FILTER (WHERE score >= 5)::int AS levels
    FROM quiz_values
    WHERE score BETWEEN 0 AND 6 AND score = trunc(score)
    GROUP BY user_id
  ),
  readers AS (
    SELECT
      user_id,
      sum(least(seconds, 1800))::int AS seconds,
      count(*) FILTER (WHERE seconds >= 10)::int AS chapters,
      count(DISTINCT book)::int AS books,
      (count(*) FILTER (WHERE seconds >= 10) * 26)::int AS verses,
      count(*) FILTER (WHERE book BETWEEN 1 AND 39)::int AS ot_chapters,
      count(*) FILTER (WHERE book BETWEEN 40 AND 66)::int AS nt_chapters
    FROM reads
    GROUP BY user_id
  ),
  med_users AS (
    SELECT user_id, round(sum(seconds) / 60.0)::int AS minutes
    FROM meds
    GROUP BY user_id
  ),
  hl_users AS (
    SELECT user_id, count(*)::int AS total
    FROM hls
    GROUP BY user_id
  ),
  comm_users AS (
    SELECT user_id, sum(count)::int AS total
    FROM acts
    WHERE kind = 'commentary'
    GROUP BY user_id
  ),
  dict_users AS (
    SELECT user_id, sum(count)::int AS total
    FROM acts
    WHERE kind = 'dictionary'
    GROUP BY user_id
  ),
  tracks AS (
    SELECT track_id, sum(seconds) AS seconds
    FROM meds
    GROUP BY track_id
    ORDER BY sum(seconds) DESC, track_id
    LIMIT 3
  ),
  points AS (
    SELECT user_id, (round(seconds / 60.0) + chapters * 2)::int AS points FROM readers
    UNION ALL SELECT user_id, minutes AS points FROM med_users
    UNION ALL SELECT user_id, total * 2 AS points FROM hl_users
    UNION ALL SELECT user_id, total * 2 AS points FROM comm_users
    UNION ALL SELECT user_id, total * 2 AS points FROM dict_users
    UNION ALL SELECT user_id, score AS points FROM quizzes
  ),
  leaders AS (
    SELECT user_id, sum(points)::int AS points
    FROM points
    GROUP BY user_id
    HAVING sum(points) > 0
    ORDER BY sum(points) DESC, user_id
    LIMIT 30
  ),
  top_readers AS (
    SELECT user_id, chapters, books, verses, round(seconds / 60.0)::int AS minutes
    FROM readers
    WHERE chapters > 0 OR seconds > 0
    ORDER BY chapters DESC, seconds DESC, user_id
    LIMIT 30
  ),
  top_ot AS (
    SELECT user_id, ot_chapters AS chapters
    FROM readers
    WHERE ot_chapters > 0
    ORDER BY ot_chapters DESC, user_id
    LIMIT 30
  ),
  top_nt AS (
    SELECT user_id, nt_chapters AS chapters
    FROM readers
    WHERE nt_chapters > 0
    ORDER BY nt_chapters DESC, user_id
    LIMIT 30
  ),
  top_med AS (
    SELECT user_id, minutes
    FROM med_users
    WHERE minutes > 0
    ORDER BY minutes DESC, user_id
    LIMIT 30
  ),
  top_hl AS (
    SELECT user_id, total
    FROM hl_users
    WHERE total > 0
    ORDER BY total DESC, user_id
    LIMIT 30
  ),
  top_comm AS (
    SELECT user_id, total
    FROM comm_users
    WHERE total > 0
    ORDER BY total DESC, user_id
    LIMIT 30
  ),
  top_dict AS (
    SELECT user_id, total
    FROM dict_users
    WHERE total > 0
    ORDER BY total DESC, user_id
    LIMIT 30
  ),
  quiz_leaders AS (
    SELECT user_id, score, levels
    FROM quizzes
    WHERE score > 0
    ORDER BY score DESC, user_id
    LIMIT 30
  )
  SELECT jsonb_build_object(
    'reading', jsonb_build_object(
      'chapters', (SELECT count(*)::int FROM reads),
      'verses', (SELECT (count(*) * 26)::int FROM reads),
      'books', (SELECT count(DISTINCT book)::int FROM reads),
      'otChapters', (SELECT count(*) FILTER (WHERE book BETWEEN 1 AND 39)::int FROM reads),
      'ntChapters', (SELECT count(*) FILTER (WHERE book BETWEEN 40 AND 66)::int FROM reads),
      'minutes', (SELECT round(coalesce(sum(seconds), 0) / 60.0)::int FROM reads),
      'readers', (SELECT count(*)::int FROM readers)
    ),
    'meditation', jsonb_build_object(
      'minutes', (SELECT round(coalesce(sum(seconds), 0) / 60.0)::int FROM meds),
      'listeners', (SELECT count(DISTINCT user_id)::int FROM meds),
      'topTracks', coalesce((SELECT jsonb_agg(jsonb_build_object('id', track_id, 'minutes', round(seconds / 60.0)::int) ORDER BY seconds DESC, track_id) FROM tracks), '[]'::jsonb)
    ),
    'highlightsTotal', (SELECT count(*)::int FROM hls),
    'commentariesTotal', (SELECT coalesce(sum(count), 0)::int FROM acts WHERE kind = 'commentary'),
    'dictionaryTotal', (SELECT coalesce(sum(count), 0)::int FROM acts WHERE kind = 'dictionary'),
    'quiz', coalesce((SELECT jsonb_agg(jsonb_build_object(
      'name', '#' || upper(left(replace(user_id::text, '-', ''), 6)),
      'score', score, 'levels', levels
    ) ORDER BY score DESC, user_id) FROM quiz_leaders), '[]'::jsonb),
    'top', coalesce((SELECT jsonb_agg(jsonb_build_object(
      'name', '#' || upper(left(replace(user_id::text, '-', ''), 6)),
      'points', points
    ) ORDER BY points DESC, user_id) FROM leaders), '[]'::jsonb),
    'topReaders', coalesce((SELECT jsonb_agg(jsonb_build_object(
      'name', '#' || upper(left(replace(user_id::text, '-', ''), 6)),
      'chapters', chapters, 'books', books, 'verses', verses, 'minutes', minutes
    ) ORDER BY chapters DESC, minutes DESC, user_id) FROM top_readers), '[]'::jsonb),
    'topOldTestament', coalesce((SELECT jsonb_agg(jsonb_build_object(
      'name', '#' || upper(left(replace(user_id::text, '-', ''), 6)),
      'chapters', chapters
    ) ORDER BY chapters DESC, user_id) FROM top_ot), '[]'::jsonb),
    'topNewTestament', coalesce((SELECT jsonb_agg(jsonb_build_object(
      'name', '#' || upper(left(replace(user_id::text, '-', ''), 6)),
      'chapters', chapters
    ) ORDER BY chapters DESC, user_id) FROM top_nt), '[]'::jsonb),
    'topMeditation', coalesce((SELECT jsonb_agg(jsonb_build_object(
      'name', '#' || upper(left(replace(user_id::text, '-', ''), 6)),
      'minutes', minutes
    ) ORDER BY minutes DESC, user_id) FROM top_med), '[]'::jsonb),
    'topHighlighters', coalesce((SELECT jsonb_agg(jsonb_build_object(
      'name', '#' || upper(left(replace(user_id::text, '-', ''), 6)),
      'count', total
    ) ORDER BY total DESC, user_id) FROM top_hl), '[]'::jsonb),
    'topCommentaries', coalesce((SELECT jsonb_agg(jsonb_build_object(
      'name', '#' || upper(left(replace(user_id::text, '-', ''), 6)),
      'count', total
    ) ORDER BY total DESC, user_id) FROM top_comm), '[]'::jsonb),
    'topDictionary', coalesce((SELECT jsonb_agg(jsonb_build_object(
      'name', '#' || upper(left(replace(user_id::text, '-', ''), 6)),
      'count', total
    ) ORDER BY total DESC, user_id) FROM top_dict), '[]'::jsonb)
  ) INTO result;
  RETURN result;
END;
$function$;
