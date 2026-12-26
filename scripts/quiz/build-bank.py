#!/usr/bin/env python3
"""Builds the offline French banks of the Grand Jeu and of « Qui suis-je ? ».

Source: the question-bank/ and who-bank/ folders of the Bible Strong repository
(https://github.com/smontlouis/bible-strong, apps/world, GPL-3.0), which hold
written-answer questions. This script turns them into four-choice questions:
the three wrong choices are other answers of the same bank with the closest
shape (same kind of thing asked, same wording pattern), or neighbouring numbers.

Usage: python3 scripts/quiz/build-bank.py /path/to/bible-strong/apps/world
"""
import glob, hashlib, json, re, sys, unicodedata
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
SRC = Path(sys.argv[1])
BOOKS = {b["num"]: b["name_fr"] for b in json.load(open(ROOT / "src/data/quiz-books.json"))}
LEVEL = {"easy": 0, "medium": 1, "hard": 2}

def norm(text):
    text = unicodedata.normalize("NFD", text.lower().replace("’", "'"))
    text = "".join(c for c in text if unicodedata.category(c) != "Mn")
    return re.sub(r"[^a-z0-9]+", " ", text).strip()

def stable(*parts):
    return int(hashlib.sha256("|".join(parts).encode()).hexdigest()[:12], 16)

CARD = ["un", "deux", "trois", "quatre", "cinq", "six", "sept", "huit", "neuf", "dix", "onze", "douze",
        "treize", "quatorze", "quinze", "seize", "dix-sept", "dix-huit", "dix-neuf", "vingt", "trente",
        "quarante", "cinquante", "soixante", "soixante-dix", "quatre-vingts", "cent", "mille"]
ORD = ["premier", "deuxième", "troisième", "quatrième", "cinquième", "sixième", "septième", "huitième",
       "neuvième", "dixième", "onzième", "douzième"]
ORD_F = ["première"] + ORD[1:]

def keep_case(model, word):
    return word.capitalize() if model[:1].isupper() else word

def number_variants(answer, seed):
    """Same sentence with a neighbouring number, when the answer is built around one."""
    out = []
    m = re.search(r"\d[\d  ]*", answer)
    if m:
        raw = m.group(0).strip()
        n = int(re.sub(r"\D", "", raw))
        steps = [1, 2, 3, 5, 10] if n < 40 else [10, 20, 50, 100] if n < 1000 else [100, 500, 1000, 2000]
        cands = []
        for s in steps:
            cands += [n + s, n - s]
        cands = [c for c in cands if c > 0 and c != n]
        cands.sort(key=lambda c: stable(seed, str(c)))
        for c in cands:
            shown = f"{c:,}".replace(",", " ") if " " in raw or " " in raw else str(c)
            out.append(answer[:m.start()] + shown + answer[m.start() + len(raw):])
        return out
    tokens = re.split(r"(\s+)", answer)
    for i, tok in enumerate(tokens):
        low = tok.lower().strip(",.")
        for table in (ORD, ORD_F, CARD):
            if low in table:
                # "un"/"une" as an article is not a number.
                if low == "un" and len(tokens) > 1:
                    continue
                idx = table.index(low)
                near = [j for j in range(len(table)) if j != idx]
                near.sort(key=lambda j: (abs(j - idx) > 3, stable(seed, str(j))))
                for j in near[:6]:
                    alt = tokens[:]
                    alt[i] = keep_case(tok, table[j])
                    out.append("".join(alt))
                return out
    return out

ASK = re.compile(r"\b(quel(?:le)?s?|lequel|laquelle)\s+(?:des\s+|est\s+(?:le|la|l')\s*)?([\wéèêàâîôûç'’-]+)", re.I)

def kind(question):
    q = question.lower().replace("’", "'")
    if re.search(r"\bcombien\b|\bquel âge\b", q):
        return "nombre"
    m = ASK.search(q)
    if m:
        return norm(m.group(2)).rstrip("s") or "quel"
    for word in ("qui", "où", "comment", "pourquoi", "quand", "quoi", "que", "qu'"):
        if re.search(rf"(^|\W){re.escape(word)}(\W|$)", q):
            return word
    return "autre"

PERSON = {"homme", "femme", "prophete", "roi", "disciple", "fil", "frere", "fille", "apotre", "juge", "pretre",
          "pere", "mere", "soeur", "compagnon", "serviteur", "reine", "personnage", "ancetre", "chef", "qui", "nom"}
