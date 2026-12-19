export type Json =
  | string
  | number
  | boolean
  | null
  | { [key: string]: Json | undefined }
  | Json[]

export type Database = {
  // Allows to automatically instantiate createClient with right options
  // instead of createClient<Database, { PostgrestVersion: 'XX' }>(URL, KEY)
  __InternalSupabase: {
    PostgrestVersion: "14.18"
  }
  public: {
    Tables: {
      activity_sync_receipts: {
        Row: {
          created_at: string
          day: string
          event_id: string
          user_id: string
        }
        ComputedFields: never
        Insert: {
          created_at?: string
          day: string
          event_id: string
          user_id: string
        }
        Update: {
          created_at?: string
          day?: string
          event_id?: string
          user_id?: string
        }
        Relationships: []
      }
      admin_audit_log: {
        Row: {
          action: string
          actor_email: string
          actor_id: string
          created_at: string
          details: NonNullable<Json>
          id: string
          target: string
          via_ai: boolean
        }
        ComputedFields: never
        Insert: {
          action: string
          actor_email?: string
          actor_id: string
          created_at?: string
          details?: NonNullable<Json>
          id?: string
          target?: string
          via_ai?: boolean
        }
        Update: {
          action?: string
          actor_email?: string
          actor_id?: string
          created_at?: string
          details?: NonNullable<Json>
          id?: string
          target?: string
          via_ai?: boolean
        }
        Relationships: []
      }
      ai_messages: {
        Row: {
          created_at: string
          id: string
          msg_id: string
          parts: NonNullable<Json>
          role: string
          thread_id: string
          user_id: string
        }
        ComputedFields: never
        Insert: {
          created_at?: string
          id?: string
          msg_id: string
          parts: NonNullable<Json>
          role: string
          thread_id: string
          user_id?: string
        }
        Update: {
          created_at?: string
          id?: string
          msg_id?: string
          parts?: NonNullable<Json>
          role?: string
          thread_id?: string
          user_id?: string
        }
        Relationships: [
          {
            foreignKeyName: "ai_messages_thread_id_fkey"
            columns: ["thread_id"]
            isOneToOne: false
            referencedRelation: "ai_threads"
            referencedColumns: ["id"]
          },
        ]
      }
      ai_rate_events: {
        Row: {
          created_at: string
          id: string
          user_id: string
        }
        ComputedFields: never
        Insert: {
          created_at?: string
          id?: string
          user_id: string
        }
        Update: {
          created_at?: string
          id?: string
          user_id?: string
        }
        Relationships: []
      }
      ai_threads: {
        Row: {
          created_at: string
          id: string
          title: string
          updated_at: string
          user_id: string
        }
        ComputedFields: never
        Insert: {
          created_at?: string
          id?: string
          title?: string
          updated_at?: string
          user_id?: string
        }
        Update: {
          created_at?: string
          id?: string
          title?: string
          updated_at?: string
          user_id?: string
        }
        Relationships: []
      }
      bookmarks: {
        Row: {
          book: number
          chapter: number
          created_at: string
          id: string
          user_id: string
          verse: number
        }
        ComputedFields: never
        Insert: {
          book: number
          chapter: number
          created_at?: string
          id?: string
          user_id?: string
          verse: number
        }
        Update: {
          book?: number
          chapter?: number
          created_at?: string
          id?: string
          user_id?: string
          verse?: number
        }
        Relationships: []
      }
      books: {
        Row: {
          chapters: number
          name_en: string
          name_fr: string
          num: number
          osis: string
          testament: string
        }
        ComputedFields: never
        Insert: {
          chapters: number
          name_en: string
          name_fr: string
          num: number
          osis: string
          testament: string
        }
        Update: {
          chapters?: number
          name_en?: string
          name_fr?: string
          num?: number
          osis?: string
          testament?: string
        }
        Relationships: []
      }
      call_participants: {
        Row: {
          avatar_url: string | null
          can_speak: boolean
          display_name: string
          hand_raised_at: string | null
          joined_at: string
          mic_on: boolean
          music_on: boolean
          parent_id: string | null
          removed: boolean
          role: string
          room_id: string
          seen_at: string
          seq: number
          session: string
          user_id: string
        }
        ComputedFields: never
        Insert: {
          avatar_url?: string | null
          can_speak?: boolean
          display_name: string
          hand_raised_at?: string | null
          joined_at?: string
          mic_on?: boolean
          music_on?: boolean
          parent_id?: string | null
          removed?: boolean
          role?: string
          room_id: string
          seen_at?: string
          seq?: never
          session?: string
          user_id: string
        }
        Update: {
          avatar_url?: string | null
          can_speak?: boolean
          display_name?: string
          hand_raised_at?: string | null
          joined_at?: string
          mic_on?: boolean
          music_on?: boolean
          parent_id?: string | null
          removed?: boolean
          role?: string
          room_id?: string
          seen_at?: string
          seq?: never
          session?: string
          user_id?: string
        }
        Relationships: [
          {
            foreignKeyName: "call_participants_room_id_fkey"
            columns: ["room_id"]
            isOneToOne: false
            referencedRelation: "call_rooms"
            referencedColumns: ["id"]
          },
        ]
      }
      call_rooms: {
        Row: {
          code: string
          created_at: string
          ended_at: string | null
          id: string
          listed: boolean
          muted_all: boolean
          owner_id: string
          status: string
          title: string
        }
        ComputedFields: never
        Insert: {
          code: string
          created_at?: string
          ended_at?: string | null
          id?: string
          listed?: boolean
          muted_all?: boolean
          owner_id: string
          status?: string
          title: string
        }
        Update: {
          code?: string
          created_at?: string
          ended_at?: string | null
          id?: string
          listed?: boolean
          muted_all?: boolean
          owner_id?: string
          status?: string
          title?: string
        }
        Relationships: []
      }
      call_signals: {
        Row: {
          created_at: string
          from_user: string
          id: number
          kind: string
          payload: NonNullable<Json>
          room_id: string
          to_user: string
        }
        ComputedFields: never
        Insert: {
          created_at?: string
          from_user: string
          id?: never
          kind: string
          payload: NonNullable<Json>
          room_id: string
          to_user: string
        }
        Update: {
          created_at?: string
          from_user?: string
          id?: never
          kind?: string
          payload?: NonNullable<Json>
          room_id?: string
          to_user?: string
        }
        Relationships: [
          {
            foreignKeyName: "call_signals_room_id_fkey"
            columns: ["room_id"]
            isOneToOne: false
            referencedRelation: "call_rooms"
            referencedColumns: ["id"]
          },
        ]
      }
      communities: {
        Row: {
          avatar: string | null
          created_at: string
          description: string
          id: string
          invite_code: string
          members_edit_info: boolean
          name: string
          only_admins_post: boolean
          owner_id: string
          photo: string | null
        }
        ComputedFields: never
        Insert: {
          avatar?: string | null
          created_at?: string
          description?: string
          id?: string
          invite_code: string
          members_edit_info?: boolean
          name: string
          only_admins_post?: boolean
          owner_id: string
          photo?: string | null
        }
        Update: {
          avatar?: string | null
          created_at?: string
          description?: string
          id?: string
          invite_code?: string
          members_edit_info?: boolean
          name?: string
          only_admins_post?: boolean
          owner_id?: string
          photo?: string | null
        }
        Relationships: []
      }
      community_members: {
        Row: {
          avatar_url: string | null
          community_id: string
          display_name: string
          joined_at: string
          role: string
          user_id: string
        }
        ComputedFields: never
        Insert: {
          avatar_url?: string | null
          community_id: string
          display_name?: string
          joined_at?: string
          role?: string
          user_id: string
        }
        Update: {
          avatar_url?: string | null
          community_id?: string
          display_name?: string
          joined_at?: string
          role?: string
          user_id?: string
        }
        Relationships: [
          {
            foreignKeyName: "community_members_community_id_fkey"
            columns: ["community_id"]
            isOneToOne: false
            referencedRelation: "communities"
            referencedColumns: ["id"]
          },
        ]
      }
      community_message_opens: {
        Row: {
          message_id: string
          opened_at: string
          user_id: string
        }
        ComputedFields: never
        Insert: {
          message_id: string
          opened_at?: string
          user_id: string
        }
        Update: {
          message_id?: string
          opened_at?: string
          user_id?: string
        }
        Relationships: [
          {
            foreignKeyName: "community_message_opens_message_id_fkey"
            columns: ["message_id"]
            isOneToOne: false
            referencedRelation: "community_messages"
            referencedColumns: ["id"]
          },
        ]
      }
      community_messages: {
        Row: {
          avatar_url: string | null
          body: string
          community_id: string
          created_at: string
          display_name: string
          edited_at: string | null
          id: string
          kind: string
          meta: Json | null
          ref: string | null
          updated_at: string
          user_id: string
          view_once: boolean
        }
        ComputedFields: never
        Insert: {
          avatar_url?: string | null
          body: string
          community_id: string
          created_at?: string
          display_name: string
          edited_at?: string | null
          id?: string
          kind?: string
          meta?: Json | null
          ref?: string | null
          updated_at?: string
          user_id: string
          view_once?: boolean
        }
        Update: {
          avatar_url?: string | null
          body?: string
          community_id?: string
          created_at?: string
          display_name?: string
          edited_at?: string | null
          id?: string
          kind?: string
          meta?: Json | null
          ref?: string | null
          updated_at?: string
          user_id?: string
          view_once?: boolean
        }
        Relationships: [
          {
            foreignKeyName: "community_messages_community_id_fkey"
            columns: ["community_id"]
            isOneToOne: false
            referencedRelation: "communities"
            referencedColumns: ["id"]
          },
        ]
      }
      community_sessions: {
        Row: {
          code: string
          community_id: string
          id: string
          kind: string
          room_id: string
          started_at: string
          started_by: string
          started_by_name: string
        }
        ComputedFields: never
        Insert: {
          code: string
          community_id: string
          id?: string
          kind: string
          room_id: string
          started_at?: string
          started_by: string
          started_by_name?: string
        }
        Update: {
          code?: string
          community_id?: string
          id?: string
          kind?: string
          room_id?: string
          started_at?: string
          started_by?: string
          started_by_name?: string
        }
        Relationships: [
          {
            foreignKeyName: "community_sessions_community_id_fkey"
            columns: ["community_id"]
            isOneToOne: false
            referencedRelation: "communities"
            referencedColumns: ["id"]
          },
        ]
      }
      cross_refs: {
        Row: {
          book: number
          chapter: number
          to_book: number
          to_chapter: number
          to_verse: number
          to_verse_end: number | null
          verse: number
          votes: number
        }
        ComputedFields: never
        Insert: {
          book: number
          chapter: number
          to_book: number
          to_chapter: number
          to_verse: number
          to_verse_end?: number | null
          verse: number
          votes?: number
        }
        Update: {
          book?: number
          chapter?: number
          to_book?: number
          to_chapter?: number
          to_verse?: number
          to_verse_end?: number | null
          verse?: number
          votes?: number
        }
        Relationships: []
      }
      documents: {
        Row: {
          content: string
          created_at: string
          created_by: string
          id: string
          kind: string
          license: string
          source: string
          status: string
          title: string
          updated_at: string
        }
        ComputedFields: never
        Insert: {
          content?: string
          created_at?: string
          created_by: string
          id?: string
          kind?: string
          license?: string
          source?: string
          status?: string
          title: string
          updated_at?: string
        }
        Update: {
          content?: string
          created_at?: string
          created_by?: string
          id?: string
          kind?: string
          license?: string
          source?: string
          status?: string
          title?: string
          updated_at?: string
        }
        Relationships: []
      }
      entity_verses: {
        Row: {
          book: number
          chapter: number
          kind: string
          slug: string
          verse: number
        }
        ComputedFields: never
        Insert: {
          book: number
          chapter: number
          kind: string
          slug: string
          verse: number
        }
        Update: {
          book?: number
          chapter?: number
          kind?: string
          slug?: string
          verse?: number
        }
        Relationships: []
      }
      events: {
        Row: {
          book: number | null
          chapter: number | null
          duration: string | null
          id: number
          participants: string[] | null
          places: string[] | null
          sort_key: number | null
          start_year: number | null
          title: string
          verse: number | null
        }
        ComputedFields: never
        Insert: {
          book?: number | null
          chapter?: number | null
          duration?: string | null
          id: number
          participants?: string[] | null
          places?: string[] | null
          sort_key?: number | null
          start_year?: number | null
          title: string
          verse?: number | null
        }
        Update: {
          book?: number | null
          chapter?: number | null
          duration?: string | null
          id?: number
          participants?: string[] | null
          places?: string[] | null
          sort_key?: number | null
          start_year?: number | null
          title?: string
          verse?: number | null
        }
        Relationships: []
      }
      highlights: {
        Row: {
          book: number
          chapter: number
          color: string
          created_at: string
          id: string
          user_id: string
          verse: number
        }
        ComputedFields: never
        Insert: {
          book: number
          chapter: number
          color: string
          created_at?: string
          id?: string
          user_id?: string
          verse: number
        }
        Update: {
          book?: number
          chapter?: number
          color?: string
          created_at?: string
          id?: string
          user_id?: string
          verse?: number
        }
        Relationships: []
      }
      journal_entries: {
        Row: {
          content: string
          created_at: string
          id: string
          kind: string
          ref: string | null
          title: string
          updated_at: string
          user_id: string
        }
        ComputedFields: never
        Insert: {
          content?: string
          created_at?: string
          id?: string
          kind?: string
          ref?: string | null
          title?: string
          updated_at?: string
          user_id?: string
        }
        Update: {
          content?: string
          created_at?: string
          id?: string
          kind?: string
          ref?: string | null
          title?: string
          updated_at?: string
          user_id?: string
        }
        Relationships: []
      }
      live_control: {
        Row: {
          preview: Json | null
          program: Json | null
          room_id: string
          updated_at: string
          updated_by: string | null
          version: number
        }
        ComputedFields: never
        Insert: {
          preview?: Json | null
          program?: Json | null
          room_id: string
          updated_at?: string
          updated_by?: string | null
          version?: number
        }
        Update: {
          preview?: Json | null
          program?: Json | null
          room_id?: string
          updated_at?: string
          updated_by?: string | null
          version?: number
        }
        Relationships: [
          {
            foreignKeyName: "live_control_room_id_fkey"
            columns: ["room_id"]
            isOneToOne: true
            referencedRelation: "live_rooms"
            referencedColumns: ["id"]
          },
        ]
      }
      live_members: {
        Row: {
          created_at: string
          display_name: string
          role: string
          room_id: string
          status: string
          user_id: string
          via: string
        }
        ComputedFields: never
        Insert: {
          created_at?: string
          display_name?: string
          role?: string
          room_id: string
          status?: string
          user_id: string
          via?: string
        }
        Update: {
          created_at?: string
          display_name?: string
          role?: string
          room_id?: string
          status?: string
          user_id?: string
          via?: string
        }
        Relationships: [
          {
            foreignKeyName: "live_members_room_id_fkey"
            columns: ["room_id"]
            isOneToOne: false
            referencedRelation: "live_rooms"
            referencedColumns: ["id"]
          },
        ]
      }
      live_messages: {
        Row: {
          avatar_url: string | null
          body: string
          created_at: string
          display_name: string
          edited_at: string | null
          id: string
          kind: string
          meta: Json | null
          ref: string | null
          room_id: string
          user_id: string
        }
        ComputedFields: never
        Insert: {
          avatar_url?: string | null
          body: string
          created_at?: string
          display_name?: string
          edited_at?: string | null
          id?: string
          kind?: string
          meta?: Json | null
          ref?: string | null
          room_id: string
          user_id?: string
        }
        Update: {
          avatar_url?: string | null
          body?: string
          created_at?: string
          display_name?: string
          edited_at?: string | null
          id?: string
          kind?: string
          meta?: Json | null
          ref?: string | null
          room_id?: string
          user_id?: string
        }
        Relationships: [
          {
            foreignKeyName: "live_messages_room_id_fkey"
            columns: ["room_id"]
            isOneToOne: false
            referencedRelation: "live_rooms"
            referencedColumns: ["id"]
          },
        ]
      }
      live_presence: {
        Row: {
          room_id: string
          seen_at: string
          session_id: string
          user_id: string
        }
        ComputedFields: never
        Insert: {
          room_id: string
          seen_at?: string
          session_id: string
          user_id: string
        }
        Update: {
          room_id?: string
          seen_at?: string
          session_id?: string
          user_id?: string
        }
        Relationships: [
          {
            foreignKeyName: "live_presence_room_id_fkey"
            columns: ["room_id"]
            isOneToOne: false
            referencedRelation: "live_rooms"
            referencedColumns: ["id"]
          },
        ]
      }
      live_rooms: {
        Row: {
          code: string
          created_at: string
          id: string
          listed: boolean
          owner_id: string
          standby: Json | null
          status: string
          title: string
          updated_at: string
        }
        ComputedFields: never
        Insert: {
          code: string
          created_at?: string
          id?: string
          listed?: boolean
          owner_id: string
          standby?: Json | null
          status?: string
          title: string
          updated_at?: string
        }
        Update: {
          code?: string
          created_at?: string
          id?: string
          listed?: boolean
          owner_id?: string
          standby?: Json | null
          status?: string
          title?: string
          updated_at?: string
        }
        Relationships: []
      }
      live_video_peers: {
        Row: {
          answer: Json | null
          created_at: string
          id: string
          offer: Json | null
          room_id: string
          viewer_id: string
        }
        ComputedFields: never
        Insert: {
          answer?: Json | null
          created_at?: string
          id?: string
          offer?: Json | null
          room_id: string
          viewer_id: string
        }
        Update: {
          answer?: Json | null
          created_at?: string
          id?: string
          offer?: Json | null
          room_id?: string
          viewer_id?: string
        }
        Relationships: [
          {
            foreignKeyName: "live_video_peers_room_id_fkey"
            columns: ["room_id"]
            isOneToOne: false
            referencedRelation: "live_rooms"
            referencedColumns: ["id"]
          },
        ]
      }
      manual_books: {
        Row: {
          author: string | null
          category: string
          created_at: string
          description: string | null
          id: string
          published: boolean
          sort: number
          title: string
        }
        ComputedFields: never
        Insert: {
          author?: string | null
          category?: string
          created_at?: string
          description?: string | null
          id?: string
          published?: boolean
          sort?: number
          title: string
        }
        Update: {
          author?: string | null
          category?: string
          created_at?: string
          description?: string | null
          id?: string
          published?: boolean
          sort?: number
          title?: string
        }
        Relationships: []
      }
      manual_chapters: {
        Row: {
          audio_url: string | null
          book_id: string
          content: string
          id: string
          number: number
          title: string | null
        }
        ComputedFields: never
        Insert: {
          audio_url?: string | null
          book_id: string
          content?: string
          id?: string
          number: number
          title?: string | null
        }
        Update: {
          audio_url?: string | null
          book_id?: string
          content?: string
          id?: string
          number?: number
          title?: string | null
        }
        Relationships: [
          {
            foreignKeyName: "manual_chapters_book_id_fkey"
            columns: ["book_id"]
            isOneToOne: false
            referencedRelation: "manual_books"
            referencedColumns: ["id"]
          },
        ]
      }
      meditation_log: {
        Row: {
          day: string
          id: string
          seconds: number
          track_id: string
          user_id: string
        }
        ComputedFields: never
        Insert: {
          day?: string
          id?: string
          seconds?: number
          track_id: string
          user_id?: string
        }
        Update: {
          day?: string
          id?: string
          seconds?: number
          track_id?: string
          user_id?: string
        }
        Relationships: []
      }
      meditation_tracks: {
        Row: {
          active: boolean
          artist: string
          builtin: boolean
          created_at: string
          id: string
          minutes: number
          sort: number
          title: string
          url: string
        }
        ComputedFields: never
        Insert: {
          active?: boolean
          artist?: string
          builtin?: boolean
          created_at?: string
          id: string
          minutes?: number
          sort?: number
          title?: string
          url?: string
        }
        Update: {
          active?: boolean
          artist?: string
          builtin?: boolean
          created_at?: string
          id?: string
          minutes?: number
          sort?: number
          title?: string
          url?: string
        }
        Relationships: []
      }
      memory_verses: {
        Row: {
          book: number
          chapter: number
          created_at: string
          due_at: string
          ease: number
          id: string
          interval_days: number
          reps: number
          stage: number
          text: string
          translation_id: string
          user_id: string
          verse: number
        }
        ComputedFields: never
        Insert: {
          book: number
          chapter: number
          created_at?: string
          due_at?: string
          ease?: number
          id?: string
          interval_days?: number
          reps?: number
          stage?: number
          text: string
          translation_id: string
          user_id?: string
          verse: number
        }
        Update: {
          book?: number
          chapter?: number
          created_at?: string
          due_at?: string
          ease?: number
          id?: string
          interval_days?: number
          reps?: number
          stage?: number
          text?: string
          translation_id?: string
          user_id?: string
          verse?: number
        }
        Relationships: []
      }
      notes: {
        Row: {
          book: number
          chapter: number
          content: string
          created_at: string
          id: string
          updated_at: string
          user_id: string
          verse: number
        }
        ComputedFields: never
        Insert: {
          book: number
          chapter: number
          content: string
          created_at?: string
          id?: string
          updated_at?: string
          user_id?: string
          verse: number
        }
        Update: {
          book?: number
          chapter?: number
          content?: string
          created_at?: string
          id?: string
          updated_at?: string
          user_id?: string
          verse?: number
        }
        Relationships: []
      }
      people: {
        Row: {
          also_called: string[] | null
          birth_year: number | null
          children: string[] | null
          death_year: number | null
          description: string | null
          father: string[] | null
          gender: string | null
          max_year: number | null
          min_year: number | null
          mother: string[] | null
          name: string
          name_meaning: string | null
          name_meaning_fr: string | null
          partners: string[] | null
          siblings: string[] | null
          slug: string
          verse_count: number
        }
        ComputedFields: never
        Insert: {
          also_called?: string[] | null
          birth_year?: number | null
          children?: string[] | null
          death_year?: number | null
          description?: string | null
          father?: string[] | null
          gender?: string | null
          max_year?: number | null
          min_year?: number | null
          mother?: string[] | null
          name: string
          name_meaning?: string | null
          name_meaning_fr?: string | null
          partners?: string[] | null
          siblings?: string[] | null
          slug: string
          verse_count?: number
        }
        Update: {
          also_called?: string[] | null
          birth_year?: number | null
          children?: string[] | null
          death_year?: number | null
          description?: string | null
          father?: string[] | null
          gender?: string | null
          max_year?: number | null
          min_year?: number | null
          mother?: string[] | null
          name?: string
          name_meaning?: string | null
          name_meaning_fr?: string | null
          partners?: string[] | null
          siblings?: string[] | null
          slug?: string
          verse_count?: number
        }
        Relationships: []
      }
      places: {
        Row: {
          comment: string | null
          description: string | null
          feature_type: string | null
          lat: number | null
          lon: number | null
          name: string
          name_meaning: string | null
          name_meaning_fr: string | null
          slug: string
          verse_count: number
        }
        ComputedFields: never
        Insert: {
          comment?: string | null
          description?: string | null
          feature_type?: string | null
          lat?: number | null
          lon?: number | null
          name: string
          name_meaning?: string | null
          name_meaning_fr?: string | null
          slug: string
          verse_count?: number
        }
        Update: {
          comment?: string | null
          description?: string | null
          feature_type?: string | null
          lat?: number | null
          lon?: number | null
          name?: string
          name_meaning?: string | null
          name_meaning_fr?: string | null
          slug?: string
          verse_count?: number
        }
        Relationships: []
      }
      prayers: {
        Row: {
          category: string
          content: string
          created_at: string
          id: string
          prayed_on: string
          remind_at: string | null
          status: string
          title: string
          updated_at: string
          user_id: string
        }
        ComputedFields: never
        Insert: {
          category?: string
          content?: string
          created_at?: string
          id?: string
          prayed_on?: string
          remind_at?: string | null
          status?: string
          title?: string
          updated_at?: string
          user_id?: string
        }
        Update: {
          category?: string
          content?: string
          created_at?: string
          id?: string
          prayed_on?: string
          remind_at?: string | null
          status?: string
          title?: string
          updated_at?: string
          user_id?: string
        }
        Relationships: []
      }
      projection_sessions: {
        Row: {
          active: boolean
          code: string
          expires_at: string
          frame: NonNullable<Json>
          id: string
          owner_id: string
          revision: number
          updated_at: string
          viewer_id: string
        }
        ComputedFields: never
        Insert: {
          active?: boolean
          code: string
          expires_at?: string
          frame: NonNullable<Json>
          id?: string
          owner_id: string
          revision?: number
          updated_at?: string
          viewer_id?: string
        }
        Update: {
          active?: boolean
          code?: string
          expires_at?: string
          frame?: NonNullable<Json>
          id?: string
          owner_id?: string
          revision?: number
          updated_at?: string
          viewer_id?: string
        }
        Relationships: []
      }
      quiz_progress: {
        Row: {
          data: NonNullable<Json>
          updated_at: string
          user_id: string
        }
        ComputedFields: never
        Insert: {
          data?: NonNullable<Json>
          updated_at?: string
          user_id?: string
        }
        Update: {
          data?: NonNullable<Json>
          updated_at?: string
          user_id?: string
        }
        Relationships: []
      }
      reading_log: {
        Row: {
          book: number
          chapter: number
          created_at: string
          day: string
          id: string
          seconds: number
          user_id: string
        }
        ComputedFields: never
        Insert: {
          book: number
          chapter: number
          created_at?: string
          day?: string
          id?: string
          seconds?: number
          user_id?: string
        }
        Update: {
          book?: number
          chapter?: number
          created_at?: string
          day?: string
          id?: string
          seconds?: number
          user_id?: string
        }
        Relationships: []
      }
      reading_plans: {
        Row: {
          completed: number[]
          created_at: string
          days: NonNullable<Json>
          id: string
          thread_id: string | null
          title: string
          updated_at: string
          user_id: string
        }
        ComputedFields: never
        Insert: {
          completed?: number[]
          created_at?: string
          days?: NonNullable<Json>
          id?: string
          thread_id?: string | null
          title?: string
          updated_at?: string
          user_id?: string
        }
        Update: {
          completed?: number[]
          created_at?: string
          days?: NonNullable<Json>
          id?: string
          thread_id?: string | null
          title?: string
          updated_at?: string
          user_id?: string
        }
        Relationships: []
      }
      reading_progress: {
        Row: {
          book: number
          chapter: number
          translation_id: string
          updated_at: string
          user_id: string
          verse: number
        }
        ComputedFields: never
        Insert: {
          book: number
          chapter: number
          translation_id: string
          updated_at?: string
          user_id?: string
          verse?: number
        }
        Update: {
          book?: number
          chapter?: number
          translation_id?: string
          updated_at?: string
          user_id?: string
          verse?: number
        }
        Relationships: []
      }
      strongs: {
        Row: {
          definition: string | null
          definition_fr: string | null
          derivation: string | null
          derivation_fr: string | null
          i18n: NonNullable<Json>
          id: string
          kjv_def: string | null
          kjv_def_fr: string | null
          lang: string
          lemma: string | null
          occurrences: number
          pronunciation: string | null
          translit: string | null
        }
        ComputedFields: never
        Insert: {
          definition?: string | null
          definition_fr?: string | null
          derivation?: string | null
          derivation_fr?: string | null
          i18n?: NonNullable<Json>
          id: string
          kjv_def?: string | null
          kjv_def_fr?: string | null
          lang: string
          lemma?: string | null
          occurrences?: number
          pronunciation?: string | null
          translit?: string | null
        }
        Update: {
          definition?: string | null
          definition_fr?: string | null
          derivation?: string | null
          derivation_fr?: string | null
          i18n?: NonNullable<Json>
          id?: string
          kjv_def?: string | null
          kjv_def_fr?: string | null
          lang?: string
          lemma?: string | null
          occurrences?: number
          pronunciation?: string | null
          translit?: string | null
        }
        Relationships: []
      }
      study_activity_log: {
        Row: {
          count: number
          day: string
          id: string
          kind: string
          updated_at: string
          user_id: string
        }
        ComputedFields: never
        Insert: {
          count?: number
          day?: string
          id?: string
          kind: string
          updated_at?: string
          user_id: string
        }
        Update: {
          count?: number
          day?: string
          id?: string
          kind?: string
          updated_at?: string
          user_id?: string
        }
        Relationships: []
      }
      subscriptions: {
        Row: {
          current_period_end: string | null
          plan: string
          provider: string
          status: string
          updated_at: string
          user_id: string
        }
        ComputedFields: never
        Insert: {
          current_period_end?: string | null
          plan?: string
          provider?: string
          status?: string
          updated_at?: string
          user_id: string
        }
        Update: {
          current_period_end?: string | null
          plan?: string
          provider?: string
          status?: string
          updated_at?: string
          user_id?: string
        }
        Relationships: []
      }
      support_questions: {
        Row: {
          created_at: string
          email: string
          id: string
          message: string
          replied_at: string | null
          reply: string | null
          status: string
          subject: string
          user_id: string
        }
        ComputedFields: never
        Insert: {
          created_at?: string
          email?: string
          id?: string
          message: string
          replied_at?: string | null
          reply?: string | null
          status?: string
          subject: string
          user_id?: string
        }
        Update: {
          created_at?: string
          email?: string
          id?: string
          message?: string
          replied_at?: string | null
          reply?: string | null
          status?: string
          subject?: string
          user_id?: string
        }
        Relationships: []
      }
      translations: {
        Row: {
          has_strongs: boolean
          id: string
          language: string
          license: string
          name: string
          published: boolean
          sort: number
          source_url: string | null
        }
        ComputedFields: never
        Insert: {
          has_strongs?: boolean
          id: string
          language: string
          license: string
          name: string
          published?: boolean
          sort?: number
          source_url?: string | null
        }
        Update: {
          has_strongs?: boolean
          id?: string
          language?: string
          license?: string
          name?: string
          published?: boolean
          sort?: number
          source_url?: string | null
        }
        Relationships: []
      }
      user_roles: {
        Row: {
          id: string
          role: Database["public"]["Enums"]["app_role"]
          user_id: string
        }
        ComputedFields: never
        Insert: {
          id?: string
          role: Database["public"]["Enums"]["app_role"]
          user_id: string
        }
        Update: {
          id?: string
          role?: Database["public"]["Enums"]["app_role"]
          user_id?: string
        }
        Relationships: []
      }
      verse_revisions: {
        Row: {
          book: number
          chapter: number
          created_at: string
          editor_id: string
          id: string
          new_text: string
          old_text: string | null
          reason: string
          translation_id: string
          verse: number
        }
        ComputedFields: never
        Insert: {
          book: number
          chapter: number
          created_at?: string
          editor_id: string
          id?: string
          new_text: string
          old_text?: string | null
          reason?: string
          translation_id: string
          verse: number
        }
        Update: {
          book?: number
          chapter?: number
          created_at?: string
          editor_id?: string
          id?: string
          new_text?: string
          old_text?: string | null
          reason?: string
          translation_id?: string
          verse?: number
        }
        Relationships: []
      }
      verse_strongs: {
        Row: {
          book: number
          chapter: number
          strong_id: string
          verse: number
          word: string
        }
        ComputedFields: never
        Insert: {
          book: number
          chapter: number
          strong_id: string
          verse: number
          word: string
        }
        Update: {
          book?: number
          chapter?: number
          strong_id?: string
          verse?: number
          word?: string
        }
        Relationships: []
      }
      verses: {
        Row: {
          book: number
          chapter: number
          text: string
          translation_id: string
          verse: number
        }
        ComputedFields: never
        Insert: {
          book: number
          chapter: number
          text: string
          translation_id: string
          verse: number
        }
        Update: {
          book?: number
          chapter?: number
          text?: string
          translation_id?: string
          verse?: number
        }
        Relationships: [
          {
            foreignKeyName: "verses_translation_id_fkey"
            columns: ["translation_id"]
            isOneToOne: false
            referencedRelation: "translations"
            referencedColumns: ["id"]
          },
        ]
      }
    }
    Views: {
      [_ in never]: never
    }
    Functions: {
      begin_live_video: { Args: { p_room: string }; Returns: string }
      call_can_end: {
        Args: { p_room: string; p_user: string }
        Returns: boolean
      }
      call_pick_parent: {
        Args: { p_avoid: string; p_room: string; p_user: string }
        Returns: string
      }
      call_sync: { Args: { p_avoid?: string; p_room: string }; Returns: Json }
      can_read_community_media: { Args: { p_name: string }; Returns: boolean }
      can_use_live_voice: {
        Args: { p_name: string; p_write: boolean }
        Returns: boolean
      }
      close_live_video: { Args: { p_peer: string }; Returns: boolean }
      community_active_session: { Args: { p_community: string }; Returns: Json }
      community_can_post: {
        Args: { p_community: string; p_role: string }
        Returns: boolean
      }
      community_history_start: {
        Args: { p_community: string; p_user: string }
        Returns: string
      }
      community_incoming: { Args: Record<PropertyKey, never>; Returns: Json }
      community_invite: { Args: { p_code: string }; Returns: Json }
      community_stats_summary: { Args: { period?: string }; Returns: Json }
      community_sync: {
        Args: { p_after: string; p_community: string }
        Returns: Json
      }
      create_call_room: {
        Args: { p_listed: boolean; p_title: string }
        Returns: Json
      }
      create_community: {
        Args: {
          p_avatar: string
          p_description: string
          p_name: string
          p_photo?: string
          p_user_avatar: string
          p_user_name: string
        }
        Returns: Json
      }
      create_live_room: {
        Args: { p_listed?: boolean; p_title: string }
        Returns: Json
      }
      current_live_audience: {
        Args: { p_room: string }
        Returns: {
          display_name: string
          role: string
          user_id: string
        }[]
      }
      decide_live_member: {
        Args: {
          p_role?: string
          p_room: string
          p_status: string
          p_user: string
        }
        Returns: boolean
      }
      discover_communities: {
        Args: { p_after?: string; p_query?: string }
        Returns: {
          avatar: string
          description: string
          id: string
          invite_code: string
          members: number
          name: string
          on_air: boolean
        }[]
      }
      discover_live_rooms: {
        Args: { p_after?: string; p_query?: string }
        Returns: {
          code: string
          community_name: string
          id: string
          title: string
        }[]
      }
      edit_community_message: {
        Args: { p_body: string; p_message: string }
        Returns: Json
      }
      edit_live_message: {
        Args: { p_body: string; p_message: string }
        Returns: boolean
      }
      has_role: {
        Args: {
          _role: Database["public"]["Enums"]["app_role"]
          _user_id: string
        }
        Returns: boolean
      }
      hidden_builtin_tracks: {
        Args: Record<PropertyKey, never>
        Returns: {
          id: string
        }[]
      }
      is_live_member: { Args: { _room: string }; Returns: boolean }
      is_live_owner: { Args: { _room: string }; Returns: boolean }
      is_live_regie: { Args: { _room: string }; Returns: boolean }
      is_staff: { Args: { _user_id: string }; Returns: boolean }
      join_call: {
        Args: { p_avatar: string; p_code: string; p_name: string }
        Returns: string
      }
      join_community: {
        Args: { p_avatar: string; p_code: string; p_name: string }
        Returns: string
      }
      join_live_by_code: {
        Args: { p_code: string; p_name?: string }
        Returns: string
      }
      leave_call: { Args: { p_room: string }; Returns: boolean }
      leave_community: { Args: { p_community: string }; Returns: boolean }
      list_open_calls: {
        Args: Record<PropertyKey, never>
        Returns: {
          code: string
          created_at: string
          host_name: string
          id: string
          mine: boolean
          people: number
          title: string
        }[]
      }
      list_open_lives: {
        Args: Record<PropertyKey, never>
        Returns: {
          created_at: string
          id: string
          my_status: string
          status: string
          title: string
        }[]
      }
      manage_community_member: {
        Args: { p_action: string; p_community: string; p_user: string }
        Returns: boolean
      }
      moderate_call: {
        Args: { p_action: string; p_room: string; p_user: string }
        Returns: boolean
      }
      my_communities: { Args: Record<PropertyKey, never>; Returns: Json }
      open_community_voice: { Args: { p_message: string }; Returns: boolean }
      post_community_file: {
        Args: {
          p_caption: string
          p_community: string
          p_height: number
          p_kind: string
          p_name: string
          p_path: string
          p_view_once: boolean
          p_width: number
        }
        Returns: Json
      }
      post_community_message: {
        Args: { p_body: string; p_community: string; p_kind: string }
        Returns: Json
      }
      post_community_verse: {
        Args: {
          p_book: number
          p_chapter: number
          p_community: string
          p_translation: string
          p_verse: number
        }
        Returns: Json
      }
      post_community_voice: {
        Args: {
          p_community: string
          p_path: string
          p_peaks: Json
          p_seconds: number
          p_view_once: boolean
        }
        Returns: Json
      }
      publish_projection_frame: {
        Args: { p_frame: Json; p_id: string }
        Returns: boolean
      }
      push_live_control: {
        Args: { p_preview: Json; p_program: Json; p_room: string }
        Returns: number
      }
      read_projection_session: { Args: { p_key: string }; Returns: Json }
      rename_live_room: {
        Args: { p_room: string; p_title: string }
        Returns: boolean
      }
      request_live_access: {
        Args: { p_name?: string; p_room: string }
        Returns: string
      }
      save_live_standby: {
        Args: { p_room: string; p_standby: Json }
        Returns: boolean
      }
      search_verses: {
        Args: { lim?: number; q: string; tr: string }
        Returns: {
          book: number
          chapter: number
          text: string
          verse: number
        }[]
      }
      send_call_signal: {
        Args: { p_kind: string; p_payload: Json; p_room: string; p_to: string }
        Returns: boolean
      }
      send_live_voice: {
        Args: {
          p_avatar: string
          p_name: string
          p_path: string
          p_peaks: Json
          p_room: string
          p_seconds: number
        }
        Returns: Json
      }
      set_call_music: {
        Args: { p_on: boolean; p_room: string }
        Returns: boolean
      }
      set_call_state: {
        Args: { p_hand: boolean; p_mic: boolean; p_room: string }
        Returns: boolean
      }
      set_community_permissions: {
        Args: {
          p_community: string
          p_members_edit_info: boolean
          p_only_admins_post: boolean
        }
        Returns: boolean
      }
      set_live_regie: {
        Args: { p_on: boolean; p_room: string; p_user: string }
        Returns: boolean
      }
      set_live_status: {
        Args: { p_room: string; p_status: string }
        Returns: boolean
      }
      start_community_session: {
        Args: { p_community: string; p_kind: string; p_room: string }
        Returns: Json
      }
      start_projection_session: { Args: { p_frame: Json }; Returns: Json }
      stop_projection_session: { Args: { p_id: string }; Returns: boolean }
      strong_book_stats: {
        Args: { sid: string }
        Returns: {
          book: number
          n: number
        }[]
      }
      strong_word_stats: {
        Args: { sid: string }
        Returns: {
          n: number
          word: string
        }[]
      }
      sync_activity_event: { Args: { event: Json }; Returns: boolean }
      touch_live_presence: {
        Args: { p_leave?: boolean; p_room: string; p_session: string }
        Returns: boolean
      }
      update_community: {
        Args: {
          p_avatar: string
          p_community: string
          p_description: string
          p_name: string
          p_photo?: string
        }
        Returns: boolean
      }
      user_community_ids: {
        Args: Record<PropertyKey, never>
        Returns: string[]
      }
      write_live_video: {
        Args: { p_description: Json; p_peer: string }
        Returns: boolean
      }
    }
    Enums: {
      app_role:
        | "admin"
        | "moderator"
        | "user"
        | "super_admin"
        | "content_manager"
    }
    CompositeTypes: {
      [_ in never]: never
    }
  }
}

