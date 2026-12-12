CREATE POLICY "Approved members read room members" ON public.live_members FOR SELECT TO authenticated
  USING (status = 'approved' AND public.is_live_member(room_id));

CREATE TABLE public.live_messages (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  room_id uuid NOT NULL REFERENCES public.live_rooms(id) ON DELETE CASCADE,
  user_id uuid NOT NULL DEFAULT auth.uid(),
  display_name text NOT NULL DEFAULT '' CHECK (char_length(display_name) <= 80),
  body text NOT NULL CHECK (char_length(btrim(body)) BETWEEN 1 AND 500),
  created_at timestamptz NOT NULL DEFAULT now()
);
CREATE INDEX live_messages_room_idx ON public.live_messages(room_id, created_at);
GRANT SELECT, INSERT ON public.live_messages TO authenticated;
GRANT ALL ON public.live_messages TO service_role;
ALTER TABLE public.live_messages ENABLE ROW LEVEL SECURITY;
CREATE POLICY "Room participants read chat" ON public.live_messages FOR SELECT TO authenticated
  USING (public.is_live_owner(room_id) OR public.is_live_member(room_id));
CREATE POLICY "Room participants write own chat" ON public.live_messages FOR INSERT TO authenticated
  WITH CHECK (user_id = auth.uid() AND (public.is_live_owner(room_id) OR public.is_live_member(room_id)));

ALTER PUBLICATION supabase_realtime ADD TABLE public.live_messages;
ALTER PUBLICATION supabase_realtime ADD TABLE public.live_members;