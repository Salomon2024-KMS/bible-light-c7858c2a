#!/usr/bin/env python3
"""Builds the preaching catalogues used by the app (src/lib/*-videos.json).

Input: the reviewed source lists in docs/emergent/etape-1-predications-et-manifeste/catalogues/
(one row per video, already marked "retenue" or "écartée" with its reason) and
scripts/preaching/titles-fr.json (original French titles; YouTube serves machine-translated
English titles to servers outside French-speaking countries).
Run: python3 scripts/preaching/build-catalog.py
"""
import json, re, unicodedata
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
SRC = ROOT / "docs/emergent/etape-1-predications-et-manifeste/catalogues"
OUT = ROOT / "src/lib"
TITLES = json.loads((Path(__file__).parent / "titles-fr.json").read_text())

def norm(text):
    text = unicodedata.normalize("NFD", text)
    return "".join(c for c in text if unicodedata.category(c) != "Mn").lower()

def kept(name):
    return [v for v in json.loads((SRC / f"{name}.json").read_text()) if v["statut"] == "retenue"]

def row(v, theme, **extra):
    out = {"id": v["id"], "title": " ".join(TITLES.get(v["id"], v["title"]).split()), "source": v["source"].strip()}
    if v.get("duration"): out["duration"] = int(v["duration"])
    out["theme"] = theme
    out.update(extra)
    return out

def classify(title, rules, default):
    t = norm(title)
    for theme, pattern in rules:
        if re.search(pattern, t): return theme
    return default

MYLES = [
    ("family", r"mariage|marie|epou|femme|masculin|\bperes?\b|father|famille|amour|celibat|relation|sex|couple|enfant|divorce|woman|marriage"),
    ("prayer", r"prie|pray|jeun|fasting|adoration|worship|saint[- ]esprit|holy spirit|louange|\bsang\b|blood|resurrection"),
    ("trials", r"epreuve|crise|crisis|tempete|storm|\bpeur|fear|echec|difficult|souffr|victoire|surmont|overcom|adversite|collapse|effondre"),
    ("vision", r"vision|argent|financ|richesse|prosper|gestion|management|planif|\bplan\b|temps|econom|travail|business|dette|invest"),
    ("leadership", r"leader|potentiel|potential|\bdons?\b|gift|\bbut\b|purpose|raison d.etre|destin|changement|change|influen|caractere|character|succes|grandeur|identite|pensee|thought|succession"),
]
MICHAEL = [
    ("prayer", r"prie|pray|interce|jeun|fast|travail"),
    ("spirit", r"saint[- ]esprit|holy spirit|onction|anoint|\bdons\b|gifts?|voice|voix|fire|\bfeu\b|prophet"),
    ("intimacy", r"presence|intimit|walk(ing)? with god|marche(r)? avec|visitation|encounter|rencontre|secret|faim|hunger|meditat|worship|ador|\blove\b|mercy|montagne|mountain"),
    ("warfare", r"combat|battle|autorit|authority|demon|devil|ennemi|enemy|power|puissance|surnaturel|supernatural|deliv|casting|\bwar|victor|dimension|realm"),
]
JACQUES = [
    ("warfare", r"delivr|esprits des eaux|malad|demon|prophet|combat|sorcel"),
    ("prayer", r"prie|chercher dieu|seeking god|jeun|veillee"),
    ("spirit", r"saint[- ]esprit|esprit|onction|\bdons?\b|gifts?|langages|reveil"),
    ("christ", r"christ|jesus|boaz|ephrata|\bble\b|\bvin\b|\bsang\b"),
    ("wisdom", r"sagesse|sophos|metier|travail|livres|destin"),
]
ATHOMS_FIXED = {
    "faith": "MrCEGI-lElk Bx058SWvkaM vIucsvJubB8",
    "salela": "a34eIy9ulgU CVlKOFfpfDU jP1ntBbKx1I GzSaTUUE9Hk 27zmc5CuLks",
    "exousia": "3owEP67ncbQ 1L8v5xy-B60 F_lOS2jlgpg KO66pYkfLlk hrKTs2jrMg0 1ZQx66GtvGE UXnUyY9JFK8 hKGSa1Wusv4 PNE5zP8o-Uk",
    "prophetic": "Y4AS_Vc-U9A VyO6dB0mn_c htCPlQFHd_I",
    "gifts": "B_hBfwJOj2A 3kSDbCkgh9k iVctaly9f1k",
    "message": "DTTSgcuZDn8 92uTxg8q8B4",
    "growth": "gyZIccEH5e8 BuW-ZaEwbuI mzdEwjY-Ys0 5gdYLaa_Udc",
}
ATHOMS = [
    ("salela", r"salela"), ("exousia", r"exousia"),
    ("rebuild", r"rebatir|enracines|gestes barrieres"),
    ("generosity", r"gener|offrandes|dimes|prospere"),
    ("worship", r"adoration|gratitude|thanksgiving|beni |celebrer|culte|service|prosternes|prostrate|bontes de dieu|louange|praise|special week"),
    ("dreams", r"songes?|visions|avertis|langages de dieu"),
    ("prophetic", r"prophe|retour de jes|jesus revient|jesus is coming"),
    ("message", r"notre message|our message"),
    ("bible", r"actes des apotres|definition|termes cles|paraboles"),
    ("gifts", r"saint esprit|dons spirituels"),
    ("faith", r"like moses|like abraham|croix|emmanuel|qui meurt|qui va payer|do not be afraid|higher law|mobeko"),
]
# Rebroadcast channels: the owner asked to keep only recordings published by the hosting church.
REBROADCASTERS = {"Viva Congo TV", "PERLE TV", "CHRIST SAUVEUR TV", "Dalo Ministries Tv"}
ATHOMS_NAME = re.compile(r"athom['’‘]?s?\s+mbuma", re.I)
# Official recordings supplied on 21 December 2026 (durations from the channel listings).
ATHOMS_OFFICIAL = [
    ("S-RR6YvMjVM", "Lomingo | Rehoboth • Special Week • Dr Athom’s MBUMA", "Phila Cité d'Exaucement Tshangu", 9561, False),
    ("XWR2w685Vz8", "Special Week • Jour 1 | Orateur : Athom's MBUMA, Docteur", "Phila Cité d'Exaucement Tshangu", 8349, False),
    ("9ji3uw2UpTk", "Special Week • Jour 2 | Orateur : Athom's MBUMA, Docteur", "Phila Cité d'Exaucement Tshangu", 8543, False),
    ("mzdEwjY-Ys0", "Athom's Mbuma | L’importance de la maturité spirituelle", "Église Le Centre", 2425, False),
    ("5gdYLaa_Udc", "À quoi ressemble la prochaine étape ? | Dr. Athoms Mbuma", "Église Le Centre", 10799, False),
    ("Y4AS_Vc-U9A", "Conférence prophétique Xpression 25' | Jour 1", "Église Le Centre", 8528, True),
    ("VyO6dB0mn_c", "Conférence prophétique Xpression 25' | Jour 2", "Église Le Centre", 8198, True),
    ("htCPlQFHd_I", "Conférence prophétique Xpression 25' | Jour 4", "Église Le Centre", 7445, True),
    ("_CqNHSW8ZwM", "Culte en live | Dr Athoms MBUMA", "PCC - Paris Centre Chrétien", None, True),
]

