#!/usr/bin/env python3
"""Write the course chapters produced by import-course.py as SQL migrations.

usage: make-sql.py <timestamp prefix> <group name> <slug> [<slug> ...] [--work /tmp/courses]
Book ids are stable (uuid5 of the slug), so re-running replaces a course in place.
"""
import json, sys, os, uuid
args = [a for a in sys.argv[1:] if not a.startswith("--")]
WORK = sys.argv[sys.argv.index("--work") + 1] if "--work" in sys.argv else "/tmp/courses"
if "--work" in sys.argv: args.remove(WORK)
stamp, group, slugs = args[0], args[1], args[2:]
ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), "..", ".."))
def q(s, tag="bl"):
    if s is None: return "null"
    while f"${tag}$" in s: tag += "x"
    return f"${tag}${s}${tag}$"
out = ["-- Cours « Comprendre la Bible » : catégorie course, visibles uniquement dans les disciplines.", ""]
ids = {}
for slug in slugs:
    d = json.load(open(os.path.join(WORK, "out", slug + ".json")))
    bid = str(uuid.uuid5(uuid.NAMESPACE_URL, "bible-light-course:" + slug)); ids[slug] = bid
    out.append(f"insert into public.manual_books (id, title, author, category, description, published, sort) values ('{bid}', {q(d['title'])}, {q(d['author'] or None)}, 'course', {q(d.get('description'))}, true, {int(d['sort'])})\n  on conflict (id) do update set title = excluded.title, author = excluded.author, category = excluded.category, description = excluded.description, published = excluded.published, sort = excluded.sort;")
    out.append(f"delete from public.manual_chapters where book_id = '{bid}';")
    for n, (title, content) in enumerate(d["chapters"], 1):
        out.append(f"insert into public.manual_chapters (id, book_id, number, title, content) values ('{bid}:{n}', '{bid}', {n}, {q(title)}, {q(content)});")
    out.append("")
path = os.path.join(ROOT, "supabase", "migrations", f"{stamp}_courses_{group}.sql")
open(path, "w").write("\n".join(out))
print(path, os.path.getsize(path), json.dumps(ids))
