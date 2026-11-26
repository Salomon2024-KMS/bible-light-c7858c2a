"""Extract Shekinah (and fallback VGR) EPUB brochures into offline-ready gzipped JSON bundles.

Usage: python3 scripts/export-brochures.py [source_dir]
Default source_dir: /tmp/brochure-src
Output: public/brochures/index.json and public/brochures/<year>.json.gz
"""
import csv
import gzip
import json
import re
import sys
import zipfile
from collections import defaultdict
from pathlib import Path
from bs4 import BeautifulSoup

ROOT = Path(__file__).resolve().parent.parent
SRC = Path(sys.argv[1]) if len(sys.argv) > 1 else Path("/tmp/brochure-src")
OUT = ROOT / "public" / "brochures"

MONTHS_FR = {
    1: "Janvier", 2: "Février", 3: "Mars", 4: "Avril", 5: "Mai", 6: "Juin",
    7: "Juillet", 8: "Août", 9: "Septembre", 10: "Octobre", 11: "Novembre", 12: "Décembre",
}

PERIOD_FR = {"M": "matin", "E": "soir", "A": "après-midi", "S": "matin", "B": "petit-déjeuner", "X": ""}

DATE_LINE_RE = re.compile(
    r"(\d{1,2}\s+(?:Janvier|F[eé]vrier|Mars|Avril|Mai|Juin|Juillet|Ao[uû]t|Septembre|Octobre|Novembre|D[eé]cembre)\s+19\d{2}(?:\s*(?:matin|soir|apr[eè]s-midi))?)\s*(.*)",
    re.IGNORECASE,
)

PARA_NUM_RE = re.compile(r"^(\d{1,4})\s*[.\-–—]?\s+(.+)$", re.DOTALL)

COLOPHON_MARKERS = (
    "shekinah publications",
    "www.shekinahgospelmissions.org",
    "veuillez trouver les autres prédications",
    "www.branham.fr",
    "voice of god recordings",
    "b.p. 10. 493",
    "commune de limete",
)


def format_code_date(code: str) -> tuple[int, str]:
    m = re.match(r"^(\d{2})-(\d{2})(\d{2})([A-Z]?)$", code)
    if not m:
        return 1947, code
    yy, mm, dd, suffix = int(m.group(1)), int(m.group(2)), int(m.group(3)), m.group(4)
    year = 1900 + yy
    month_name = MONTHS_FR.get(mm, "")
    day_str = f"{dd} " if dd > 0 else ""
    period = PERIOD_FR.get(suffix, "")
    parts = [p for p in [f"{day_str}{month_name}".strip(), str(year), period] if p]
    return year, " ".join(parts)


def clean_ws(text: str) -> str:
    return re.sub(r"\s+", " ", text).strip()


def normalize_location(loc: str) -> str:
    loc = clean_ws(loc).strip(" ,.-•")
    if not loc:
        return ""
    # Avoid returning title/author noise as location
    low = loc.lower()
    if any(k in low for k in ("william", "branham", "parole parl", "shekinah")):
        return ""
    if len(loc) > 80:
        loc = loc[:80].rsplit(" ", 1)[0]
    # Title-case all-caps locations while keeping USA/UK/state codes
    if loc.isupper():
        words = []
        for w in loc.split():
            if w in ("USA", "U.S.A.", "UK", "IN", "CA", "AZ", "IL", "KY", "OH", "TX", "NY", "FL", "WA", "OR", "CO", "LA", "MS", "AR", "TN", "AL", "GA", "NC", "SC", "VA", "PA", "MI", "WI", "MN", "IA", "MO", "KS", "NE", "OK", "NM", "ID", "UT", "NV", "MT", "WY", "ND", "SD", "BC", "ON", "QC", "AB", "SK", "MB"):
                words.append(w)
            else:
                words.append(w.capitalize())
        loc = " ".join(words)
    return loc


