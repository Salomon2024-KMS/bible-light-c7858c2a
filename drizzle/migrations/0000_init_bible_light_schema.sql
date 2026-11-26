-- 1. Role enum and role table
CREATE TYPE public.app_role AS ENUM ('admin', 'moderator', 'user', 'super_admin', 'content_manager');

CREATE TABLE public.user_roles (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id uuid REFERENCES auth.users(id) ON DELETE CASCADE NOT NULL,
  role public.app_role NOT NULL,
  UNIQUE (user_id, role)
);

GRANT SELECT ON public.user_roles TO authenticated;
GRANT ALL ON public.user_roles TO service_role;
ALTER TABLE public.user_roles ENABLE ROW LEVEL SECURITY;

CREATE OR REPLACE FUNCTION public.has_role(_user_id uuid, _role public.app_role)
RETURNS boolean
LANGUAGE sql
STABLE
SECURITY DEFINER
SET search_path = public
AS $$
  SELECT EXISTS (
    SELECT 1 FROM public.user_roles WHERE user_id = _user_id AND role = _role
  )
$$;

CREATE OR REPLACE FUNCTION public.is_staff(_user_id uuid)
RETURNS boolean
LANGUAGE sql
STABLE
SECURITY DEFINER
SET search_path = public
AS $$
  SELECT EXISTS (
    SELECT 1 FROM public.user_roles
    WHERE user_id = _user_id
      AND role IN ('super_admin', 'admin', 'content_manager', 'moderator')
  )
$$;

CREATE POLICY "Users can read own roles" ON public.user_roles
  FOR SELECT TO authenticated USING (user_id = auth.uid() OR public.is_staff(auth.uid()));

-- 2. Public Bible & Reference tables
CREATE TABLE public.translations (
  id text PRIMARY KEY,
  name text NOT NULL,
  language text NOT NULL,
  license text NOT NULL,
  published boolean NOT NULL DEFAULT true,
  has_strongs boolean NOT NULL DEFAULT false,
  sort integer NOT NULL DEFAULT 0,
  source_url text
);
GRANT SELECT ON public.translations TO anon, authenticated;
GRANT INSERT, UPDATE, DELETE ON public.translations TO authenticated;
GRANT ALL ON public.translations TO service_role;
ALTER TABLE public.translations ENABLE ROW LEVEL SECURITY;
CREATE POLICY "Public read published translations" ON public.translations FOR SELECT USING (published = true OR public.is_staff(auth.uid()));
CREATE POLICY "Staff manage translations" ON public.translations FOR ALL TO authenticated USING (public.is_staff(auth.uid())) WITH CHECK (public.is_staff(auth.uid()));

CREATE TABLE public.books (
  num integer PRIMARY KEY,
  osis text NOT NULL,
  name_fr text NOT NULL,
  name_en text NOT NULL,
  testament text NOT NULL,
  chapters integer NOT NULL
);
GRANT SELECT ON public.books TO anon, authenticated;
GRANT ALL ON public.books TO service_role;
ALTER TABLE public.books ENABLE ROW LEVEL SECURITY;
CREATE POLICY "Public read books" ON public.books FOR SELECT USING (true);
CREATE POLICY "Staff manage books" ON public.books FOR ALL TO authenticated USING (public.is_staff(auth.uid())) WITH CHECK (public.is_staff(auth.uid()));

CREATE TABLE public.verses (
  translation_id text NOT NULL REFERENCES public.translations(id) ON DELETE CASCADE,
  book integer NOT NULL,
  chapter integer NOT NULL,
  verse integer NOT NULL,
  text text NOT NULL,
  PRIMARY KEY (translation_id, book, chapter, verse)
);
CREATE INDEX idx_verses_ref ON public.verses (translation_id, book, chapter);
GRANT SELECT ON public.verses TO anon, authenticated;
GRANT INSERT, UPDATE, DELETE ON public.verses TO authenticated;
GRANT ALL ON public.verses TO service_role;
ALTER TABLE public.verses ENABLE ROW LEVEL SECURITY;
CREATE POLICY "Public read verses" ON public.verses FOR SELECT USING (true);
CREATE POLICY "Staff manage verses" ON public.verses FOR ALL TO authenticated USING (public.is_staff(auth.uid())) WITH CHECK (public.is_staff(auth.uid()));

