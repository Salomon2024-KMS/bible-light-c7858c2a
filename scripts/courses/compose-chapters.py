import json,re
ev=json.load(open('events.json'))
url={}
import glob,os
for f in glob.glob('/dev-server/src/assets/courses/hermeneutique-olle/*.json'):
    d=json.load(open(f)); url[os.path.basename(f)[:-11]]=d['url']
chs=[["Présentation et table des matières",[]]]
for pi,top,k,v in ev:
    if k=='h':
        chs.append([re.sub(r'^(\d)\. (\d)\.',r'\1.\2.',v).replace(' .','.'),[]]); continue
    if k=='t' and pi>=2 and v.startswith('1. INTRODUCTION') and len(chs)==1:
        chs.append(["1. Introduction",[]])
    chs[-1][1].append((k,v))
out=[]
for title,items in chs:
    paras=[];cur=''
    for k,v in items:
        if k=='i':
            if cur: paras.append(cur); cur=''
            paras.append(f"[[img:{url[v[0]]}|{v[1].replace('|','/').replace(']','')}]]"); continue
        if cur and (re.search(r'[.:!?»”"]$',cur) or re.match(r'^(\d+[.)]|[-•–]|Ex\b|Exercice|R\.)',v)):
            paras.append(cur); cur=v
        else: cur=(cur+' '+v).strip()
    if cur: paras.append(cur)
    out.append((title,'\n\n'.join(paras)))
for t,c in out: print(len(c),c.count('[[img'),t)
json.dump(out,open('chs.json','w'),ensure_ascii=False)
