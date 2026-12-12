import pdfplumber,json,re,sys,collections
from PIL import Image
cfg=json.load(open(sys.argv[1])); key=cfg['key']
pdf=pdfplumber.open(f"/tmp/crs/{cfg['file']}.pdf")
pages=pdf.pages[cfg.get('start',0):cfg.get('end',len(pdf.pages))]
body=collections.Counter(round(c['size']) for pg in pages for c in pg.chars).most_common(1)[0][0]
chre=re.compile(cfg['chapter']); subre=re.compile(cfg.get('sub','^$'))
def ov(a,b,p): return not(a[2]+p<b[0] or b[2]+p<a[0] or a[3]+p<b[1] or b[3]+p<a[1])
def merge(bs,p):
    bs=[list(b)+[1] for b in bs];ch=True
    while ch:
        ch=False
        for i in range(len(bs)):
            for j in range(i+1,len(bs)):
                if ov(bs[i],bs[j],p):
                    a,b=bs[i],bs[j];bs[i]=[min(a[0],b[0]),min(a[1],b[1]),max(a[2],b[2]),max(a[3],b[3]),a[4]+b[4]];del bs[j];ch=True;break
            if ch:break
    return bs
# running headers/footers
cnt=collections.Counter()
for pg in pages:
    for ln in pg.extract_text_lines():
        if ln['top']<60 or ln['bottom']>pg.height-60: cnt[re.sub(r'\d+','#',ln['text'].strip())]+=1
run={k for k,v in cnt.items() if v>=max(3,len(pages)*0.2)}
ev=[];nimg=0
for pi,pg in enumerate(pages):
    W,H=pg.width,pg.height
    prims=[(o['x0'],o['top'],o['x1'],o['bottom']) for o in pg.rects+pg.curves+pg.lines]
    regs=[r for r in merge(prims,4) if r[4]>=cfg.get('minprims',6) and r[2]-r[0]>120 and r[3]-r[1]>45 and (r[2]-r[0])*(r[3]-r[1])<0.8*W*H]
    for im in pg.images:
        a=(im['x1']-im['x0'])*(im['bottom']-im['top'])
        if 0.02*W*H<a<0.5*W*H: regs.append([im['x0'],im['top'],im['x1'],im['bottom'],1])
    regs=merge(regs,2)
    regs=[r for r in regs if f'{pi+1}' not in cfg.get('dropimg',[])]
    for b in cfg.get('manual',{}).get(str(pi+1),[]): regs=[r for r in regs if not ov(r,b,0)]+[b+[1]]
    bbs=[]
    for r in regs:
        bb=(max(0,r[0]-6),max(0,r[1]-6),min(W,r[2]+6),min(H,r[3]+6));bbs.append(bb)
        fn=f"{key}_p{pi+1:03d}_{len(bbs)}.webp"
        pg.crop(bb).to_image(resolution=200).original.convert('RGB').save('/tmp/crs/out/'+fn,'WEBP',quality=85)
        txt=re.sub(r'\s+',' ',pg.crop(bb).extract_text() or '')[:120]
        ev.append((pi,bb[1],'i',(fn,txt)));nimg+=1
    for ln in pg.extract_text_lines():
        cx=(ln['x0']+ln['x1'])/2;cy=(ln['top']+ln['bottom'])/2
        if any(b[0]<=cx<=b[2] and b[1]<=cy<=b[3] for b in bbs): continue
        t=ln['text'].strip()
        if not t or re.fullmatch(r'[—\-\s\d]{1,9}',t) or re.sub(r'\d+','#',t) in run: continue
        cs=ln['chars'];s=max(round(c['size']) for c in cs);bold=sum('Bold' in c['fontname'] for c in cs)/len(cs)>0.8
        k='t'
        if chre.search(t) and (s>body or bold): k='c'
        elif (s>body or bold) and len(t)<90 and subre.search(t): k='h'
        ev.append((pi,ln['top'],k,t))
ev.sort(key=lambda e:(e[0],e[1]))
chs=[[cfg.get('first','Introduction'),[]]]
for pi,top,k,v in ev:
    if k=='c':
        if chs[-1][1] and chs[-1][1][-1][0]=='C': chs[-1][0]+=' '+v; continue
        if chs[-1][1] or len(chs)>1: chs.append([v,[('C','')]])
        else: chs[-1]=[v,[('C','')]]
        continue
    chs[-1][1].append((k,v))
if cfg.get('pagesplit'):
    n=cfg['pagesplit'];chs=[]
    for i in range(0,len(pages),n):
        chs.append([f"{cfg['first']} — pages {i+1}-{min(i+n,len(pages))}",[(k,v) for pi,_,k,v in ev if i<=pi<i+n]])
out=[]
for title,items in chs:
    paras=[];cur=''
    for k,v in items:
        if k=='C': continue
        if k in('i','h'):
            if cur: paras.append(cur);cur=''
            paras.append(f"[[img:{{{v[0]}}}|{v[1].replace('|','/').replace(']','')}]]" if k=='i' else '## '+v);continue
        if cur.endswith('-') and v[:1].islower(): cur=cur[:-1]+v;continue
        if cur and (re.search(r'[.:!?»”"]$',cur) or re.match(r'^(\d+[.)-]|[a-zA-Z][.)]\s|[-•–]|[IVX]+\.\s)',v)): paras.append(cur);cur=v
        else: cur=(cur+' '+v).strip()
    if cur: paras.append(cur)
    c='\n\n'.join(paras)
    title=re.sub(r'\s+',' ',title).strip()
    if len(c)<=200: continue
    if out and out[-1][0]==title: out[-1]=(title,out[-1][1]+'\n\n'+c); continue
    out.append((title,c))
res=[]
for title,c in out:
    if len(c)<45000: res.append((title,c)); continue
    ps=c.split('\n\n'); part=[]; k=1
    for x in ps:
        if part and sum(len(y) for y in part)>30000 and x.startswith('## '):
            res.append((f'{title} ({k})','\n\n'.join(part))); part=[]; k+=1
        part.append(x)
    res.append((f'{title} ({k})' if k>1 else title,'\n\n'.join(part)))
out=res
json.dump(out,open(f'/tmp/crs/{key}.json','w'),ensure_ascii=False)
print(key,'body',body,'imgs',nimg,'chapters',len(out))
for t,c in out: print(' ',len(c),c.count('[[img'),t[:80])