CREATE TABLE public.strongs (
  id text PRIMARY KEY,
  lang text NOT NULL,
  lemma text,
  translit text,
  pronunciation text,
  definition text,
  definition_fr text,
  derivation text,
  derivation_fr text,
  kjv_def text,
  kjv_def_fr text,
  i18n jsonb NOT NULL DEFAULT '{}'::jsonb,
  occurrences integer NOT NULL DEFAULT 0
);
GRANT SELECT ON public.strongs TO anon, authenticated;
GRANT ALL ON public.strongs TO service_role;
ALTER TABLE public.strongs ENABLE ROW LEVEL SECURITY;
CREATE POLICY "Public read strongs" ON public.strongs FOR SELECT USING (true);
CREATE POLICY "Staff manage strongs" ON public.strongs FOR ALL TO authenticated USING (public.is_staff(auth.uid())) WITH CHECK (public.is_staff(auth.uid()));

CREATE TABLE public.verse_strongs (
  book integer NOT NULL,
  chapter integer NOT NULL,
  verse integer NOT NULL,
  strong_id text NOT NULL,
  word text NOT NULL
);
CREATE INDEX idx_verse_strongs_sid ON public.verse_strongs (strong_id);
CREATE INDEX idx_verse_strongs_ref ON public.verse_strongs (book, chapter, verse);
GRANT SELECT ON public.verse_strongs TO anon, authenticated;
GRANT ALL ON public.verse_strongs TO service_role;
ALTER TABLE public.verse_strongs ENABLE ROW LEVEL SECURITY;
CREATE POLICY "Public read verse_strongs" ON public.verse_strongs FOR SELECT USING (true);

CREATE TABLE public.cross_refs (
  book integer NOT NULL,
  chapter integer NOT NULL,
  verse integer NOT NULL,
  to_book integer NOT NULL,
  to_chapter integer NOT NULL,
  to_verse integer NOT NULL,
  to_verse_end integer,
  votes integer NOT NULL DEFAULT 0
);
CREATE INDEX idx_cross_refs_from ON public.cross_refs (book, chapter, verse);
GRANT SELECT ON public.cross_refs TO anon, authenticated;
GRANT ALL ON public.cross_refs TO service_role;
ALTER TABLE public.cross_refs ENABLE ROW LEVEL SECURITY;
CREATE POLICY "Public read cross_refs" ON public.cross_refs FOR SELECT USING (true);

CREATE TABLE public.people (
  slug text PRIMARY KEY,
  name text NOT NULL,
  also_called text[],
  gender text,
  birth_year integer,
  death_year integer,
  min_year integer,
  max_year integer,
  father text[],
  mother text[],
  partners text[],
  siblings text[],
  children text[],
  description text,
  name_meaning text,
  name_meaning_fr text,
  verse_count integer NOT NULL DEFAULT 0
);
GRANT SELECT ON public.people TO anon, authenticated;
GRANT ALL ON public.people TO service_role;
ALTER TABLE public.people ENABLE ROW LEVEL SECURITY;
CREATE POLICY "Public read people" ON public.people FOR SELECT USING (true);

CREATE TABLE public.places (
  slug text PRIMARY KEY,
  name text NOT NULL,
  feature_type text,
  lat double precision,
  lon double precision,
  comment text,
  description text,
  name_meaning text,
  name_meaning_fr text,
  verse_count integer NOT NULL DEFAULT 0
);
GRANT SELECT ON public.places TO anon, authenticated;
GRANT ALL ON public.places TO service_role;
ALTER TABLE public.places ENABLE ROW LEVEL SECURITY;
CREATE POLICY "Public read places" ON public.places FOR SELECT USING (true);

CREATE TABLE public.events (
  id integer PRIMARY KEY,
  title text NOT NULL,
  start_year integer,
  duration text,
  sort_key double precision,
  book integer,
  chapter integer,
  verse integer,
  participants text[],
  places text[]
);
GRANT SELECT ON public.events TO anon, authenticated;
GRANT ALL ON public.events TO service_role;
ALTER TABLE public.events ENABLE ROW LEVEL SECURITY;
CREATE POLICY "Public read events" ON public.events FOR SELECT USING (true);

