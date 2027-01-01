"""nr.py: reads notes by templates averaged from the corrected staves of Part II (img/staves.json). read(a,x0,x1,y,g) -> [(x,pitch,dur,score)]"""
import json,os,re,sys,numpy as np
from PIL import Image
from scipy import ndimage as nd
D=os.path.expanduser('~/dev/liturgical-music/translations/metallov_azbuka_translation')
PN=['F','G','A','B','c','d','e','f','g','a','b','cc','dd']; PI={n:i for i,n in enumerate(PN)}
W0,W1,H=-5,15,27       # window: columns from the left edge of the head, rows around its centre
Z=2
IM={}
def page(p):
    p=int(p)
    if p not in IM:
        a=np.array(Image.open(f'pg/p-{p:03d}.jpg').convert('L')).astype(float); IM[p]=a
    return IM[p]
def patch(a,x,yc):
    yy,xx=np.mgrid[-H:H+1,W0:W1+1]; v=nd.map_coordinates(a,[yy+yc,xx+x],order=1,mode='nearest'); return 255-v
def yof(y,g,p): return y+(4-p/2)*g
def train(skip=()):
    S={}
    T=json.load(open(D+'/img/staves.json'))
    for i,(x0,x1,y,g,clef,bars,notes,op) in T.items():
        if i in skip: continue
        a=page(i.split('.')[0]); L=lev(a,x0,x1,y,g)
        for t in notes.split():
            x,q=t.split(':')
            if q=='K' or '/' in q or '[' in q or ']' in q: continue
            m=re.match(r'_?([a-gA-G]+)(\d?)(\.?)$',q); p=PI.get(m.group(1))
            if p is None: continue
            x=float(x); d=int(m.group(2) or 4); v=patch(a,x,L(x)+(4-p/2)*g); S.setdefault((d,p%2),[]).append(v)
            if p>=7: S.setdefault((d,'h',p),[]).append(v)
    return {k:np.mean(v,0) for k,v in S.items() if len(k)==2 or len(v)>=3},{k:len(v) for k,v in S.items()}
def lev(a,x0,x1,y,g):
    "the top line's height along the staff (it may slope): line fitted to the darkest comb in windows"
    xs,ys=[],[]
    for c in np.arange(x0+25,x1-25,40):
        s=a[int(y)-5:int(y+4*g)+8,int(c)-22:int(c)+22]; q=np.percentile(s,60,axis=1); best=None
        for dy in np.arange(-3.5,3.6,.5):
            v=np.interp(5+(y-int(y))+dy+np.arange(5)*g,np.arange(len(q)),q).sum()
            if best is None or v<best[0]: best=(v,dy)
        xs.append(c); ys.append(y+best[1])
    if len(xs)<3: m=np.mean(ys) if ys else y; return lambda x:m
    xs,ys=np.array(xs),np.array(ys); k=np.polyfit(xs,ys,1); r=abs(np.polyval(k,xs)-ys); ok=r<=np.median(r)*2.5+.3; k=np.polyfit(xs[ok],ys[ok],1); return lambda x:float(np.polyval(k,x))
def norm(v): v=v-v.mean(); return v/(np.linalg.norm(v)+1e-6)
WT=np.ones((2*H+1,W1-W0+1)); WT[:,:2]*=.5; WT[:,-3:]*=.5
def score(T,a,x,ytop,g,pr=range(0,13)):
    out=[]
    for p in pr:
        v=patch(a,x,ytop+(4-p/2)*g)
        for d in (1,2,4):
            for t in (T.get((d,p%2)),T.get((d,'h',p))):
             if t is None: continue
             out.append((float((norm(v*WT)*norm(t*WT)).sum()),p,d))
    return out
def read(T,a,x0,x1,y,g,bars=(),clefw=28):
    L=lev(a,x0,x1,y,g); C=[]
    lo=x0+clefw; hi=x1-9
    # candidate columns: dark ink besides the lines
    for x in np.arange(lo,hi,1.0):
        if any(-13<x-b<3 for b in bars): continue
        yt=L(x); col=a[int(yt-27):int(yt+4*g+14),int(x):int(x)+8]
        if (col<95).sum()<14: continue
        s=max(score(T,a,x,yt,g)); C.append((s[0],x,s[1],s[2]))
    C.sort(reverse=True); K=[]
    for s,x,p,d in C:
        if s<.55: break
        if all(abs(x-k[1])>=12 for k in K): K.append((s,x,p,d))
    K.sort(key=lambda k:k[1]); return [(round(x,1),PN[p],d,round(s,3)) for s,x,p,d in K]
if __name__=='__main__':
    T,n=train(); print(n); St=json.load(open(D+'/img/staves.json')); bad=tot=0
    for i in St:
        x0,x1,y,g,clef,bars,notes,op=St[i]; a=page(i.split('.')[0])
        tr=[]; 
        for t in notes.split():
            x,q=t.split(':')
            if q=='K': continue
            tr.append((float(x),q))
        R=read(T,a,x0,x1,y,g,bars,28 if clef else 3); m=[]
        for x,q in tr:
            r=[k for k in R if abs(k[0]-x)<6]; u=q.strip('_.[]'); u=u if u[-1:].isdigit() else u+'4'
            got=f'{r[0][1]}{r[0][2]}' if r else '--'; tot+=1
            if got!=u: bad+=1; m.append(f'{x:.0f}:{q}->{got}{r[0][3] if r else ""}')
        ex=[f'{k[0]:.0f}:{k[1]}{k[2]}({k[3]})' for k in R if all(abs(k[0]-x)>=6 for x,_ in tr)]
        if m or ex: print(i,m,'extra',ex,flush=True)
    print(bad,tot)
