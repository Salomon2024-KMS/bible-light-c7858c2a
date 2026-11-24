"""Reuse the official app icon; never generate a different brand illustration."""
from pathlib import Path
from PIL import Image, ImageChops, ImageDraw, ImageFilter

ROOT = Path(__file__).resolve().parents[2]
RES = ROOT / 'android/app/src/main/res'
logo = Image.open(ROOT / 'public/icon-512.png').convert('RGBA')
background = '#070c15'
# Feather only the outermost pixels, keeping all original lettering and artwork.
mask = Image.new('L', logo.size)
ImageDraw.Draw(mask).rounded_rectangle((8, 8, 503, 503), radius=30, fill=255)
mask = mask.filter(ImageFilter.GaussianBlur(8))
logo.putalpha(ImageChops.multiply(logo.getchannel('A'), mask))

for density, size in [('mdpi',48),('hdpi',72),('xhdpi',96),('xxhdpi',144),('xxxhdpi',192)]:
    folder = RES / f'mipmap-{density}'
    for name in ['ic_launcher.png','ic_launcher_round.png']:
        canvas = Image.new('RGBA',(size,size),background)
        canvas.alpha_composite(logo.resize((size,size),Image.Resampling.LANCZOS))
        canvas.convert('RGB').save(folder/name, optimize=True)
    size = round(size * 108 / 48)
    canvas = Image.new('RGBA',(size,size))
    inset = round(size * .64)
    canvas.alpha_composite(logo.resize((inset,inset),Image.Resampling.LANCZOS),((size-inset)//2,(size-inset)//2))
    canvas.save(folder/'ic_launcher_foreground.png',optimize=True)

for path in RES.glob('drawable*/splash.png'):
    width,height = Image.open(path).size
    canvas = Image.new('RGBA',(width,height),background)
    size = round(min(width,height)*.42)
    canvas.alpha_composite(logo.resize((size,size),Image.Resampling.LANCZOS),((width-size)//2,(height-size)//2))
    canvas.convert('RGB').save(path,optimize=True)

# Remove unused stock Capacitor/Android artwork, including density overrides.
for path in [RES/'drawable-v24/ic_launcher_foreground.xml',RES/'drawable/ic_launcher_background.xml']:
    path.unlink(missing_ok=True)
print('Official BIBLE LIGHT launcher and splash resources generated.')