type DatabaseWithoutInternals = Omit<Database, "__InternalSupabase">

type DefaultSchema = DatabaseWithoutInternals[Extract<keyof Database, "public">]

export type Tables<
  DefaultSchemaTableNameOrOptions extends
    | keyof (DefaultSchema["Tables"] & DefaultSchema["Views"])
    | { schema: keyof DatabaseWithoutInternals },
  TableName extends (DefaultSchemaTableNameOrOptions extends {
    schema: keyof DatabaseWithoutInternals
  }
    ? keyof (DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions["schema"]]["Tables"] &
        DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions["schema"]]["Views"])
    : never) = never,
> = DefaultSchemaTableNameOrOptions extends {
  schema: keyof DatabaseWithoutInternals
}
  ? (DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions["schema"]]["Tables"] &
      DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions["schema"]]["Views"])[TableName] extends {
      Row: infer R
    }
    ? R
    : never
  : DefaultSchemaTableNameOrOptions extends keyof (DefaultSchema["Tables"] &
        DefaultSchema["Views"])
    ? (DefaultSchema["Tables"] &
        DefaultSchema["Views"])[DefaultSchemaTableNameOrOptions] extends {
        Row: infer R
      }
      ? R
      : never
    : never

export type TablesInsert<
  DefaultSchemaTableNameOrOptions extends
    | keyof DefaultSchema["Tables"]
    | { schema: keyof DatabaseWithoutInternals },
  TableName extends (DefaultSchemaTableNameOrOptions extends {
    schema: keyof DatabaseWithoutInternals
  }
    ? keyof DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions["schema"]]["Tables"]
    : never) = never,