CREATE TABLE public.entity_verses (
  kind text NOT NULL,
  slug text NOT NULL,
  book integer NOT NULL,
  chapter integer NOT NULL,
  verse integer NOT NULL
);
CREATE INDEX idx_entity_verses_lookup ON public.entity_verses (kind, slug);
GRANT SELECT ON public.entity_verses TO anon, authenticated;
GRANT ALL ON public.entity_verses TO service_role;
ALTER TABLE public.entity_verses ENABLE ROW LEVEL SECURITY;
CREATE POLICY "Public read entity_verses" ON public.entity_verses FOR SELECT USING (true);

CREATE TABLE public.manual_books (
  id text PRIMARY KEY DEFAULT gen_random_uuid()::text,
  title text NOT NULL,
  author text,
  category text NOT NULL DEFAULT 'study',
  description text,
  published boolean NOT NULL DEFAULT true,
  sort integer NOT NULL DEFAULT 0,
  created_at timestamptz NOT NULL DEFAULT now()
);
GRANT SELECT ON public.manual_books TO anon, authenticated;
GRANT INSERT, UPDATE, DELETE ON public.manual_books TO authenticated;
GRANT ALL ON public.manual_books TO service_role;
ALTER TABLE public.manual_books ENABLE ROW LEVEL SECURITY;
CREATE POLICY "Public read published manual_books" ON public.manual_books FOR SELECT USING (published = true OR public.is_staff(auth.uid()));
CREATE POLICY "Staff manage manual_books" ON public.manual_books FOR ALL TO authenticated USING (public.is_staff(auth.uid())) WITH CHECK (public.is_staff(auth.uid()));

CREATE TABLE public.manual_chapters (
  id text PRIMARY KEY DEFAULT gen_random_uuid()::text,
  book_id text NOT NULL REFERENCES public.manual_books(id) ON DELETE CASCADE,
  number integer NOT NULL,
  title text,
  content text NOT NULL DEFAULT ''
);
CREATE INDEX idx_manual_chapters_book ON public.manual_chapters (book_id, number);
GRANT SELECT ON public.manual_chapters TO anon, authenticated;
GRANT INSERT, UPDATE, DELETE ON public.manual_chapters TO authenticated;
GRANT ALL ON public.manual_chapters TO service_role;
ALTER TABLE public.manual_chapters ENABLE ROW LEVEL SECURITY;
CREATE POLICY "Public read manual_chapters" ON public.manual_chapters FOR SELECT USING (true);
CREATE POLICY "Staff manage manual_chapters" ON public.manual_chapters FOR ALL TO authenticated USING (public.is_staff(auth.uid())) WITH CHECK (public.is_staff(auth.uid()));

CREATE TABLE public.meditation_tracks (
  id text PRIMARY KEY,
  title text NOT NULL DEFAULT '',
  artist text NOT NULL DEFAULT '',
  url text NOT NULL DEFAULT '',
  minutes integer NOT NULL DEFAULT 0,
  sort integer NOT NULL DEFAULT 0,
  active boolean NOT NULL DEFAULT true,
  builtin boolean NOT NULL DEFAULT false,
  created_at timestamptz NOT NULL DEFAULT now()
);
GRANT SELECT ON public.meditation_tracks TO anon, authenticated;
GRANT INSERT, UPDATE, DELETE ON public.meditation_tracks TO authenticated;
GRANT ALL ON public.meditation_tracks TO service_role;
ALTER TABLE public.meditation_tracks ENABLE ROW LEVEL SECURITY;
CREATE POLICY "Public read active meditation_tracks" ON public.meditation_tracks FOR SELECT USING (active = true OR public.is_staff(auth.uid()));
CREATE POLICY "Staff manage meditation_tracks" ON public.meditation_tracks FOR ALL TO authenticated USING (public.is_staff(auth.uid())) WITH CHECK (public.is_staff(auth.uid()));

