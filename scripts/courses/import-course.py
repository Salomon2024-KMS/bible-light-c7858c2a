#!/usr/bin/env python3
"""Turn one course PDF into progressive chapters for « Comprendre la Bible ».

usage: import-course.py <config.json> [--work /tmp/courses]
Reads <work>/pdf/<file id>.pdf, writes <work>/out/<slug>.json (chapters) and the
visuals (tables, diagrams, boxes, slides) as WebP into public/courses/<slug>/.
No PDF is shipped: only extracted text and cropped visuals.
"""
import json, re, sys, os, collections, unicodedata
import pdfplumber

ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), "..", ".."))
cfg = json.load(open(sys.argv[1]))
WORK = sys.argv[sys.argv.index("--work") + 1] if "--work" in sys.argv else "/tmp/courses"
slug = cfg["slug"]
IMG_DIR = os.path.join(ROOT, "public", "courses", slug)
mode = cfg.get("mode", "text")
pdf = pdfplumber.open(os.path.join(WORK, "pdf", cfg["file_id"] + ".pdf"))
N = len(pdf.pages)

def page_set(spec):
    s = set()
    for part in spec or []:
        if isinstance(part, int): s.add(part)
        else:
            a, b = part.split("-"); s.update(range(int(a), int(b) + 1))
    return s
skip = page_set(cfg.get("skip"))
first_p, last_p = cfg.get("start", 1), cfg.get("end", N)
PAGES = [i for i in range(first_p, last_p + 1) if i not in skip]

def clean(t):
    t = unicodedata.normalize("NFC", t).replace("\u00ad", "").replace("\uf0b7", "•").replace("\uf0a7", "•").replace("\uf0d8", "➢")
    t = re.sub(r"[\ue000-\uf8ff]", "", t)
    t = re.sub(r"[ \t\u00a0]+", " ", t).strip()
    return re.sub(r"(?<=[a-zà-ÿ])[-­] (?=[a-zà-ÿ])", "", t) if cfg.get("dehyph") else t

def norm(t): return re.sub(r"[^a-z0-9]", "", unicodedata.normalize("NFD", t.lower()).encode("ascii", "ignore").decode())
def ov(a, b, p=0): return not (a[2] + p < b[0] or b[2] + p < a[0] or a[3] + p < b[1] or b[3] + p < a[1])
def merge(bs, p):
    bs = [list(b) + [1] for b in bs]; ch = True
    while ch:
        ch = False
        for i in range(len(bs)):
            for j in range(i + 1, len(bs)):
                if ov(bs[i], bs[j], p):
                    a, b = bs[i], bs[j]
                    bs[i] = [min(a[0], b[0]), min(a[1], b[1]), max(a[2], b[2]), max(a[3], b[3]), a[4] + b[4]]
                    del bs[j]; ch = True; break
            if ch: break
    return bs

def save_img(pg, bb, name, res=None):
    os.makedirs(IMG_DIR, exist_ok=True)
    im = pg.crop(bb).to_image(resolution=res or cfg.get("res", 150)).original.convert("RGB")
    im.save(os.path.join(IMG_DIR, name), "WEBP", quality=cfg.get("quality", 72), method=6)
    return f"/courses/{slug}/{name}"

def img_block(url, alt):
    return f"[[img:{url}|{clean(alt).replace('|', '/').replace(']', ')').replace('[', '(')[:140]}]]"

# ---------- page images (slides, grammar sheets): one visual per page + its text ----------
def ocr_text(pg):
    import pytesseract
    im = pg.to_image(resolution=cfg.get("ocr_res", 220)).original
    return pytesseract.image_to_string(im, lang=cfg.get("lang", "fra"), config="--psm " + str(cfg.get("psm", 3)))