> = DefaultSchemaTableNameOrOptions extends {
  schema: keyof DatabaseWithoutInternals
}
  ? DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions["schema"]]["Tables"][TableName] extends {
      Insert: infer I
    }
    ? I
    : never
  : DefaultSchemaTableNameOrOptions extends keyof DefaultSchema["Tables"]
    ? DefaultSchema["Tables"][DefaultSchemaTableNameOrOptions] extends {
        Insert: infer I
      }
      ? I
      : never
    : never

export type TablesUpdate<
  DefaultSchemaTableNameOrOptions extends
    | keyof DefaultSchema["Tables"]
    | { schema: keyof DatabaseWithoutInternals },
  TableName extends (DefaultSchemaTableNameOrOptions extends {
    schema: keyof DatabaseWithoutInternals
  }
    ? keyof DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions["schema"]]["Tables"]
    : never) = never,
> = DefaultSchemaTableNameOrOptions extends {
  schema: keyof DatabaseWithoutInternals
}
  ? DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions["schema"]]["Tables"][TableName] extends {
      Update: infer U
    }
    ? U
    : never
  : DefaultSchemaTableNameOrOptions extends keyof DefaultSchema["Tables"]
    ? DefaultSchema["Tables"][DefaultSchemaTableNameOrOptions] extends {
        Update: infer U
      }
      ? U
      : never
    : never