-- 3. User-owned tables
CREATE TABLE public.bookmarks (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id uuid NOT NULL DEFAULT auth.uid(),
  book integer NOT NULL,
  chapter integer NOT NULL,
  verse integer NOT NULL,
  created_at timestamptz NOT NULL DEFAULT now()
);
GRANT SELECT, INSERT, UPDATE, DELETE ON public.bookmarks TO authenticated;
GRANT ALL ON public.bookmarks TO service_role;
ALTER TABLE public.bookmarks ENABLE ROW LEVEL SECURITY;
CREATE POLICY "Users manage own bookmarks" ON public.bookmarks FOR ALL TO authenticated USING (user_id = auth.uid()) WITH CHECK (user_id = auth.uid());

CREATE TABLE public.highlights (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id uuid NOT NULL DEFAULT auth.uid(),
  book integer NOT NULL,
  chapter integer NOT NULL,
  verse integer NOT NULL,
  color text NOT NULL,
  created_at timestamptz NOT NULL DEFAULT now()
);
GRANT SELECT, INSERT, UPDATE, DELETE ON public.highlights TO authenticated;
GRANT ALL ON public.highlights TO service_role;
ALTER TABLE public.highlights ENABLE ROW LEVEL SECURITY;
CREATE POLICY "Users manage own highlights" ON public.highlights FOR ALL TO authenticated USING (user_id = auth.uid()) WITH CHECK (user_id = auth.uid());

CREATE TABLE public.notes (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id uuid NOT NULL DEFAULT auth.uid(),
  book integer NOT NULL,
  chapter integer NOT NULL,
  verse integer NOT NULL,
  content text NOT NULL,
  created_at timestamptz NOT NULL DEFAULT now(),
  updated_at timestamptz NOT NULL DEFAULT now()
);
GRANT SELECT, INSERT, UPDATE, DELETE ON public.notes TO authenticated;
GRANT ALL ON public.notes TO service_role;
ALTER TABLE public.notes ENABLE ROW LEVEL SECURITY;
CREATE POLICY "Users manage own notes" ON public.notes FOR ALL TO authenticated USING (user_id = auth.uid()) WITH CHECK (user_id = auth.uid());

CREATE TABLE public.journal_entries (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id uuid NOT NULL DEFAULT auth.uid(),
  kind text NOT NULL DEFAULT 'reflection',
  title text NOT NULL DEFAULT '',
  content text NOT NULL DEFAULT '',
  ref text,
  created_at timestamptz NOT NULL DEFAULT now(),
  updated_at timestamptz NOT NULL DEFAULT now()
);
GRANT SELECT, INSERT, UPDATE, DELETE ON public.journal_entries TO authenticated;
GRANT ALL ON public.journal_entries TO service_role;
ALTER TABLE public.journal_entries ENABLE ROW LEVEL SECURITY;
CREATE POLICY "Users manage own journal_entries" ON public.journal_entries FOR ALL TO authenticated USING (user_id = auth.uid()) WITH CHECK (user_id = auth.uid());

CREATE TABLE public.memory_verses (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id uuid NOT NULL DEFAULT auth.uid(),
  translation_id text NOT NULL,
  book integer NOT NULL,
  chapter integer NOT NULL,
  verse integer NOT NULL,
  text text NOT NULL,
  stage integer NOT NULL DEFAULT 0,
  reps integer NOT NULL DEFAULT 0,
  interval_days integer NOT NULL DEFAULT 0,
  ease double precision NOT NULL DEFAULT 2.5,
  due_at timestamptz NOT NULL DEFAULT now(),
  created_at timestamptz NOT NULL DEFAULT now()
);
GRANT SELECT, INSERT, UPDATE, DELETE ON public.memory_verses TO authenticated;
GRANT ALL ON public.memory_verses TO service_role;
ALTER TABLE public.memory_verses ENABLE ROW LEVEL SECURITY;
CREATE POLICY "Users manage own memory_verses" ON public.memory_verses FOR ALL TO authenticated USING (user_id = auth.uid()) WITH CHECK (user_id = auth.uid());