def build_athoms():
    rows, seen = [], set()
    for v in kept("athoms-mbuma"):
        if v["source"] in REBROADCASTERS or v["id"] in seen: continue
        seen.add(v["id"])
        title = TITLES.get(v["id"], v["title"])
        supplied = not ATHOMS_NAME.search(title) or not v.get("duration")
        rows.append((v | {"title": title}, supplied))
    for vid, title, source, duration, supplied in ATHOMS_OFFICIAL:
        if vid in seen: continue
        seen.add(vid)
        rows.append(({"id": vid, "title": title, "source": source, "duration": duration}, supplied))
    out = []
    for v, supplied in rows:
        fixed = next((theme for theme, ids in ATHOMS_FIXED.items() if v["id"] in ids.split()), None)
        item = row(v, fixed or classify(v["title"], ATHOMS, "growth"))
        if supplied: item["supplied"] = True
        out.append(item)
    return out

def write(name, rows):
    (OUT / name).write_text(json.dumps(rows, ensure_ascii=False, indent=1) + "\n")
    themes = {}
    for r in rows: themes[r["theme"]] = themes.get(r["theme"], 0) + 1
    print(name, len(rows), themes)

write("myles-videos.json", [row(v, v.get("theme") or classify(TITLES.get(v["id"], v["title"]), MYLES, "kingdom")) for v in kept("myles-munroe")])
write("michael-videos.json",
      [row(v, v.get("theme") or classify(TITLES.get(v["id"], v["title"]), MICHAEL, "maturity"), lang="fr") for v in kept("michael-orokpo-francais")]
      + [row(v, classify(v["title"], MICHAEL, "maturity"), lang="en") for v in kept("michael-orokpo-anglais")])
write("jacques-videos.json", [row(v, v.get("theme") or classify(TITLES.get(v["id"], v["title"]), JACQUES, "discipleship")) for v in kept("jacques-amessan")])
write("athoms-videos.json", build_athoms())