export type Enums<
  DefaultSchemaEnumNameOrOptions extends
    | keyof DefaultSchema["Enums"]
    | { schema: keyof DatabaseWithoutInternals },
  EnumName extends (DefaultSchemaEnumNameOrOptions extends {
    schema: keyof DatabaseWithoutInternals
  }
    ? keyof DatabaseWithoutInternals[DefaultSchemaEnumNameOrOptions["schema"]]["Enums"]
    : never) = never,
> = DefaultSchemaEnumNameOrOptions extends {
  schema: keyof DatabaseWithoutInternals
}
  ? DatabaseWithoutInternals[DefaultSchemaEnumNameOrOptions["schema"]]["Enums"][EnumName]
  : DefaultSchemaEnumNameOrOptions extends keyof DefaultSchema["Enums"]
    ? DefaultSchema["Enums"][DefaultSchemaEnumNameOrOptions]
    : never

export type CompositeTypes<
  PublicCompositeTypeNameOrOptions extends
    | keyof DefaultSchema["CompositeTypes"]
    | { schema: keyof DatabaseWithoutInternals },
  CompositeTypeName extends (PublicCompositeTypeNameOrOptions extends {
    schema: keyof DatabaseWithoutInternals
  }
    ? keyof DatabaseWithoutInternals[PublicCompositeTypeNameOrOptions["schema"]]["CompositeTypes"]
    : never) = never,
> = PublicCompositeTypeNameOrOptions extends {
  schema: keyof DatabaseWithoutInternals
}
  ? DatabaseWithoutInternals[PublicCompositeTypeNameOrOptions["schema"]]["CompositeTypes"][CompositeTypeName]
  : PublicCompositeTypeNameOrOptions extends keyof DefaultSchema["CompositeTypes"]
    ? DefaultSchema["CompositeTypes"][PublicCompositeTypeNameOrOptions]
    : never

export const Constants = {
  public: {
    Enums: {
      app_role: [
        "admin",
        "moderator",
        "user",
        "super_admin",
        "content_manager",
      ],
    },
  },
} as const