CREATE TABLE public.prayers (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id uuid NOT NULL DEFAULT auth.uid(),
  title text NOT NULL DEFAULT '',
  content text NOT NULL DEFAULT '',
  category text NOT NULL DEFAULT 'general',
  status text NOT NULL DEFAULT 'active',
  prayed_on text NOT NULL DEFAULT '',
  remind_at timestamptz,
  created_at timestamptz NOT NULL DEFAULT now(),
  updated_at timestamptz NOT NULL DEFAULT now()
);
GRANT SELECT, INSERT, UPDATE, DELETE ON public.prayers TO authenticated;
GRANT ALL ON public.prayers TO service_role;
ALTER TABLE public.prayers ENABLE ROW LEVEL SECURITY;
CREATE POLICY "Users manage own prayers" ON public.prayers FOR ALL TO authenticated USING (user_id = auth.uid()) WITH CHECK (user_id = auth.uid());

CREATE TABLE public.reading_log (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id uuid NOT NULL DEFAULT auth.uid(),
  book integer NOT NULL,
  chapter integer NOT NULL,
  day date NOT NULL DEFAULT CURRENT_DATE,
  seconds integer NOT NULL DEFAULT 0,
  created_at timestamptz NOT NULL DEFAULT now()
);
GRANT SELECT, INSERT, UPDATE, DELETE ON public.reading_log TO authenticated;
GRANT ALL ON public.reading_log TO service_role;
ALTER TABLE public.reading_log ENABLE ROW LEVEL SECURITY;
CREATE POLICY "Users manage own reading_log" ON public.reading_log FOR ALL TO authenticated USING (user_id = auth.uid()) WITH CHECK (user_id = auth.uid());

CREATE TABLE public.reading_plans (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id uuid NOT NULL DEFAULT auth.uid(),
  title text NOT NULL DEFAULT '',
  days jsonb NOT NULL DEFAULT '[]'::jsonb,
  completed integer[] NOT NULL DEFAULT '{}'::integer[],
  thread_id text,
  created_at timestamptz NOT NULL DEFAULT now(),
  updated_at timestamptz NOT NULL DEFAULT now()
);
GRANT SELECT, INSERT, UPDATE, DELETE ON public.reading_plans TO authenticated;
GRANT ALL ON public.reading_plans TO service_role;
ALTER TABLE public.reading_plans ENABLE ROW LEVEL SECURITY;
CREATE POLICY "Users manage own reading_plans" ON public.reading_plans FOR ALL TO authenticated USING (user_id = auth.uid()) WITH CHECK (user_id = auth.uid());

CREATE TABLE public.reading_progress (
  user_id uuid PRIMARY KEY DEFAULT auth.uid(),
  translation_id text NOT NULL,
  book integer NOT NULL,
  chapter integer NOT NULL,
  verse integer NOT NULL DEFAULT 1,
  updated_at timestamptz NOT NULL DEFAULT now()
);
GRANT SELECT, INSERT, UPDATE, DELETE ON public.reading_progress TO authenticated;
GRANT ALL ON public.reading_progress TO service_role;
ALTER TABLE public.reading_progress ENABLE ROW LEVEL SECURITY;
CREATE POLICY "Users manage own reading_progress" ON public.reading_progress FOR ALL TO authenticated USING (user_id = auth.uid()) WITH CHECK (user_id = auth.uid());

CREATE TABLE public.meditation_log (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id uuid NOT NULL DEFAULT auth.uid(),
  track_id text NOT NULL,
  day date NOT NULL DEFAULT CURRENT_DATE,
  seconds integer NOT NULL DEFAULT 0
);
GRANT SELECT, INSERT, UPDATE, DELETE ON public.meditation_log TO authenticated;
GRANT ALL ON public.meditation_log TO service_role;
ALTER TABLE public.meditation_log ENABLE ROW LEVEL SECURITY;
CREATE POLICY "Users manage own meditation_log" ON public.meditation_log FOR ALL TO authenticated USING (user_id = auth.uid()) WITH CHECK (user_id = auth.uid());

