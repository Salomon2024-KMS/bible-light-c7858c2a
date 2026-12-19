#!/usr/bin/env python3
"""Build the offline BJC/BYM bundle from a clone of gitlab.com/anjc/web/bjc-website.

Usage: python3 scripts/export-bjc.py /path/to/bjc-website
Writes public/data/bibles/bjc.json (text, section headings, study notes, book
introductions) and public/data/bjc-dictionary.json, then mirrors both into the
Android shell folders. Licence of the source: CC BY-NC-SA 4.0.
"""
import json, re, shutil, sys
from pathlib import Path
from bs4 import BeautifulSoup

ROOT = Path(__file__).resolve().parent.parent
SRC = Path(sys.argv[1])
TEXTS = SRC / "content/texts/fra_bjc"
ORDER = ("GN EX LV NU DT JS JG RT S1 S2 K1 K2 R1 R2 ER NH ET JB PS PR EC SS IS JR LM EK DN HS JL AM OB JH MC NM HK ZP HG ZC ML "
         "MT MK LK JN AC RM C1 C2 GL EP PP CL H1 H2 T1 T2 TT PM HB JM P1 P2 J1 J2 J3 JD RV").split()
NUM = {code: i + 1 for i, code in enumerate(ORDER)}
assert len(NUM) == 66

def clean(s: str) -> str:
    return re.sub(r"\s+", " ", s.replace("\xa0", " ")).strip()

def tidy(s: str) -> str:
    return re.sub(r"\s+([.,])", r"\1", clean(s))

bible, headings, notes, intros = {}, {}, {}, {}
# info.json lists Hebrew-numbered sections that have no file; the chapter files are the truth.
sections = sorted(m.group(0)[:-5] for m in (re.fullmatch(r"[A-Z][A-Z0-9]\d+\.html", f.name) for f in TEXTS.iterdir()) if m)
for section in sections:
    code, chapter = section[:2], section[2:]
    if code not in NUM: raise SystemExit(f"unknown book code {code}")
    book = str(NUM[code])
    soup = BeautifulSoup((TEXTS / f"{section}.html").read_text("utf-8"), "lxml")
    foot = {f["id"].split("-")[1]: clean(f.select_one(".text").get_text()) for f in soup.select(".footnotes .footnote")}
    intro = soup.select_one("div.is")
    if intro and book not in intros:
        for br in intro.find_all("br"): br.replace_with("\n")
        intros[book] = "\n".join(p for p in (clean(x) for x in intro.get_text().split("\n")) if p)
    verses, ch_head, ch_notes, pending_head, pending_notes = {}, {}, [], [], []
    for el in soup.select("div.p > div.s, div.p span.v"):
        ids = [n["id"].split("-")[1] for n in el.select("span.note")]
        for n in el.select("span.note"): n.decompose()
        if el.name == "div":
            pending_head.append(clean(el.get_text())); pending_notes += ids; continue
        v = int(el["data-id"].split("_")[1])
        verses[v] = tidy((verses.get(v, "") + " " + el.get_text()))
        if pending_head and v not in ch_head: ch_head[v] = " — ".join(h for h in pending_head if h)
        for i in pending_notes + ids:
            if foot.get(i): ch_notes.append([v, foot[i]])
        pending_head, pending_notes = [], []
    arr = [verses.get(i, "") for i in range(1, max(verses) + 1)]
    bible.setdefault(book, {})[chapter] = arr
    if ch_head: headings.setdefault(book, {})[chapter] = {str(k): v for k, v in ch_head.items()}
    if ch_notes: notes.setdefault(book, {})[chapter] = ch_notes

dump = lambda o, p: p.write_text(json.dumps(o, ensure_ascii=False, separators=(",", ":")), "utf-8")
out = ROOT / "public/data/bibles/bjc.json"
dump({"bible": bible, "headings": headings, "notes": notes, "intros": intros}, out)

entries = []
for e in json.loads((SRC / "content/dictionaries/dictionnaire.json").read_text("utf-8-sig"))["data"]:
    soup = BeautifulSoup(e.get("definition", ""), "lxml")
    refs = []
    for r in soup.select(".bibleref"):
        m = re.match(r"([A-Z0-9]{2})(\d+)_(\d+)", r.get("data-id", ""))
        if m and m.group(1) in NUM: refs.append([NUM[m.group(1)], int(m.group(2)), int(m.group(3)), clean(r.get_text())])
    entries.append({"w": clean(e["word"]), "e": clean(BeautifulSoup(e.get("etymology", ""), "lxml").get_text()), "d": clean(soup.get_text()).replace("*", ""), "r": refs})
entries.sort(key=lambda x: x["w"])
dico = ROOT / "public/data/bjc-dictionary.json"
dump(entries, dico)

for base in ("capacitor-shell", "android/app/src/main/assets/public"):
    if (ROOT / base / "data").exists():
        shutil.copy2(out, ROOT / base / "data/bibles/bjc.json")
        shutil.copy2(dico, ROOT / base / "data/bjc-dictionary.json")
print("books", len(bible), "chapters", sum(len(c) for c in bible.values()), "verses", sum(sum(1 for t in a if t) for c in bible.values() for a in c.values()),
      "empty", sum(sum(1 for t in a if not t) for c in bible.values() for a in c.values()),
      "headings", sum(len(v) for c in headings.values() for v in c.values()), "notes", sum(len(v) for c in notes.values() for v in c.values()), "intros", len(intros), "dico", len(entries))
