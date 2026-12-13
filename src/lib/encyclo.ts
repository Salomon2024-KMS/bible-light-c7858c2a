import { queryOptions } from "@tanstack/react-query";
import { supabase } from "@/integrations/supabase/client";
import { kvGet } from "@/lib/offline";
import { matchesBiblicalName } from "@/lib/biblical-names";
const offline = () => typeof navigator !== "undefined" && !navigator.onLine;

export type Person = {
  slug: string; name: string; gender: string | null; birth_year: number | null; death_year: number | null;
  min_year: number | null; max_year: number | null; also_called: string[] | null; father: string[] | null;
  mother: string[] | null; children: string[] | null; siblings: string[] | null; partners: string[] | null;
  description: string | null; verse_count: number; name_meaning?: string | null; name_meaning_fr?: string | null;
};
export type Place = { slug: string; name: string; lat: number | null; lon: number | null; feature_type: string | null; comment: string | null; description: string | null; verse_count: number; name_meaning?: string | null; name_meaning_fr?: string | null };
export type BEvent = { id: number; title: string; start_year: number | null; duration: string | null; sort_key: number | null; participants: string[] | null; places: string[] | null; book: number | null; chapter: number | null; verse: number | null };
export type Loc = { book: number; chapter: number; verse: number };

export const formatYear = (y: number | null | undefined, bc: string, ad: string) =>
  y == null ? "—" : y < 0 ? `${Math.abs(y)} ${bc}` : `${y} ${ad}`;

export const peopleSearchQuery = (q: string) =>
  queryOptions({
    queryKey: ["people", "search", "bilingual-v1"],
    queryFn: async () => {
      const local = async () => {
        const all = (await kvGet<Person[]>("people")) ?? [];
        return all.sort((a, b) => b.verse_count - a.verse_count);
      };
      if (offline()) { const l = await local(); if (l.length) return l; }
      const rows: Pick<Person, "slug" | "name" | "gender" | "birth_year" | "death_year" | "verse_count" | "name_meaning" | "name_meaning_fr">[] = [];
      // Cache the complete lightweight index once; filtering never sends French text to an English-only column.
      for (let from = 0; ; from += 1000) {
        const { data, error } = await supabase.from("people")
          .select("slug,name,gender,birth_year,death_year,verse_count,name_meaning,name_meaning_fr")
          .order("verse_count", { ascending: false }).order("slug").range(from, from + 999);
        if (error) { const l = await local(); if (l.length) return l; throw error; }
        rows.push(...(data ?? []));
        if (!data || data.length < 1000) break;
      }
      return rows;
    },
    select: (rows) => rows.filter((person) => matchesBiblicalName(person.name, q)).slice(0, 60),
  });

export const personQuery = (slug: string) =>
  queryOptions({
    queryKey: ["person", slug],
    queryFn: async () => {
      const localPerson = async () => {
        const all = (await kvGet<Person[]>("people")) ?? [];
        const p = all.find((x) => x.slug === slug);
        if (!p) return null;
        const rel = new Set([...(p.father ?? []), ...(p.mother ?? []), ...(p.children ?? []), ...(p.siblings ?? []), ...(p.partners ?? [])]);
        const [vs, ev] = await Promise.all([
          supabase.from("entity_verses").select("book,chapter,verse").eq("kind", "person").eq("slug", slug).order("book").order("chapter").order("verse").limit(300).then((r) => r.data ?? [], () => []),
          supabase.from("events").select("*").contains("participants", [slug]).order("sort_key").then((r) => r.data ?? [], () => []),
        ]);
        return { person: p, nameOf: Object.fromEntries(all.filter((x) => rel.has(x.slug)).map((x) => [x.slug, x.name])), verses: vs as Loc[], events: ev as BEvent[] };
      };
      if (offline()) { const l = await localPerson(); if (l) return l; }
      const { data, error } = await supabase.from("people").select("*").eq("slug", slug).maybeSingle();
      if (error) { const l = await localPerson(); if (l) return l; throw error; }
      if (!data) return null;
      const p = data as Person;
      const rel = [...(p.father ?? []), ...(p.mother ?? []), ...(p.children ?? []), ...(p.siblings ?? []), ...(p.partners ?? [])];
      const [names, verses, events] = await Promise.all([
        rel.length ? supabase.from("people").select("slug,name").in("slug", rel) : Promise.resolve({ data: [] }),
        supabase.from("entity_verses").select("book,chapter,verse").eq("kind", "person").eq("slug", slug).order("book").order("chapter").order("verse").limit(300),
        supabase.from("events").select("*").contains("participants", [slug]).order("sort_key"),
      ]);
      const nameOf = Object.fromEntries(((names.data ?? []) as { slug: string; name: string }[]).map((n) => [n.slug, n.name]));
      return { person: p, nameOf, verses: (verses.data ?? []) as Loc[], events: (events.data ?? []) as BEvent[] };
    },
  });

export const placesQuery = queryOptions({
  queryKey: ["places"],
  queryFn: async () => {
    const local = async () => ((await kvGet<Place[]>("places")) ?? []).sort((a, b) => b.verse_count - a.verse_count);
    if (offline()) { const l = await local(); if (l.length) return l; }
    const { data, error } = await supabase.from("places").select("slug,name,lat,lon,feature_type,comment,verse_count").order("verse_count", { ascending: false }).limit(1300);
    if (error) { const l = await local(); if (l.length) return l; throw error; }
    return data as Omit<Place, "description">[];
  },
});

