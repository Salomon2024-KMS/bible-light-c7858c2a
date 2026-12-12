import pdfplumber, json, re
from PIL import Image
pdf=pdfplumber.open('/tmp/drv/olle.pdf')
def ov(a,b,pad):
    return not(a[2]+pad<b[0] or b[2]+pad<a[0] or a[3]+pad<b[1] or b[3]+pad<a[1])
def merge(bs,pad):
    bs=[list(b) for b in bs]; ch=True
    while ch:
        ch=False
        for i in range(len(bs)):
            for j in range(i+1,len(bs)):
                if ov(bs[i],bs[j],pad):
                    a,b=bs[i],bs[j]; bs[i]=[min(a[0],b[0]),min(a[1],b[1]),max(a[2],b[2]),max(a[3],b[3])]; del bs[j]; ch=True; break
            if ch: break
    return bs
def isblack(c): return str(c) in ('0','0.0','(0,)','(0.0,)','[0]','(0, 0, 0)','(0.0, 0.0, 0.0)')
def iswhite(c): return str(c) in ('1','1.0','(1.0,)','(1.0, 1.0, 1.0)','(1, 1, 1)')
events=[]; figs=[]
for pi,p in enumerate(pdf.pages):
    W,H=p.width,p.height
    col=[];gray=[];thin=[]
    for r in p.rects:
        c=r.get('non_stroking_color'); b=(r['x0'],r['top'],r['x1'],r['bottom'])
        w=b[2]-b[0]; h=b[3]-b[1]
        if w<2.5 or h<2.5: thin.append(b)
        elif str(c) in ('0.8','(0.8,)'): gray.append(b)
        elif not isblack(c) and not iswhite(c): col.append(b)
    boxes=[b for b in merge(thin,2) if (b[2]-b[0])>60 and (b[3]-b[1])>18]
    gray=merge(gray,3)
    hg=[]
    for g in gray:
        t=(p.crop((g[0]-3,g[1]-3,g[2]+3,g[3]+3)).extract_text() or '').strip()
        if re.match(r'^\d\.\s?\d?\.?\s*\S',t) and len(t)<120: hg.append(g)
        elif g[3]-g[1]>14: col.append(g)
    gray=hg
    boxes=[b for b in boxes if not any(ov(g,b,2) for g in gray)]
    regs=merge(col+boxes,6)
    regs=[r for r in regs if (r[2]-r[0])*(r[3]-r[1])<0.85*W*H and (r[2]-r[0])>40 and (r[3]-r[1])>12]
    kinds=[]
    for g in gray:
        bb=(g[0]-3,g[1]-3,g[2]+3,g[3]+3)
        kinds.append((bb,'head',(p.crop(bb).extract_text() or '').strip()))
    for r in regs:
        bb=(max(0,r[0]-4),max(0,r[1]-4),min(W,r[2]+4),min(H,r[3]+4))
        txt=(p.crop(bb).extract_text() or '').strip()
        hasgray=any(ov(g,r,0) for g in gray); hascol=any(ov(c,r,0) for c in col)
        if len(txt)<90 and (r[3]-r[1])<45 and re.match(r'^\d\.\s+[A-ZÉÈ]',txt): kind='head'
        elif hascol or not re.match(r'^(Exercice|Exercise)',txt): kind='img'
        else: kind='box'
        kinds.append((bb,kind,txt))
    crop=[k for k in kinds if k[1] in('img','head')]
    def outside(o):
        cx=(o['x0']+o['x1'])/2; cy=(o['top']+o['bottom'])/2
        return not any(bb[0]<=cx<=bb[2] and bb[1]<=cy<=bb[3] for bb,_,_ in crop)
    fp=p.filter(lambda o: o.get('object_type')!='char' or outside(o))
    for ln in fp.extract_text_lines():
        t=ln['text'].strip()
        if t and not re.fullmatch(r'\d{1,3}',t): events.append((pi,ln['top'],'t',t))
    for k,(bb,kind,txt) in enumerate(kinds):
        if kind=='head': events.append((pi,bb[1],'h',re.sub(r'\s+',' ',txt)))
        elif kind=='img':
            fn=f'olle_p{pi+1:02d}_{k}.webp'
            p.crop(bb).to_image(resolution=220).original.convert('RGB').save('/tmp/drv/out/'+fn,'WEBP',quality=86)
            events.append((pi,bb[1],'i',(fn,re.sub(r'\s+',' ',txt)[:140])))
events.sort(key=lambda e:(e[0],e[1]))
json.dump(events,open('/tmp/drv/events.json','w'),ensure_ascii=False)
print(len(events), sum(1 for e in events if e[2]=='i'), [e[3] for e in events if e[2]=='h'])
