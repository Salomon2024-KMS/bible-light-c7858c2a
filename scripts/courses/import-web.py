#!/usr/bin/env python3
"""Build courses from public-domain texts published as web pages (no PDF).

usage: import-web.py [--work /tmp/courses]
Reads <work>/src/mangenot.md (Wikisource page « Dictionnaire de la Bible/Chronologie biblique », as markdown)
and <work>/stapfer/Pal_*.htm (mediterranee-antique.fr transcription of Stapfer, 1885), then writes
<work>/out/<slug>.json in the same shape as import-course.py, ready for make-sql.py and load-db.py.
Tables are kept as `| a | b |` lines, which RichLesson renders as a table.
"""
import glob, json, os, re, sys
from bs4 import BeautifulSoup

WORK = sys.argv[sys.argv.index("--work") + 1] if "--work" in sys.argv else "/tmp/courses"
MAXC = 40000

def split_long(title, c, notes=""):
    if len(c) <= MAXC: return [(title, c + notes)]
    parts, cur, size = [], [], 0
    for x in c.split("\n\n"):
        if cur and ((size > 22000 and x.startswith("## ")) or size > 34000): parts.append("\n\n".join(cur)); cur, size = [], 0
        cur.append(x); size += len(x)
    parts.append("\n\n".join(cur)); parts[-1] += notes
    return [(f"{title} ({k})", p) for k, p in enumerate(parts, 1)]

def save(slug, title, author, description, sort, discipline, chapters):
    os.makedirs(os.path.join(WORK, "out"), exist_ok=True)
    json.dump(dict(slug=slug, title=title, author=author, description=description, sort=sort, discipline=discipline, chapters=chapters),
              open(os.path.join(WORK, "out", slug + ".json"), "w"), ensure_ascii=False)
    print(slug, len(chapters), sum(len(c) for _, c in chapters))
    for t, c in chapters: print(f"   {len(c):6d} {t[:90]}")

# ---------- Mangenot, « Chronologie biblique » (Dictionnaire de la Bible, Vigouroux, t. II) ----------
def inline(t):
    t = re.sub(r"\[([^\]]*)\]\([^)]*\)", r"\1", t)
    t = re.sub(r"\*\*([^*]+)\*\*", r"\1", t)
    t = re.sub(r"(?<![\w])_([^_]+)_(?![\w])", r"\1", t).replace("\\", "")
    t = re.sub(r"\b([xvi]{2,6})e(siècle)", r"\1e \2", t)
    t = re.sub(r"([a-zé])(Ier|II\b)", r"\1 \2", t)
    return re.sub(r"[ \t\u00a0]+", " ", t).strip()

def mangenot():
    src = open(os.path.join(WORK, "src", "mangenot.md"), encoding="utf-8").read()
    src = src[src.index("**CHRONOLOGIE BIBLIQUE.**"):]
    head = re.compile(r"^\[([IVX]+)\. (?:— )?([^\]]+?)\.?\]\([^)]*\)\s*(?:— )?", re.M)
    marks = list(head.finditer(src)); chapters = []
    spans = [("Introduction", src[:marks[0].start()])] + [
        (f"{m.group(1)}. {inline(m.group(2))}", src[m.end():(marks[i + 1].start() if i + 1 < len(marks) else len(src))]) for i, m in enumerate(marks)]
    for title, body in spans:
        out = []
        for blk in re.split(r"\n\s*\n", body):
            lines = [l for l in blk.split("\n") if l.strip()]
            if not lines: continue
            if all(l.lstrip().startswith("|") for l in lines):
                rows = [[inline(c) for c in l.strip().strip("|").split("|")] for l in lines]
                rows = [r for r in rows if any(r) and not all(re.fullmatch(r"-+", c or "-") for c in r)]
                if len(rows) == 1: out.append(" — ".join(c for c in rows[0] if c))
                elif rows: out.append("\n".join("| " + " | ".join(r) + " |" for r in rows))
            else:
                t = inline(" ".join(l.strip() for l in lines))
                if t: out.append(t)
        if out and title == "Introduction": out[0] = re.sub(r"^CHRONOLOGIE BIBLIQUE\. — ", "", out[0])
        chapters += split_long(title, "\n\n".join(out))
    save("chronologie-biblique-mangenot", "Chronologie biblique", "Eugène Mangenot — Dictionnaire de la Bible (F. Vigouroux)",
         "Article « Chronologie biblique » du Dictionnaire de la Bible de F. Vigouroux (Letouzey et Ané, t. II). Texte du domaine public, transcription Wikisource.",
         1320, "chronologie", chapters)

# ---------- Stapfer, « La Palestine au temps de Jésus-Christ » (1885) ----------
def txt(el): return re.sub(r"\s+", " ", el.get_text(" ")).replace(" ,", ",").replace(" .", ".").strip()

def stapfer():
    chapters = []
    for f in sorted(glob.glob(os.path.join(WORK, "stapfer", "Pal_*.htm"))):
        n = int(re.search(r"Pal_(\d+)", f).group(1))
        if n in (0, 3): continue  # table of contents, bibliography
        soup = BeautifulSoup(open(f, "rb").read().decode("cp1252", "ignore"), "lxml")
        notes = []
        for d in soup.find_all("div", style=re.compile("mso-element:\\s*endnote(?!-list)")):
            t = re.sub(r"^\[\d+\]\s*", "", txt(d))
            notes.append(f"[{len(notes) + 1}] {t}"); d.decompose()
        for a in soup.find_all("a", href=re.compile(r"^#_edn\d+")):
            a.replace_with(f" [{re.search(r'(\d+)', a['href']).group(1)}]")
        title = {1: "Préface", 2: "Introduction — Les sources de ce livre"}.get(n); out = []
        for el in soup.body.find_all(["h3", "h4", "p"]):
            t = re.sub(r" \[(\d+)\]", r" [\1]", txt(el))
            t = re.sub(r"\s+([,.])", r"\1", t)
            if not t or t == "\u00a0": continue
            if el.name == "h3":
                t = re.sub(r"\.$", "", re.sub(r"\.?\s*—\s*", " — ", t)).replace("PONGE-PILATE", "PONCE-PILATE").replace("PROMULGATI 0N", "PROMULGATION")
                title = title or f"Livre {'I' if n < 200 else 'II'} · {t}"; continue
            if el.name == "h4": out.append("> " + t); continue
            cls = " ".join(el.get("class") or [])
            if "Heading" in cls: out.append("## " + t.rstrip("."))
            elif "Endnote" not in cls: out.append(t)
        ntxt = ("\n\n## Notes\n\n" + "\n".join(notes)) if notes else ""
        chapters += split_long(title or f"Chapitre {n}", "\n\n".join(out), ntxt)
    save("palestine-au-temps-de-jesus-christ-stapfer", "La Palestine au temps de Jésus-Christ", "Edmond Stapfer",
         "Société, famille, habitations, métiers, justice, synagogue et vie religieuse au Ier siècle, d’après le Nouveau Testament, Flavius Josèphe et les Talmuds (Paris, 1885). Texte du domaine public, transcription mediterranee-antique.fr.",
         1350, "sociologie", chapters)

mangenot(); stapfer()