PLACE = {"ville", "pays", "lieu", "montagne", "mont", "region", "fleuve", "ile", "mer", "village", "vallee", "où",
         "province", "endroit", "torrent", "riviere"}

def family(k):
    return "personne" if k in PERSON else "lieu" if k in PLACE else k

def shape(answer):
    words = answer.split()
    first = norm(words[0]) if words else ""
    return {
        "first": first,
        "words": len(words),
        "pair": " et " in answer.lower(),
        "proper": bool(words) and words[0][:1].isupper() and first not in ARTICLES and len(words) <= 3,
    }

ARTICLES = {"le", "la", "les", "l", "un", "une", "des", "du", "de", "d", "a", "au", "aux", "sa", "son", "ses", "leur",
            "leurs", "il", "elle", "ils", "elles", "en", "dans", "sur", "par", "pour", "avec", "comme", "ce", "celui",
            "celle", "ceux", "tous", "toute", "toutes", "tout", "que", "qu", "ne", "se", "sans", "chez", "vers"}

def build_questions():
    rows = []
    for path in sorted(glob.glob(str(SRC / "question-bank/*.json"))):
        rows += json.load(open(path))
    meta = []
    for r in rows:
        fr = r["fr"]
        k = kind(fr["question"])
        meta.append({"row": r, "kind": k, "family": family(k), "shape": shape(fr["answer"]),
                     "norm": norm(fr["answer"]), "aliases": {norm(a) for a in fr.get("aliases", [])}})
    out = []
    for m in meta:
        r, fr = m["row"], m["row"]["fr"]
        answer = fr["answer"].strip()
        taken = {m["norm"]} | m["aliases"]
        choices = []

        def add(text):
            n = norm(text)
            if not n or n in taken or any(n in t or t in n for t in taken if len(t) > 3 and len(n) > 3):
                return
            taken.add(n)
            choices.append(text)

        if m["kind"] == "nombre" or re.search(r"\d", answer):
            for v in number_variants(answer, r["id"]):
                if len(choices) < 3:
                    add(v)
        if len(choices) < 3:
            def score(o):
                s = 0
                if o["kind"] == m["kind"]: s += 6
                elif o["family"] == m["family"]: s += 4
                if o["shape"]["first"] == m["shape"]["first"]: s += 3
                if o["shape"]["proper"] == m["shape"]["proper"]: s += 3
                if o["shape"]["pair"] == m["shape"]["pair"]: s += 3
                s -= 1.5 * abs(o["shape"]["words"] - m["shape"]["words"])
                if o["row"]["testament"] == r["testament"]: s += 1
                if o["row"]["reference"]["book"] == r["reference"]["book"]: s += 1
                return s
            pool = [o for o in meta if o is not m]
            pool.sort(key=lambda o: (-score(o), stable(r["id"], o["row"]["id"])))
            for o in pool:
                if len(choices) >= 3:
                    break
                add(o["row"]["fr"]["answer"].strip())
        ref = r["reference"]
        where = f'{BOOKS[ref["book"]]} {ref["chapter"]}:{ref["verse"]}'
        out.append({"q": fr["question"].strip(), "o": [answer] + choices[:3], "e": f'{where} — {fr["explanation"].strip()}',
                    "d": LEVEL[r["difficulty"]]})
    return out

def build_who():
    out = []
    for path in sorted(glob.glob(str(SRC / "who-bank/*.json"))):
        group = Path(path).name.split("-")[0].replace(".json", "")
        for r in json.load(open(path)):
            clues = sorted(r["clues"], key=lambda c: -c["points"])
            out.append({"k": group, "a": r["fr"]["answer"].strip(), "c": [c["fr"].strip() for c in clues],
                        "e": r["fr"]["explanation"].strip()})
    return out

questions = build_questions()
who = build_who()
assert len(questions) == 1200 and all(len(q["o"]) == 4 for q in questions), "every question needs four choices"
assert len({q["q"] for q in questions}) == 1200
assert all(len(w["c"]) == 4 for w in who)
dump = lambda data, name: (ROOT / "src/data" / name).write_text(json.dumps(data, ensure_ascii=False, separators=(",", ":")) + "\n")
dump(questions, "quiz-bank.json")
dump(who, "who-bank.json")
print("questions", len(questions), "identities", len(who))
