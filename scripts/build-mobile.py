"""Build the real BIBLE LIGHT web interface as an offline SPA for the Android app.

Usage: python3 scripts/build-mobile.py
1. Builds the web app in SPA mode (MOBILE_BUILD=1).
2. Renders the app shell into capacitor-shell/index.html with the offline data layer first.
3. Mirrors every bundled image (/__l5e/...) and the web fonts locally so nothing needs Internet.
4. Copies the result into android/app/src/main/assets/public.
Bundled data (capacitor-shell/data, bg, icons) is kept; refresh it with export-offline-data.py.
"""
import os, re, shutil, subprocess, urllib.request
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
SHELL = ROOT / "capacitor-shell"
DIST = ROOT / "dist" / "client"
ANDROID = ROOT / "android/app/src/main/assets/public"
SITE = "https://bible-light.lovable.app"
UA = {"User-Agent": "Mozilla/5.0 (Linux; Android 14) AppleWebKit/537.36 Chrome/124 Mobile Safari/537.36"}
KEEP = {"data", "bg", "icons"}

def get(url):
    return urllib.request.urlopen(urllib.request.Request(url, headers=UA), timeout=120).read()

subprocess.run(["npx", "vite", "build"], cwd=ROOT, check=True, env={**os.environ, "MOBILE_BUILD": "1", "VITE_MOBILE": "1"})
render = ROOT / "dist" / "render-shell.mjs"
render.write_text("""
const h = (await import(%r)).default;
const r = await h.fetch(new Request("https://localhost/"), {ASSETS:{fetch:()=>new Response("",{status:404})}}, {waitUntil(){},passThroughOnException(){}});
if (r.status !== 200) throw new Error("shell " + r.status);
await Bun.write(%r, await r.text());
""" % (str(ROOT / "dist/server/index.mjs"), str(ROOT / "dist/shell.html")))
subprocess.run(["bun", str(render)], cwd=ROOT, check=True)
html = (ROOT / "dist/shell.html").read_text(encoding="utf-8", errors="ignore")

for p in SHELL.iterdir():
    if p.name in KEEP: continue
    shutil.rmtree(p) if p.is_dir() else p.unlink()
for p in DIST.iterdir():
    if p.name in ("sw.js", "_headers"): continue
    if p.is_dir(): shutil.copytree(p, SHELL / p.name, dirs_exist_ok=True)
    else: shutil.copy2(p, SHELL / p.name)
shutil.copy2(ROOT / "scripts/mobile/offline-api.js", SHELL / "offline-api.js")

# Web fonts, stored locally.
fdir = SHELL / "fonts"; fdir.mkdir(exist_ok=True)
for href in set(re.findall(r'href="(https://fonts\.googleapis\.com/css2[^"]+)"', html)):
    css = get(href.replace("&amp;", "&")).decode()
    for i, u in enumerate(sorted(set(re.findall(r"url\((https://fonts\.gstatic\.com/[^)]+)\)", css)))):
        name = f"f{i}.woff2"; (fdir / name).write_bytes(get(u)); css = css.replace(u, f"/fonts/{name}")
    (fdir / "fonts.css").write_text(css)
    html = html.replace(href, "/fonts/fonts.css")
html = re.sub(r'<link rel="preconnect"[^>]*>', "", html)
html = html.replace("<head>", '<head><script src="/offline-api.js"></script>', 1)
(SHELL / "index.html").write_text(html, encoding="utf-8")

# Images referenced by the app (logo, icons, share backgrounds). Audio stays streamed.
refs = set()
for f in SHELL.rglob("*.js"):
    refs |= set(re.findall(r"/__l5e/assets-v1/[A-Za-z0-9-]+/[A-Za-z0-9._-]+", f.read_text(errors="ignore")))
refs |= set(re.findall(r"/__l5e/assets-v1/[A-Za-z0-9-]+/[A-Za-z0-9._-]+", html))
for r in sorted(refs):
    if r.endswith((".mp3", ".m4a", ".ogg", ".wav")): continue
    out = SHELL / r.lstrip("/"); out.parent.mkdir(parents=True, exist_ok=True)
    m = re.search(r"/(bl-[a-z0-9]+(?:-t)?)\.jpg$", r)
    localbg = SHELL / "bg" / f"{m.group(1)}.webp" if m else None
    if localbg and localbg.exists(): shutil.copy2(localbg, out); continue
    if localbg and not m.group(1).endswith("-t") and (SHELL / "bg" / f"{m.group(1)}-t.webp").exists():
        pass  # HD missing locally: download it below
    try: out.write_bytes(get(SITE + r))
    except Exception as e: print("skip", r, e)

if ANDROID.exists():
    for p in ANDROID.iterdir():
        if p.name in ("cordova.js", "cordova_plugins.js", "plugins"): continue
        shutil.rmtree(p) if p.is_dir() else p.unlink()
    for p in SHELL.iterdir():
        (shutil.copytree if p.is_dir() else shutil.copy2)(p, ANDROID / p.name)
print("mobile build ready:", len(refs), "images")