CREATE TABLE public.quiz_progress (
  user_id uuid PRIMARY KEY DEFAULT auth.uid(),
  data jsonb NOT NULL DEFAULT '{}'::jsonb,
  updated_at timestamptz NOT NULL DEFAULT now()
);
GRANT SELECT, INSERT, UPDATE, DELETE ON public.quiz_progress TO authenticated;
GRANT ALL ON public.quiz_progress TO service_role;
ALTER TABLE public.quiz_progress ENABLE ROW LEVEL SECURITY;
CREATE POLICY "Users manage own quiz_progress" ON public.quiz_progress FOR ALL TO authenticated USING (user_id = auth.uid()) WITH CHECK (user_id = auth.uid());

CREATE TABLE public.ai_threads (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id uuid NOT NULL DEFAULT auth.uid(),
  title text NOT NULL DEFAULT '',
  created_at timestamptz NOT NULL DEFAULT now(),
  updated_at timestamptz NOT NULL DEFAULT now()
);
GRANT SELECT, INSERT, UPDATE, DELETE ON public.ai_threads TO authenticated;
GRANT ALL ON public.ai_threads TO service_role;
ALTER TABLE public.ai_threads ENABLE ROW LEVEL SECURITY;
CREATE POLICY "Users manage own ai_threads" ON public.ai_threads FOR ALL TO authenticated USING (user_id = auth.uid()) WITH CHECK (user_id = auth.uid());

CREATE TABLE public.ai_messages (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  thread_id uuid NOT NULL REFERENCES public.ai_threads(id) ON DELETE CASCADE,
  user_id uuid NOT NULL DEFAULT auth.uid(),
  msg_id text NOT NULL,
  role text NOT NULL,
  parts jsonb NOT NULL,
  created_at timestamptz NOT NULL DEFAULT now()
);
CREATE INDEX idx_ai_messages_thread ON public.ai_messages (thread_id, created_at);
GRANT SELECT, INSERT, UPDATE, DELETE ON public.ai_messages TO authenticated;
GRANT ALL ON public.ai_messages TO service_role;
ALTER TABLE public.ai_messages ENABLE ROW LEVEL SECURITY;
CREATE POLICY "Users manage own ai_messages" ON public.ai_messages FOR ALL TO authenticated USING (user_id = auth.uid()) WITH CHECK (user_id = auth.uid());

CREATE TABLE public.subscriptions (
  user_id uuid PRIMARY KEY,
  plan text NOT NULL DEFAULT 'free',
  provider text NOT NULL DEFAULT 'none',
  status text NOT NULL DEFAULT 'inactive',
  current_period_end timestamptz,
  updated_at timestamptz NOT NULL DEFAULT now()
);
GRANT SELECT ON public.subscriptions TO authenticated;
GRANT ALL ON public.subscriptions TO service_role;
ALTER TABLE public.subscriptions ENABLE ROW LEVEL SECURITY;
CREATE POLICY "Users read own subscription" ON public.subscriptions FOR SELECT TO authenticated USING (user_id = auth.uid() OR public.is_staff(auth.uid()));

CREATE TABLE public.support_questions (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id uuid NOT NULL DEFAULT auth.uid(),
  email text NOT NULL DEFAULT '',
  subject text NOT NULL,
  message text NOT NULL,
  status text NOT NULL DEFAULT 'open',
  reply text,
  replied_at timestamptz,
  created_at timestamptz NOT NULL DEFAULT now()
);
GRANT SELECT, INSERT, UPDATE, DELETE ON public.support_questions TO authenticated;
GRANT ALL ON public.support_questions TO service_role;
ALTER TABLE public.support_questions ENABLE ROW LEVEL SECURITY;
CREATE POLICY "Users read own or staff read all support_questions" ON public.support_questions FOR SELECT TO authenticated USING (user_id = auth.uid() OR public.is_staff(auth.uid()));
CREATE POLICY "Users create own support_questions" ON public.support_questions FOR INSERT TO authenticated WITH CHECK (user_id = auth.uid());
CREATE POLICY "Staff update support_questions" ON public.support_questions FOR UPDATE TO authenticated USING (public.is_staff(auth.uid()));

