#!/usr/bin/env python3
"""Load the chapters produced by import-course.py into manual_books / manual_chapters.

usage: load-db.py <slug> [<slug> ...] [--work /tmp/courses]
Needs SUPABASE_URL and SUPABASE_SERVICE_ROLE_KEY in the environment (never hard-coded).
Writes the same rows as the SQL files that make-sql.py puts in supabase/migrations/.
"""
import json, os, sys, uuid, urllib.request, urllib.error
args = sys.argv[1:]
WORK = "/tmp/courses"
if "--work" in args: i = args.index("--work"); WORK = args[i + 1]; del args[i:i + 2]
URL, KEY = os.environ["SUPABASE_URL"].rstrip("/") + "/rest/v1", os.environ["SUPABASE_SERVICE_ROLE_KEY"]
def call(method, path, body=None, prefer="return=minimal"):
    req = urllib.request.Request(URL + path, method=method, data=json.dumps(body).encode() if body is not None else None,
        headers={"apikey": KEY, "Authorization": "Bearer " + KEY, "Content-Type": "application/json", "Prefer": prefer, "User-Agent": "curl/8.5.0"})
    try: urllib.request.urlopen(req, timeout=120).read()
    except urllib.error.HTTPError as e: raise SystemExit(f"{method} {path}: {e.code} {e.read().decode()[:400]}")
for slug in args:
    d = json.load(open(os.path.join(WORK, "out", slug + ".json")))
    bid = str(uuid.uuid5(uuid.NAMESPACE_URL, "bible-light-course:" + slug))
    call("POST", "/manual_books?on_conflict=id", [dict(id=bid, title=d["title"], author=d["author"] or None, category="course", description=d.get("description"), published=True, sort=d["sort"])], "resolution=merge-duplicates,return=minimal")
    call("DELETE", f"/manual_chapters?book_id=eq.{bid}")
    rows = [dict(id=f"{bid}:{n}", book_id=bid, number=n, title=t, content=c) for n, (t, c) in enumerate(d["chapters"], 1)]
    for i in range(0, len(rows), 8): call("POST", "/manual_chapters", rows[i:i + 8])
    print(slug, bid, len(rows))
