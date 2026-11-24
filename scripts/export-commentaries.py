"""Bundle the three public-domain commentaries (HelloAO) for the offline Android shell.
Output: capacitor-shell/data/commentaries/<id>/<book 1-66>.json.gz = {"<chapter>": [[verse, text], ...]}"""
import gzip, json, os, requests
from concurrent.futures import ThreadPoolExecutor

CODES = "GEN EXO LEV NUM DEU JOS JDG RUT 1SA 2SA 1KI 2KI 1CH 2CH EZR NEH EST JOB PSA PRO ECC SNG ISA JER LAM EZK DAN HOS JOL AMO OBA JON MIC NAM HAB ZEP HAG ZEC MAL MAT MRK LUK JHN ACT ROM 1CO 2CO GAL EPH PHP COL 1TH 2TH 1TI 2TI TIT PHM HEB JAS 1PE 2PE 1JN 2JN 3JN JUD REV".split()
IDS = ["matthew-henry", "jamieson-fausset-brown", "adam-clarke"]
OUT = "capacitor-shell/data/commentaries"
S = requests.Session()

def flat(c):
    if isinstance(c, str): return c
    if isinstance(c, list): return " ".join(flat(x) for x in c)
    if isinstance(c, dict): return c.get("text", "")
    return ""

def chapter(cid, code, n):
    for _ in range(3):
        try:
            r = S.get(f"https://bible.helloao.org/api/c/{cid}/{code}/{n}.json", timeout=30)
            if r.status_code == 404: return None
            r.raise_for_status()
            items = [[x.get("number", 0), " ".join(flat(x.get("content", [])).split())] for x in r.json().get("chapter", {}).get("content", []) if x.get("type") == "verse"]
            return [i for i in items if i[1]]
        except Exception:
            pass
    return None

def book(args):
    cid, num, chapters = args
    code = CODES[num - 1]
    out = {}
    for n in range(1, chapters + 1):
        items = chapter(cid, code, n)
        if items: out[str(n)] = items
    if out:
        with gzip.open(f"{OUT}/{cid}/{num}.json.gz", "wt", encoding="utf-8", compresslevel=9) as f:
            json.dump(out, f, ensure_ascii=False, separators=(",", ":"))
    return cid, num, len(out)

books = json.load(open("capacitor-shell/data/books.json"))["books"]
for cid in IDS: os.makedirs(f"{OUT}/{cid}", exist_ok=True)
jobs = [(cid, b["num"], b["chapters"]) for cid in IDS for b in books]
total = 0
with ThreadPoolExecutor(24) as ex:
    for cid, num, n in ex.map(book, jobs): total += n
print("chapters", total)
