"""cut.py [NAME...]: traces the staves of pieces.py (all, or the named ones) to ../img/NAME.svg and writes ../img/pieces.json:
NAME -> x, y, w, h in pixels of the scan, and the captions above and below with their place.
$GRE: the directory with the page images of the scan (pdfimages, black on white) as p001.png …; print page + 3."""
import os,sys,json,subprocess,tempfile
import numpy as np
from PIL import Image
from scipy import ndimage as nd
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from pieces import P; from staves import staves
H=os.path.dirname(os.path.abspath(__file__)); B=os.environ['GRE']; J=H+'/../img/pieces.json'
OFF=3
page=lambda p: np.array(Image.open(f'{B}/p{p+OFF:03d}.png').convert('L'))<128
def geom(p):                                                                          # scale and left edge of a page in the reading copy
    k=p+OFF; l=k if k%2 else k-1
    w1=Image.open(f'{B}/p{l:03d}.png').width; w2=Image.open(f'{B}/p{l+1:03d}.png').width if os.path.exists(f'{B}/p{l+1:03d}.png') else -60
    f=min(1,1990/(w1+w2+60)); return f,(0 if k==l else w1+60)
meta=json.load(open(J)) if os.path.exists(J) else {}
cache={}
for name,(ab,be,o) in P.items():
    if sys.argv[1:] and name not in sys.argv[1:]: continue
    p,i=map(int,name[1:].split('-'))
    if p not in cache:
        a=page(p); cache[p]=(a,staves(a),*geom(p))
    a,st,f,off=cache[p]; y0,y1,_=st[i-1]; y1=st[o.get('to',i)-1][1]; X=lambda x: x/f-off
    for q,(x,y,u,v),(x2,y2,u2,v2) in o.get('paste',[]):                               # from page q, box to box
        g,of=geom(q); s=Image.open(f'{B}/p{q+OFF:03d}.png').convert('L').crop([round(z) for z in (x/g-of,y/g,u/g-of,v/g)])
        c,d,e,h=[round(z) for z in (X(x2),y2/f,X(u2),v2/f)]
        if a is cache[p][0]: a=a.copy()
        a[d:h,c:e]=np.array(s.resize((e-c,h-d),Image.LANCZOS))<128
    top=max(0,y0-o.get('up',95)); bot=min(a.shape[0],y1+[40,76,122,165][o.get('lines',1)]+o.get('down',0))
    if i>1: top=max(top,st[i-2][1]+8)
    Y1=a.shape[0]; a=a[top:bot].copy(); lab,n=nd.label(a,np.ones((3,3))); ob=nd.find_objects(lab); t=o.get('t',12); by=y0-top; cy1=y1-top
    big=min(s[1].start for s in ob if s[0].stop-s[0].start>80 or s[1].stop-s[1].start>150)   # the left end of the staff
    for j,s in enumerate(ob,1):
        c0,c1=s[1].start,s[1].stop; r0,r1=s[0].start,s[0].stop; cx=(c0+c1)/2; cy=(r0+r1)/2; kill=False
        if r1<by-t:
            kill=not any(X(u)<=cx<=X(v) for u,v in o.get('keep',[])) and ('keep' in o or r0==0 or any(X(q[0])-6<=cx<=X(q[1])+6 for q in ab) or (r1-r0)*(c1-c0)<60)
        if r1<by-o.get('hi',40): kill=True                                            # text over the staff
        if any(X(q[0])-6<=cx<=X(q[1])+6 and cy>q[2]/f-top for q in be): kill=True
        if any(X(q[0])-6<=cx<=X(q[1])+6 and abs(cy-(q[2]/f-top))<15/f and r1-r0<45 for q in o.get('mid',[])): kill=True
        if r1==a.shape[0] and r0>cy1+30 and bot<Y1 or r0>cy1+20+o.get('lines',1)*42+o.get('down',0): kill=True                                  # the top of the next line of text
        if (r1-r0)*(c1-c0)<9: kill=True                                                # specks
        if kill: a[s][lab[s]==j]=False
    for (x,y,u,v) in o.get('e',[]): a[int(y/f)-top:int(v/f)-top,max(0,int(X(x))):int(X(u))]=False
    ys=np.flatnonzero(a.any(1)); xs=np.flatnonzero(a[by:cy1].any(0)); xa=np.flatnonzero(a.any(0))
    x0,x1,t0,t1=int(min(xs[0],xa[0])),int(max(xs[-1],xa[-1]))+1,int(ys[0]),int(ys[-1])+1
    m=a[t0:t1,x0:x1]; K=4
    im=Image.fromarray(np.where(np.pad(m,2),0,255).astype('uint8')).resize(((m.shape[1]+4)*K,(m.shape[0]+4)*K),Image.LANCZOS)
    g=nd.gaussian_filter(np.array(im).astype(float),1.6)<128
    with tempfile.TemporaryDirectory() as d:
        Image.fromarray(np.where(g,0,255).astype('uint8')).convert('1').save(d+'/a.pbm')
        subprocess.run(['potrace','-s','-t','12','-a','1.0','-O','0.4','-o',f'{H}/../img/{name}.svg',d+'/a.pbm'],check=True)
    meta[name]=dict(x=x0-2,y=top+t0-2,w=x1-x0+4,h=t1-t0+4,above=[[round(X(q[0])),q[2]] for q in ab],below=[[round(X(q[0])),q[3]] for q in be],mid=[[round(X(q[0])),round(q[2]/f-(top+t0-2)),q[3]] for q in o.get('mid',[])])
    print(name,meta[name]['w'],meta[name]['h'],flush=True)
json.dump(meta,open(J,'w'),ensure_ascii=False,indent=0)