-- 4. Staff / Admin tables
CREATE TABLE public.admin_audit_log (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  actor_id uuid NOT NULL,
  actor_email text NOT NULL DEFAULT '',
  action text NOT NULL,
  target text NOT NULL DEFAULT '',
  details jsonb NOT NULL DEFAULT '{}'::jsonb,
  via_ai boolean NOT NULL DEFAULT false,
  created_at timestamptz NOT NULL DEFAULT now()
);
GRANT SELECT, INSERT ON public.admin_audit_log TO authenticated;
GRANT ALL ON public.admin_audit_log TO service_role;
ALTER TABLE public.admin_audit_log ENABLE ROW LEVEL SECURITY;
CREATE POLICY "Staff read audit log" ON public.admin_audit_log FOR SELECT TO authenticated USING (public.is_staff(auth.uid()));
CREATE POLICY "Staff insert audit log" ON public.admin_audit_log FOR INSERT TO authenticated WITH CHECK (public.is_staff(auth.uid()));

CREATE TABLE public.documents (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  title text NOT NULL,
  kind text NOT NULL DEFAULT 'book',
  source text NOT NULL DEFAULT '',
  license text NOT NULL DEFAULT '',
  content text NOT NULL DEFAULT '',
  status text NOT NULL DEFAULT 'draft',
  created_by uuid NOT NULL,
  created_at timestamptz NOT NULL DEFAULT now(),
  updated_at timestamptz NOT NULL DEFAULT now()
);
GRANT SELECT, INSERT, UPDATE, DELETE ON public.documents TO authenticated;
GRANT ALL ON public.documents TO service_role;
ALTER TABLE public.documents ENABLE ROW LEVEL SECURITY;
CREATE POLICY "Staff manage documents" ON public.documents FOR ALL TO authenticated USING (public.is_staff(auth.uid())) WITH CHECK (public.is_staff(auth.uid()));

CREATE TABLE public.verse_revisions (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  translation_id text NOT NULL,
  book integer NOT NULL,
  chapter integer NOT NULL,
  verse integer NOT NULL,
  old_text text,
  new_text text NOT NULL,
  reason text NOT NULL DEFAULT '',
  editor_id uuid NOT NULL,
  created_at timestamptz NOT NULL DEFAULT now()
);
GRANT SELECT, INSERT ON public.verse_revisions TO authenticated;
GRANT ALL ON public.verse_revisions TO service_role;
ALTER TABLE public.verse_revisions ENABLE ROW LEVEL SECURITY;
CREATE POLICY "Staff manage verse_revisions" ON public.verse_revisions FOR ALL TO authenticated USING (public.is_staff(auth.uid())) WITH CHECK (public.is_staff(auth.uid()));

-- 5. RPC Functions
CREATE OR REPLACE FUNCTION public.hidden_builtin_tracks()
RETURNS TABLE (id text)
LANGUAGE sql
STABLE
SECURITY DEFINER
SET search_path = public
AS $$
  SELECT t.id FROM public.meditation_tracks t WHERE t.builtin = true AND t.active = false
$$;

CREATE OR REPLACE FUNCTION public.search_verses(q text, tr text, lim integer DEFAULT 100)
RETURNS TABLE (book integer, chapter integer, verse integer, text text)
LANGUAGE sql
STABLE
SET search_path = public
AS $$
  SELECT v.book, v.chapter, v.verse, v.text
  FROM public.verses v
  WHERE v.translation_id = tr
    AND v.text ILIKE '%' || q || '%'
  ORDER BY v.book, v.chapter, v.verse
  LIMIT lim
$$;

CREATE OR REPLACE FUNCTION public.strong_book_stats(sid text)
RETURNS TABLE (book integer, n bigint)
LANGUAGE sql
STABLE
SET search_path = public
AS $$
  SELECT vs.book, count(*)::bigint AS n
  FROM public.verse_strongs vs
  WHERE vs.strong_id = sid
  GROUP BY vs.book
  ORDER BY vs.book
$$;

CREATE OR REPLACE FUNCTION public.strong_word_stats(sid text)
RETURNS TABLE (word text, n bigint)
LANGUAGE sql
STABLE
SET search_path = public
AS $$
  SELECT vs.word, count(*)::bigint AS n
  FROM public.verse_strongs vs
  WHERE vs.strong_id = sid
  GROUP BY vs.word
  ORDER BY n DESC, vs.word
  LIMIT 30
$$;
