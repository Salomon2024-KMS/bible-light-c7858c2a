"""Export every published Bible, every manual book (biographies included) for the offline Android shell."""
import json, os, re, requests
from concurrent.futures import ThreadPoolExecutor
U="https://faeokwmimxiqjniikofd.supabase.co/rest/v1/";K="sb_publishable_5i2Iv7SQT3GRcu7j2DydMw_HSl6CG2J"
H={"apikey":K}
D="capacitor-shell/data"
def all(t,q):
  out=[];f=0
  while True:
    r=requests.get(U+t+"?"+q,headers={**H,"Range":f"{f}-{f+999}"},timeout=60);r.raise_for_status();d=r.json();out+=d
    if len(d)<1000:return out
    f+=1000
TAG=re.compile(r"\s*\[[GH]\d+[a-z]?\]")
def bible(tid):
  vs=all("verses",f"select=book,chapter,verse,text&translation_id=eq.{tid}&order=book,chapter,verse")
  out={}
  for v in vs:
    ch=out.setdefault(str(v["book"]),{}).setdefault(str(v["chapter"]),[])
    while len(ch)<v["verse"]-1: ch.append("")
    ch.append(TAG.sub("",v["text"]).strip())
  json.dump({"bible":out},open(f"{D}/bibles/{tid}.json","w"),ensure_ascii=False,separators=(",",":"))
  return tid,len(vs)
os.makedirs(D+"/bibles",exist_ok=True)
books=all("books","select=num,name_fr,chapters&order=num")
json.dump({"books":books},open(D+"/books.json","w"),ensure_ascii=False,separators=(",",":"))
tr=all("translations","select=id,name,language,license,sort&published=eq.true&order=sort")
with ThreadPoolExecutor(6) as ex:
  for tid,n in ex.map(bible,[t["id"] for t in tr]): print(tid,n)
json.dump(tr,open(D+"/bibles/index.json","w"),ensure_ascii=False,separators=(",",":"))
mb=all("manual_books","select=id,title,author,category,sort&published=eq.true&order=sort")
keep={b["id"] for b in mb}
mc=[c for c in all("manual_chapters","select=book_id,number,title,content&order=book_id,number") if c["book_id"] in keep]
json.dump({"books":mb,"chapters":mc},open(D+"/manual.json","w"),ensure_ascii=False,separators=(",",":"))
print(len(books),len(mb),len(mc))
# Encyclopedia names (Theographic, CC BY-SA) so "Significations", Personnages and Lieux work offline.
pp=all("people","select=*&order=verse_count.desc")
pl=all("places","select=*&order=verse_count.desc")
json.dump({"people":pp,"places":pl},open(D+"/encyclo.json","w"),ensure_ascii=False,separators=(",",":"))
# Strong lexicon (public domain) and timeline events (Theographic) for the offline dictionary, word taps and chronology.
json.dump(all("strongs","select=*&order=id"),open(D+"/strongs.json","w"),ensure_ascii=False,separators=(",",":"))
json.dump(all("events","select=*&order=sort_key"),open(D+"/events.json","w"),ensure_ascii=False,separators=(",",":"))