# ---------- collect lines ----------
events = []   # (page, top, kind, payload)  kind: t text line dict, i image
sizes = collections.Counter()
raw = {}
for pi in PAGES:
    pg = pdf.pages[pi - 1]
    if mode in ("slides", "pageimg"):
        raw[pi] = []
        continue
    if cfg.get("fakespaces"):  # spaces drawn on top of the next letter (hyphenation artefacts)
        solid = {(round(c["x0"], 1), round(c["top"])) for c in pg.chars if c["text"] != " "}
        pg = pg.filter(lambda o: not (o["object_type"] == "char" and o["text"] == " " and (round(o["x0"], 1), round(o["top"])) in solid))
    if mode == "ocr":
        import pytesseract
        im = pg.to_image(resolution=cfg.get("ocr_res", 220)).original
        d = pytesseract.image_to_data(im, lang=cfg.get("lang", "fra"), config="--psm " + str(cfg.get("psm", 3)), output_type=pytesseract.Output.DICT)
        sc = float(pg.width) / im.width; rows = collections.OrderedDict()
        for k in range(len(d["text"])):
            w = d["text"][k].strip()
            if not w or float(d["conf"][k]) < cfg.get("minconf", 25): continue
            key = (d["block_num"][k], d["par_num"][k], d["line_num"][k]); rows.setdefault(key, []).append(k)
        lines = []
        for key, ks in rows.items():
            x0 = min(d["left"][k] for k in ks) * sc; x1 = max(d["left"][k] + d["width"][k] for k in ks) * sc
            top = min(d["top"][k] for k in ks) * sc; bot = max(d["top"][k] + d["height"][k] for k in ks) * sc
            hs = sorted(d["height"][k] * sc for k in ks); h = hs[len(hs) // 2]
            lines.append(dict(top=top, bottom=bot, x0=x0, x1=x1, text=" ".join(d["text"][k] for k in ks), size=round(h * 1.0), bold=0.0))
        raw[pi] = lines
    else:
        lines = []; W0, H0 = float(pg.width), float(pg.height)
        ncol = cfg.get("columns", 1)
        if cfg.get("colsplit") == "auto" and pg.chars: mid = (min(c["x0"] for c in pg.chars) + max(c["x1"] for c in pg.chars)) / 2  # scans whose frame moves from page to page
        else: mid = cfg.get("colsplit", 0.5) * W0
        parts = [(0, pg)] if ncol == 1 or pi in page_set(cfg.get("onecol")) else [(0, pg.crop((0, 0, mid, H0))), (1, pg.crop((mid, 0, W0, H0)))]
        for ci, part in parts:
            try: tl = part.extract_text_lines(y_tolerance=cfg["ytol"]) if cfg.get("ytol") else part.extract_text_lines()
            except Exception: tl = []
            segs = []
            for ln in tl:
                cs = sorted(ln["chars"], key=lambda c: c["x0"])
                if not cs: continue
                if not cfg.get("sidebar"): segs.append((ln, cs, False)); continue
                cut = [0] + [k for k in range(1, len(cs)) if cs[k]["x0"] - cs[k - 1]["x1"] > cfg.get("sidegap", 14)] + [len(cs)]
                for a, b in zip(cut, cut[1:]):
                    sc = cs[a:b]; txt = pdfplumber.utils.extract_text(sc).replace("\n", " ")
                    segs.append((dict(top=min(c["top"] for c in sc), bottom=max(c["bottom"] for c in sc), x0=sc[0]["x0"], x1=sc[-1]["x1"], text=txt), sc, a > 0 and sc[0]["x0"] > W0 * 0.5))
            if cfg.get("sidebar"):
                ch = True
                while ch:
                    ch = False
                    for k, (ln, sc, sb) in enumerate(segs):
                        if sb or ln["x0"] < W0 * 0.52: continue
                        if any(o[2] and abs(o[0]["x0"] - ln["x0"]) < 60 and (abs(o[0]["top"] - ln["bottom"]) < 18 or abs(ln["top"] - o[0]["bottom"]) < 18) for o in segs):
                            segs[k] = (ln, sc, True); ch = True
            for ln, cs, side in segs:
                sz = collections.Counter(round(c["size"], 1) for c in cs).most_common(1)[0][0]
                if cfg.get("ytol") and ln["text"].upper() == ln["text"]: sz = max(round(c["size"], 1) for c in cs)  # small capitals: the tall initials give the heading size
                bold = sum(any(w in c["fontname"] for w in ("Bold", "Black", "Heavy", "bold", "Bd")) for c in cs) / len(cs)
                lines.append(dict(top=ln["top"] + ci * H0, bottom=ln["bottom"] + ci * H0, rtop=ln["top"], rbottom=ln["bottom"], x0=ln["x0"] - ci * mid, x1=ln["x1"] - ci * mid, rx0=ln["x0"], rx1=ln["x1"], text=ln["text"], size=sz, bold=bold, side=side, colw=(mid if len(parts) > 1 else W0)))
        raw[pi] = lines
    for l in raw[pi]: sizes[round(l["size"])] += len(l["text"])
    pg.flush_cache()

body = cfg.get("body") or (sizes.most_common(1)[0][0] if sizes else 12)

# running headers / footers
cnt = collections.Counter()
for pi in PAGES:
    H = float(pdf.pages[pi - 1].height)
    for l in raw[pi]:
        if l.get("rtop", l["top"]) < H * cfg.get("margin", 0.09) or l.get("rbottom", l["bottom"]) > H * (1 - cfg.get("margin", 0.09)):
            cnt[re.sub(r"\d+", "#", clean(l["text"]))] += 1
run = {k for k, v in cnt.items() if v >= max(3, len(PAGES) * 0.15)}
if cfg.get("keeprun"): run = {k for k in run if not re.search(cfg["keeprun"], k)}
dropch = re.compile(cfg["dropch"]) if cfg.get("dropch") else None
drop_re = re.compile(cfg["drop"]) if cfg.get("drop") else None
strip_re = re.compile(cfg["strip"]) if cfg.get("strip") else None

nimg = 0
for pi in PAGES:
    pg = pdf.pages[pi - 1]; W, H = float(pg.width), float(pg.height)
    if mode in ("slides", "pageimg"):
        url = save_img(pg, (0, 0, W, H), f"p{pi:03d}.webp", cfg.get("res", 110))
        txt = [clean(x) for x in (pg.extract_text() or "").split("\n")]
        txt = [x for x in txt if x and not re.fullmatch(r"[\d\s/|-]{1,9}", x)]
        events.append((pi, 0, "i", (url, " ".join(txt)[:140])))
        if mode == "slides":
            for k, x in enumerate(txt): events.append((pi, 1 + k, "s", x))
        nimg += 1; continue
    bbs = []
    if not cfg.get("noimg") and mode != "ocr":
        prims = [(o["x0"], o["top"], o["x1"], o["bottom"]) for o in pg.rects + pg.curves + pg.lines][:3000]
        regs = [r for r in merge(prims, 4) if r[4] >= cfg.get("minprims", 6) and r[2] - r[0] > 120 and r[3] - r[1] > 45 and (r[2] - r[0]) * (r[3] - r[1]) < 0.85 * W * H]
        for im in pg.images:
            a = (im["x1"] - im["x0"]) * (im["bottom"] - im["top"])
            if cfg.get("minimg", 0.02) * W * H < a < cfg.get("maximg", 0.6) * W * H and im["bottom"] - im["top"] >= cfg.get("imgminh", 0): regs.append([im["x0"], im["top"], im["x1"], im["bottom"], 1])
        regs = merge([r[:4] for r in regs], 2)
        if str(pi) in cfg.get("dropimg", []): regs = []
        for r in regs:
            bb = (max(0, r[0] - 6), max(0, r[1] - 6), min(W, r[2] + 6), min(H, r[3] + 6)); bbs.append(bb)
            url = save_img(pg, bb, f"p{pi:03d}_{len(bbs)}.webp")
            events.append((pi, bb[1], "i", (url, re.sub(r"\s+", " ", pg.crop(bb).extract_text() or "")))); nimg += 1
    for l in raw[pi]:
        cx = (l.get("rx0", l["x0"]) + l.get("rx1", l["x1"])) / 2; cy = (l.get("rtop", l["top"]) + l.get("rbottom", l["bottom"])) / 2
        if any(b[0] <= cx <= b[2] and b[1] <= cy <= b[3] for b in bbs): continue
        t = clean(l["text"])
        if strip_re: t = strip_re.sub("", t).strip()
        if not t or re.fullmatch(r"[—–\-\s\d.|/]{1,9}", t) or re.sub(r"\d+", "#", t) in run: continue
        if drop_re and drop_re.search(t): continue
        l = dict(l, text=t, W=l.get("colw", W), H=H); events.append((pi, l["top"], "q" if l.get("side") else "t", l))
    pg.flush_cache()
events.sort(key=lambda e: (e[0], e[1]))

# ---------- heading tiers ----------
def is_head(l):
    t = l["text"]
    if len(t) < 3 or len(t) > cfg.get("maxhead", 110): return None
    if sum(c.isalpha() for c in t) < max(3, len(t) * 0.5): return None
    s = round(l["size"])
    if s >= body + cfg.get("headgap", 1): return ("S", s)
    if l["bold"] > 0.8 and s >= body - 0.5 and t[-1] not in ".,;" and mode != "ocr": return ("B", s)
    return None

tiers = collections.Counter()
for pi, top, k, l in events:
    if k == "t":
        h = is_head(l)
        if h: tiers[h] += 1
order = sorted(tiers, key=lambda k: (k[0] != "S", -k[1]))
ch_cfg = cfg.get("chapter", {})
ch_re = re.compile(ch_cfg["re"]) if ch_cfg.get("re") else None
ch_tier = {tuple(x) for x in ch_cfg["tiers"]} if ch_cfg.get("tiers") else None
if not ch_re and not ch_tier and not ch_cfg.get("pages") and mode in ("text", "ocr"):
    for t in order:
        if 3 <= tiers[t] <= max(60, len(PAGES)): ch_tier = {t}; break
print(f"{slug}: pages={len(PAGES)} body={body} tiers={[(t, tiers[t]) for t in order]} chapter={ch_cfg or ch_tier} imgs={nimg}")

# ---------- chapters ----------
chs = [[cfg.get("first", "Introduction"), []]]
per = ch_cfg.get("pages"); at = {int(k): v for k, v in ch_cfg.get("at", {}).items()}; seen_at = set()
last_page = None; start_page = None; ch_h = None
if at:  # a chapter that opens on a page without text (title plate) starts on the next page that has some
    evp = sorted({e[0] for e in events}); at2 = {}
    for k in sorted(at):
        nxt = next((p for p in evp if p >= k), None)
        if nxt is not None: at2[nxt] = (at2[nxt] + " · " + at[k]) if nxt in at2 else at[k]
    at = at2
for pi, top, k, v in events:
    if per:
        if start_page is None or (pi != last_page and PAGES.index(pi) % per == 0):
            if start_page is not None: chs.append(["", []])
            start_page = pi
        last_page = pi
    if pi in at and pi not in seen_at:
        seen_at.add(pi)
        if chs[-1][1] or len(chs) > 1: chs.append([at[pi], [("C", "", pi, -1)]])
        else: chs[-1] = [at[pi], [("C", "", pi, -1)]]
    if k == "i": chs[-1][1].append(("i", v, pi, top)); continue
    if k == "s": chs[-1][1].append(("p", v, pi, top)); continue
    if k == "q": chs[-1][1].append(("q", v, pi, top)); continue
    h = is_head(v); t = v["text"]
    if at and chs[-1][1] and chs[-1][1][0][0] == "C" and chs[-1][1][0][2] == pi and all(x[0] == "C" for x in chs[-1][1]) and len(t) > 2 and norm(t) and norm(t) in norm(chs[-1][0]):
        chs[-1][1].append(("C", "", pi, top)); continue
    is_ch = False
    if not per and not at:
        if ch_re: is_ch = bool(ch_re.search(t)) and (h is not None or ch_cfg.get("anyline"))
        elif ch_tier: is_ch = h in ch_tier
    if (is_ch or h) and re.sub(r"\s+", " ", t) == chs[-1][0] and chs[-1][1] and chs[-1][1][0][2] != pi: continue  # running title
    if is_ch:
        ch_h = h; prev = chs[-1][1]
        if prev and prev[-1][0] == "C" and prev[-1][2] == pi and top - prev[-1][3] < 60 and len(chs[-1][0]) < 140:
            chs[-1][0] += " " + t; prev[-1] = ("C", "", pi, top); continue
        if chs[-1][1] or len(chs) > 1: chs.append([t, [("C", "", pi, top)]])
        else: chs[-1] = [t, [("C", "", pi, top)]]
        continue
    if h and h == ch_h and chs[-1][1] and chs[-1][1][-1][0] == "C" and chs[-1][1][-1][2] == pi and 0 <= top - chs[-1][1][-1][3] < 50 and len(chs[-1][0]) < 130 and cfg.get("joinhead", True):
        chs[-1][0] += " " + t; chs[-1][1][-1] = ("C", "", pi, top); continue
    if h and chs[-1][1] and chs[-1][1][-1][0] == "C" and chs[-1][1][-1][2] == pi and 0 <= top - chs[-1][1][-1][3] < 60 and re.fullmatch(r"(?i)(chapitre|chapter|le[cç]on|partie|module|miniformation|table|section)\s+\S+\s?:?", chs[-1][0]):
        chs[-1][0] += " — " + t; chs[-1][1][-1] = ("C", "", pi, top); continue
    chs[-1][1].append(("h" if h else "t", v, pi, top))

def build(items):
    paras = []; cur = ""; prev = None; notes = []; side = []; since = 0
    gaps = [b[1]["top"] - a[1]["bottom"] for a, b in zip(items, items[1:]) if a[0] == "t" and b[0] == "t" and a[2] == b[2] and 0 <= b[1]["top"] - a[1]["bottom"] < 30]
    gaps.sort(); g = gaps[len(gaps) // 2] if gaps else 3
    lefts = collections.Counter(round(x[1]["x0"]) for x in items if x[0] == "t"); left = min([k for k, v in lefts.items() if v >= max(2, len(items) * 0.08)] or [0])
    bullet = re.compile(r"^(\d{1,2}[.)]\s|[a-zA-Z][.)]\s|[-•–➢▪◦*]\s?|[IVX]{1,4}[.)]\s|\(\d+\)|\([a-z]\))")
    def flush(force=False):
        nonlocal cur, side
        if cur: paras.append(cur); cur = ""
        if side and (force or since > 3): paras.append("> " + " ".join(side)); side = []
    hprev = None
    for it in items:
        k, v = it[0], it[1]
        if k == "C": continue
        if k == "i": flush(True); paras.append(img_block(*v)); prev = None; hprev = None; continue
        if k == "p": flush(); paras.append(v); prev = None; continue
        if k == "q": side.append(v["text"]); since = 0; continue
        t = v["text"]
        if k == "h":
            if hprev is not None and it[2] == hprev[2] and it[3] - hprev[3] < 40 and paras and paras[-1].startswith("## ") and not cur:
                paras[-1] += " " + t
            else: flush(True); paras.append("## " + t)
            hprev = it; prev = None; continue
        hprev = None; since += 1
        small = round(v["size"]) <= body - 2 and v.get("rtop", v["top"]) > v["H"] * 0.55 and mode != "ocr"
        if small and cfg.get("notes", True):
            if notes and not re.match(r"^\d{1,3}[\s.)]", t): notes[-1] += " " + t
            else: notes.append(t)
            continue
        newp = False
        if prev is not None:
            same = prev[2] == it[2]
            gap = v["top"] - prev[1]["bottom"] if same else 0
            if same and gap > max(g * 1.9, g + 4): newp = True
            elif bullet.match(t): newp = True
            elif re.search(r"[.:!?»”\"]$", cur) and v["x0"] > prev[1]["x0"] + 8 and round(prev[1]["x0"]) <= left + 3: newp = True
            elif re.search(r"[.!?»”]$", cur) and prev[1]["x1"] < prev[1]["W"] * cfg.get("shortline", 0.72): newp = True
        if newp: flush()
        if cur.endswith(("-", "‐")) and t[:1].islower() and len(cur) > 1 and cur[-2].isalpha(): cur = cur[:-1] + t
        else: cur = (cur + " " + t).strip()
        prev = it
    flush(True)
    if notes: paras.append("## Notes"); paras.append("\n".join(notes))
    return "\n\n".join(paras)

out = []
for title, items in chs:
    c = build(items); title = re.sub(r"\s+", " ", title).strip()
    if not title: 
        ps = [x[2] for x in items]; title = f"Pages {min(ps)} à {max(ps)}" if ps else cfg["title"]
    if len(re.sub(r"\[\[img:[^\]]*\]\]", "", c)) < cfg.get("minchapter", 300) and "[[img" not in c:
        if out and c: out[-1] = (out[-1][0], out[-1][1] + "\n\n## " + title + "\n\n" + c)
        continue
    out.append((title, c))
# merge short chapters into the previous one, split very long ones on a sub-heading
MINC, MAXC = cfg.get("merge_below", 0), cfg.get("split_above", 42000)
if dropch: out = [(t, c) for t, c in out if not dropch.search(t)]
m = []; pend = None
for title, c in out:
    if pend: title, c = (pend[0] + " · " + title if len(pend[0]) + len(title) < 96 else pend[0]), pend[1] + "\n\n## " + title + "\n\n" + c; pend = None
    if MINC and len(c) < MINC: pend = (title, c)
    else: m.append((title, c))
if pend:
    if m: m[-1] = (m[-1][0], m[-1][1] + "\n\n## " + pend[0] + "\n\n" + pend[1])
    else: m.append(pend)
res = []
for title, c in m:
    if len(c) < MAXC: res.append((title, c)); continue
    ps = c.split("\n\n"); part = []; k = 1; size = 0
    for x in ps:
        if part and ((size > 26000 and x.startswith("## ") and x != "## Notes") or size > 40000):
            res.append((f"{title} ({k})", "\n\n".join(part))); part = []; k += 1; size = 0
        part.append(x); size += len(x)
    res.append((f"{title} ({k})" if k > 1 else title, "\n\n".join(part)))
ren = cfg.get("rename", {})
res = [(ren.get(t, t), c) for t, c in res]
for pat, rep in cfg.get("retitle", []): res = [(re.sub(pat, rep, t), c) for t, c in res]
for pat, rep in cfg.get("fix", []): res = [(t, re.sub(pat, rep, c)) for t, c in res]  # content repairs (superscripts split from their line)
os.makedirs(os.path.join(WORK, "out"), exist_ok=True)
json.dump(dict(slug=slug, title=cfg["title"], author=cfg.get("author", ""), description=cfg.get("description"), sort=cfg["sort"], discipline=cfg["discipline"], chapters=res),
          open(os.path.join(WORK, "out", slug + ".json"), "w"), ensure_ascii=False)
tot = sum(len(c) for _, c in res)
print(f"  chapters={len(res)} chars={tot} imgs={sum(c.count('[[img') for _, c in res)}")
for t, c in res: print(f"   {len(c):6d} {c.count('[[img'):3d} {t[:90]}")