export const placeQuery = (slug: string) =>
  queryOptions({
    queryKey: ["place", slug],
    queryFn: async () => {
      const localPlace = async () => {
        const p = ((await kvGet<Place[]>("places")) ?? []).find((x) => x.slug === slug);
        if (!p) return null;
        const vs = await supabase.from("entity_verses").select("book,chapter,verse").eq("kind", "place").eq("slug", slug).order("book").order("chapter").order("verse").limit(300).then((r) => r.data ?? [], () => []);
        return { place: p, verses: vs as Loc[] };
      };
      if (offline()) { const l = await localPlace(); if (l) return l; }
      const { data, error } = await supabase.from("places").select("*").eq("slug", slug).maybeSingle();
      if (error) { const l = await localPlace(); if (l) return l; throw error; }
      if (!data) return null;
      const { data: verses } = await supabase.from("entity_verses").select("book,chapter,verse").eq("kind", "place").eq("slug", slug).order("book").order("chapter").order("verse").limit(300);
      return { place: data as Place, verses: (verses ?? []) as Loc[] };
    },
  });

export const eventsQuery = queryOptions({
  queryKey: ["events"],
  queryFn: async () => {
    const { data, error } = await supabase.from("events").select("*").order("sort_key");
    if (error) throw error;
    return data as BEvent[];
  },
});

export const chapterEntitiesQuery = (book: number, chapter: number) =>
  queryOptions({
    queryKey: ["chapter-entities", book, chapter],
    queryFn: async () => {
      const { data } = await supabase.from("entity_verses").select("kind,slug").eq("book", book).eq("chapter", chapter).limit(1000);
      const pick = (k: string) => [...new Set((data ?? []).filter((d) => d.kind === k).map((d) => d.slug as string))];
      const ps = pick("person"), ls = pick("place"), es = pick("event").map(Number);
      const [p, l, e] = await Promise.all([
        ps.length ? supabase.from("people").select("slug,name,verse_count").in("slug", ps).order("verse_count", { ascending: false }) : Promise.resolve({ data: [] }),
        ls.length ? supabase.from("places").select("slug,name,feature_type").in("slug", ls) : Promise.resolve({ data: [] }),
        es.length ? supabase.from("events").select("*").in("id", es).order("sort_key") : Promise.resolve({ data: [] }),
      ]);
      return {
        people: (p.data ?? []) as { slug: string; name: string; verse_count: number }[],
        places: (l.data ?? []) as { slug: string; name: string; feature_type: string | null }[],
        events: (e.data ?? []) as BEvent[],
      };
    },
  });

export const chapterStrongsQuery = (book: number, chapter: number) =>
  queryOptions({
    queryKey: ["chapter-strongs", book, chapter],
    queryFn: async () => {
      const { data } = await supabase.from("verse_strongs").select("strong_id").eq("book", book).eq("chapter", chapter).limit(2000);
      const counts = new Map<string, number>();
      (data ?? []).forEach((d) => counts.set(d.strong_id, (counts.get(d.strong_id) ?? 0) + 1));
      const ids = [...counts.keys()];
      if (!ids.length) return [];
      const { data: s } = await supabase.from("strongs").select("id,lemma,translit,kjv_def,occurrences").in("id", ids.slice(0, 300));
      // Rarer words in the whole Bible that recur here are usually the key words.
      return (s ?? [])
        .map((x) => ({ ...x, here: counts.get(x.id) ?? 0 }))
        .filter((x) => x.occurrences < 3000)
        .sort((a, b) => b.here - a.here || a.occurrences - b.occurrences)
        .slice(0, 30);
    },
  });

export const chapterXrefsQuery = (book: number, chapter: number) =>
  queryOptions({
    queryKey: ["chapter-xrefs", book, chapter],
    queryFn: async () => {
      const { data } = await supabase.from("cross_refs").select("verse,to_book,to_chapter,to_verse,to_verse_end,votes").eq("book", book).eq("chapter", chapter).gte("votes", 10).order("votes", { ascending: false }).limit(60);
      return (data ?? []) as { verse: number; to_book: number; to_chapter: number; to_verse: number; to_verse_end: number | null; votes: number }[];
    },
  });

export type MeaningRow = {
  slug: string;
  name: string;
  name_meaning: string | null;
  name_meaning_fr: string | null;
  verse_count: number;
};

/** All people/places that carry a name meaning (Hitchcock), paginated beyond the 1 000-row API cap. */
const meaningsQueryOptions = (kind: "people" | "places") =>
  queryOptions({
    queryKey: ["meanings", kind],
    queryFn: async () => {
      const rows: MeaningRow[] = [];
      for (let from = 0; from < 6000; from += 1000) {
        const { data, error } = await supabase
          .from(kind)
          .select("slug,name,name_meaning,name_meaning_fr,verse_count")
          .order("verse_count", { ascending: false })
          .range(from, from + 999);
        if (error) throw error;
        rows.push(...((data ?? []) as MeaningRow[]));
        if (!data || data.length < 1000) break;
      }
      return rows;
    },
  });

export const peopleMeaningsQuery = meaningsQueryOptions("people");
export const placeMeaningsQuery = meaningsQueryOptions("places");
