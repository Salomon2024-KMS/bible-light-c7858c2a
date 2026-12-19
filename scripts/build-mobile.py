"""Build the real BIBLE LIGHT web interface as an offline SPA for the Android app.

Usage: python3 scripts/build-mobile.py
Windows: python3 scripts/build-mobile.py --desktop (electron/web, Android untouched).
1. Builds the web app in SPA mode (MOBILE_BUILD=1).
2. Renders the app shell into capacitor-shell/index.html with the offline data layer first.
3. Mirrors the interface images (/__l5e/... logo, icons) and the web fonts locally.
4. Copies the result into android/app/src/main/assets/public.
Bundled data (capacitor-shell/data, icons) is kept; refresh it with export-offline-data.py.
Android never packages background pictures: they load from the public site (src/lib/visual-url.ts),
which keeps the download small for Bible texts. Windows still bundles them.
"""
import argparse, os, re, shutil, subprocess, urllib.request
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument("--desktop", action="store_true", help="Bundle Windows without changing Android output")
DESKTOP = parser.parse_args().desktop
SHELL = ROOT / "electron/web" if DESKTOP else ROOT / "capacitor-shell"
DIST = ROOT / "dist" / "client"
ANDROID = ROOT / "android/app/src/main/assets/public"
SITE = "https://bible-light.lovable.app"
UA = {"User-Agent": "Mozilla/5.0 (Linux; Android 14) AppleWebKit/537.36 Chrome/124 Mobile Safari/537.36"}
KEEP = {"data", "icons"} | ({"bg"} if DESKTOP else set())
# Background folders served by the public site; never copied into the Android app.
ONLINE_ONLY = set() if DESKTOP else {"bg-online", "bg-bibleshow", "bg-exclusive"}
BACKGROUND = re.compile(r"/(?:wp|bl)-[a-z0-9]+(?:-t)?\.jpg$")

def get(url):
    return urllib.request.urlopen(urllib.request.Request(url, headers=UA), timeout=120).read()

subprocess.run(["bunx", "vite", "build"], cwd=ROOT, check=True, env={**os.environ, "MOBILE_BUILD": "0" if DESKTOP else "1", "DESKTOP_BUILD": "1" if DESKTOP else "0", "VITE_MOBILE": "0" if DESKTOP else "1", "VITE_DESKTOP": "1" if DESKTOP else "0"})
render = ROOT / "dist" / "render-shell.mjs"
render.write_text("""
const h = (await import(%r)).default;
const r = await h.fetch(new Request("https://localhost/"), {ASSETS:{fetch:()=>new Response("",{status:404})}}, {waitUntil(){},passThroughOnException(){}});
if (r.status !== 200) throw new Error("shell " + r.status);
await Bun.write(%r, await r.text());
""" % (str(ROOT / "dist/server/index.mjs"), str(ROOT / "dist/shell.html")))
subprocess.run(["bun", str(render)], cwd=ROOT, check=True)
html = (ROOT / "dist/shell.html").read_text(encoding="utf-8", errors="ignore")

SHELL.mkdir(parents=True, exist_ok=True)
if DESKTOP:
    # Reuse only offline data/media, never the Android shell's older JavaScript.
    for name in KEEP | {"fonts", "__l5e"}:
        source = ROOT / "capacitor-shell" / name
        if source.exists(): shutil.copytree(source, SHELL / name, dirs_exist_ok=True)
for p in SHELL.iterdir():
    if p.name in KEEP or (DESKTOP and p.name in {"fonts", "__l5e"}): continue
    shutil.rmtree(p) if p.is_dir() else p.unlink()
for p in DIST.iterdir():
    if p.name in ("sw.js", "_headers") or p.name in ONLINE_ONLY: continue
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
early = '<script>window.__BIBLE_LIGHT_DESKTOP__=true;</script>' if DESKTOP else ""
html = html.replace("<head>", '<head>' + early + '<script src="/offline-api.js"></script>', 1)
(SHELL / "index.html").write_text(html, encoding="utf-8")

# Images referenced by the app (logo, icons, share backgrounds). Audio stays streamed.
refs = set()
for f in SHELL.rglob("*.js"):
    refs |= set(re.findall(r"/__l5e/assets-v1/[A-Za-z0-9-]+/[A-Za-z0-9._-]+", f.read_text(errors="ignore")))
refs |= set(re.findall(r"/__l5e/assets-v1/[A-Za-z0-9-]+/[A-Za-z0-9._-]+", html))
for r in sorted(refs):
    if r.endswith((".mp3", ".m4a", ".ogg", ".wav")): continue
    if not DESKTOP and BACKGROUND.search(r): continue
    out = SHELL / r.lstrip("/"); out.parent.mkdir(parents=True, exist_ok=True)
    m = re.search(r"/(bl-[a-z0-9]+(?:-t)?)\.jpg$", r)
    localbg = SHELL / "bg" / f"{m.group(1)}.webp" if m else None
    if localbg and localbg.exists(): shutil.copy2(localbg, out); continue
    if localbg and not m.group(1).endswith("-t") and (SHELL / "bg" / f"{m.group(1)}-t.webp").exists():
        pass  # HD missing locally: download it below
    if DESKTOP and out.exists(): continue
    try: out.write_bytes(get(SITE + r))
    except Exception as e:
        if DESKTOP: raise RuntimeError("Missing offline image: " + r) from e
        print("skip", r, e)

if not DESKTOP and ANDROID.exists():
    for p in ANDROID.iterdir():
        if p.name in ("cordova.js", "cordova_plugins.js", "plugins"): continue
        shutil.rmtree(p) if p.is_dir() else p.unlink()
    for p in SHELL.iterdir():
        (shutil.copytree if p.is_dir() else shutil.copy2)(p, ANDROID / p.name)
print("desktop build ready:" if DESKTOP else "mobile build ready:", len(refs), "images")