def extract_epub(epub_path: Path) -> tuple[str, list[list]]:
    blocks: list[str] = []
    with zipfile.ZipFile(epub_path) as z:
        html_files = sorted(
            n for n in z.namelist()
            if n.endswith((".xhtml", ".html", ".htm"))
            and not n.endswith(("nav.xhtml", "toc.xhtml", "toc.html", "cover.xhtml"))
        )
        for name in html_files:
            raw = z.read(name)
            soup = BeautifulSoup(raw, "xml")
            for el in soup.find_all(["h1", "h2", "h3", "p", "div"]):
                if el.name == "div" and el.find(["p", "h1", "h2", "h3", "div"]):
                    continue
                txt = clean_ws(el.get_text(" ", strip=True))
                if txt:
                    blocks.append(txt)

    location = ""
    for b in blocks[:15]:
        m = DATE_LINE_RE.search(b)
        if m and m.group(2):
            loc = normalize_location(m.group(2))
            if loc:
                location = loc
                break

    # Trim trailing publisher colophon
    while blocks:
        tail = blocks[-1].lower()
        if any(marker in tail for marker in COLOPHON_MARKERS) or len(blocks[-1]) < 4:
            blocks.pop()
        else:
            break

    # Find first numbered paragraph
    start_idx = 0
    for i, b in enumerate(blocks[:40]):
        m = PARA_NUM_RE.match(b)
        if m and int(m.group(1)) in (1, 2):
            start_idx = i
            break
    else:
        # Fallback: skip short header lines
        for i, b in enumerate(blocks[:20]):
            if len(b) > 80:
                start_idx = i
                break

    paragraphs: list[list] = []
    last_num = 0
    for b in blocks[start_idx:]:
        low = b.lower()
        if any(marker in low for marker in COLOPHON_MARKERS):
            continue
        m = PARA_NUM_RE.match(b)
        if m:
            num = int(m.group(1))
            body = m.group(2).strip()
            # Only treat as a new numbered paragraph if it's monotonic (or near monotonic)
            if num > last_num and num <= last_num + 25:
                paragraphs.append([num, body])
                last_num = num
                continue
        if paragraphs:
            # Continuation of current paragraph
            paragraphs[-1][1] = f"{paragraphs[-1][1]} {b}".strip()
        else:
            last_num += 1
            paragraphs.append([last_num, b])

    return location, paragraphs


def main() -> None:
    cat_path = SRC / "catalogues" / "Shekinah_catalogue.csv"
    if not cat_path.exists():
        raise SystemExit(f"Missing catalogue: {cat_path}")

    shp_files: dict[str, Path] = {}
    for p in sorted((SRC / "Shekinah").glob("*.epub")):
        m = re.match(r"^(\d{2}-\d{4}[A-Z]?)", p.name)
        if m and m.group(1) not in shp_files:
            shp_files[m.group(1)] = p

    vgr_files: dict[str, Path] = {}
    for p in sorted((SRC / "VGR").glob("*.epub")):
        m = re.match(r"^(\d{2}-\d{4}[A-Z]?)", p.name)
        if m and m.group(1) not in vgr_files:
            vgr_files[m.group(1)] = p

    OUT.mkdir(parents=True, exist_ok=True)
    index: list[dict] = []
    by_year: dict[int, dict[str, list[list]]] = defaultdict(dict)
    seen_codes: set[str] = set()

    with open(cat_path, encoding="utf-8-sig") as f:
        rows = list(csv.DictReader(f))

    for row in rows:
        code = (row.get("date") or "").strip()
        if not code or code in seen_codes:
            continue
        epub = shp_files.get(code)
        source = "SHP"
        if not epub:
            epub = vgr_files.get(code)
            source = "VGR"
        if not epub:
            continue
        seen_codes.add(code)
        try:
            location, paras = extract_epub(epub)
        except Exception as exc:
            print(f"skip {code} ({epub.name}): {exc}", file=sys.stderr)
            continue
        if not paras:
            continue
        year, date_fr = format_code_date(code)
        title_fr = clean_ws(row.get("title_fr") or row.get("title_en") or code)
        title_en = clean_ws(row.get("title_en") or "")
        by_year[year][code] = paras
        entry = {
            "c": code,
            "y": year,
            "t": title_fr,
            "e": title_en,
            "d": date_fr,
            "l": location,
            "p": len(paras),
            "s": source,
        }
        index.append(entry)

    index.sort(key=lambda x: x["c"])
    (OUT / "index.json").write_text(json.dumps(index, ensure_ascii=False, separators=(",", ":")), encoding="utf-8")

    total_gz = (OUT / "index.json").stat().st_size
    for year, sermons in sorted(by_year.items()):
        payload = json.dumps(sermons, ensure_ascii=False, separators=(",", ":")).encode("utf-8")
        gz_path = OUT / f"{year}.json.gz"
        with gzip.open(gz_path, "wb", compresslevel=9) as gz:
            gz.write(payload)
        total_gz += gz_path.stat().st_size

    print(f"Exported {len(index)} brochures across {len(by_year)} years ({total_gz / 1024 / 1024:.2f} MB total)")


if __name__ == "__main__":
    main()