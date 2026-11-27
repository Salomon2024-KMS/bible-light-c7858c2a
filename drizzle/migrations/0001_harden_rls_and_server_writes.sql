CREATE OR REPLACE FUNCTION public.is_staff(_user_id uuid)
RETURNS boolean
LANGUAGE sql
STABLE
SECURITY DEFINER
SET search_path TO 'public'
AS $function$
  SELECT
    _user_id IS NOT NULL
    AND _user_id = auth.uid()
    AND EXISTS (
      SELECT 1 FROM public.user_roles
      WHERE user_id = _user_id
        AND role IN ('super_admin', 'admin', 'content_manager', 'moderator')
    )
$function$;

DROP POLICY IF EXISTS "Users manage own ai_messages" ON public.ai_messages;
REVOKE INSERT, UPDATE, DELETE ON public.ai_messages FROM authenticated;
GRANT SELECT ON public.ai_messages TO authenticated;
CREATE POLICY "Users read own ai_messages"
  ON public.ai_messages
  FOR SELECT
  TO authenticated
  USING (user_id = auth.uid());

CREATE TABLE IF NOT EXISTS public.ai_rate_events (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id uuid NOT NULL,
  created_at timestamptz NOT NULL DEFAULT now()
);
CREATE INDEX IF NOT EXISTS ai_rate_events_user_created_idx
  ON public.ai_rate_events (user_id, created_at DESC);
GRANT ALL ON public.ai_rate_events TO service_role;
ALTER TABLE public.ai_rate_events ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "Users manage own quiz_progress" ON public.quiz_progress;
REVOKE INSERT, UPDATE, DELETE ON public.quiz_progress FROM authenticated;
GRANT SELECT ON public.quiz_progress TO authenticated;
CREATE POLICY "Users read own quiz_progress"
  ON public.quiz_progress
  FOR SELECT
  TO authenticated
  USING (user_id = auth.uid());

DROP POLICY IF EXISTS "Users manage own reading_log" ON public.reading_log;
REVOKE INSERT, UPDATE, DELETE ON public.reading_log FROM authenticated;
GRANT SELECT ON public.reading_log TO authenticated;
CREATE POLICY "Users read own reading_log"
  ON public.reading_log
  FOR SELECT
  TO authenticated
  USING (user_id = auth.uid());

DROP POLICY IF EXISTS "Public read verses" ON public.verses;
CREATE POLICY "Public read published verses"
  ON public.verses
  FOR SELECT
  USING (
    EXISTS (
      SELECT 1 FROM public.translations t
      WHERE t.id = verses.translation_id AND t.published = true
    )
    OR public.is_staff(auth.uid())
  );

DROP POLICY IF EXISTS "Public read manual_chapters" ON public.manual_chapters;
CREATE POLICY "Public read published manual_chapters"
  ON public.manual_chapters
  FOR SELECT
  USING (
    EXISTS (
      SELECT 1 FROM public.manual_books b
      WHERE b.id = manual_chapters.book_id AND b.published = true
    )
    OR public.is_staff(auth.uid())
  );