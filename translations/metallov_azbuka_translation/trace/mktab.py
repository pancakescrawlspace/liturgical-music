"""mktab.py: tab.json with the corrections of tabcor.txt (as stcor.txt) and the names of the marks -> img/tabs.json"""
import json,re,os
D=os.path.expanduser('~/dev/liturgical-music/translations/metallov_azbuka_translation'); COR={}
for l in open('tabcor.txt') if os.path.exists('tabcor.txt') else []:
    l=l.split('#')[0]
    if l.strip(): a=l.split(); COR.setdefault(a[0],[]).extend(a[1:])
PL=json.load(open('tabplaces.json')) if os.path.exists('tabplaces.json') else {}
import numpy as np
from PIL import Image
from scipy import ndimage as nd
PG={}
def foot(i,x0,x1,y):   # the line on which the number or the name stands, above the staff
    p=int(i.split('.')[0])
    if p not in PG: PG[p]=np.array(Image.open(f'pg/p-{p:03d}.jpg').convert('L')).astype(float)
    w=PG[p][int(y-70):int(y-9),int(x0):int(x1)]; l,n=nd.label(w<135,np.ones((3,3))); B=[]
    for o in nd.find_objects(l):
        h=o[0].stop-o[0].start
        if 9<=h<=26 and o[1].stop-o[1].start>=3 and o[0].stop<w.shape[0]: B.append(o[0].stop+int(y-70))
    return float(np.median(B)-y) if B else None
FB=[]; T={}
for i,x0,x1,y,g,clef,bars,notes,op,dbl,row in json.load(open('tab.json')):
    N={}
    for t in notes.split():
        x,q=t.split(':')
        if '?' in q or '!' in q or float(x)>x1-9 or float(x)<x0+27: continue
        N[float(x)]=q
    for c in COR.get(i,[]):
        if c.startswith('x0='): x0=float(c[3:])
        elif c.startswith('x1='): x1=float(c[3:])
        elif c=='dbl': dbl=True
        elif c.startswith('open='): op=c[5:]
        elif c.startswith('y='): y=float(c[2:])
        elif c.startswith('bars='): bars=[float(v) for v in c[5:].split(',') if v]
        else:
            x=float(c[1:].split(':')[0]); k=[q for q in N if abs(q-x)<6]
            if c[0]=='-' and not k: print('NOT THERE',i,c)
            k=[] if c.endswith('!') else k
            for q in k: del N[q]
            if c[0]=='+': N[x]=c.split(':')[1].rstrip('!')
    if dbl and round(x1-5) not in bars: bars=bars+[round(x1-5)]
    R=[]
    for k,(sx,num,sid,name,nx) in enumerate(row):
        b=foot(i,nx+3,nx+60,y) if name else None
        if b is None and num[0]!='=': b=foot(i,sx+(6 if k else 1),sx+(17 if len(num)==1 else 32),y)
        FB.append((b,i,num)); R.append([sx,num,sid,name,nx,PL.get(sid,''),b])
    bs=[q[6] for q in R if q[6] is not None]
    for q in R: q[6]=round(q[6] if q[6] is not None else bs[0] if bs else -21,1)
    T[i]=[round(x0,1),round(x1,1),round(y,1),round(g,2),round(x0+10),bars,' '.join(f'{x:g}:{N[x]}' for x in sorted(N)),op,R]
json.dump(T,open(D+'/img/tabs.json','w'),separators=(',',':'),ensure_ascii=False); print(len(T))

