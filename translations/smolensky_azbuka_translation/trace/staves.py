"""staves.py PAGE... [-o DIR] [-d]: finds the staves of a page of the scan and reads their square notes.
One line of output for each staff: its left end, the height of its top line, its length and the distance of two lines (pixels of
the page), then the notes: degree and value (4 a quarter, 2 a half, 1 a whole, . a dot; ^ stem upwards), and x from the left end
of the staff; | a bar line; ? a doubtful height or value. The reading is a proposal: it is checked by eye against the overlay
(DIR/sPAGE.png), and corrected in the text. -d: with the heights before rounding. -t: staves without a stroke at the beginning."""
import sys, os, argparse; sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from layers import page
import numpy as np
from PIL import Image, ImageDraw
from scipy import ndimage as nd
from scipy.signal import fftconvolve
F=3
def corr(z,k): return fftconvolve(np.pad(z,40),k[::-1,::-1],mode='same')[40:-40,40:-40]
DEG='FGABcdefgabCD'
def name(d): return DEG[d] if 0<=d<len(DEG) else {-1:'E,',-2:'D,',-3:'C,'}.get(d,'?')
def staves(v):
    # a staff begins with a thick stroke from the top line to the lowest
    H,W=v.shape; ink=nd.binary_closing(v>.38,np.ones((F*4,1)))
    op=nd.binary_opening(ink,np.ones((F*40,int(F*1.4)))); L,n=nd.label(op); out=[]
    hl=nd.binary_opening(nd.binary_closing(v>.22,np.ones((1,F*5+1))),np.ones((1,F*16))).astype(float)
    hl=nd.maximum_filter1d(hl,F,axis=0)
    for s in nd.find_objects(L):
        top,bot=s[0].start/F,s[0].stop/F; h=bot-top; x=s[1].stop/F
        if not 42<h<62: continue
        A0=(h-1.2)/4; best=(0,0,0)
        x2=min(W/F-2,x+70); cols=slice(int((x+1)*F),int(x2*F))
        prof=hl[:,cols].mean(1)
        for A in np.arange(A0-.5,A0+.5,.05):
            for y0 in np.arange(top-.6,top+2.0,.15):
                sc=sum(prof[min(H-1,int((y0+k*A)*F))] for k in range(5))-.6*sum(prof[min(H-1,int((y0+(k+.5)*A)*F))] for k in range(4))
                if sc>best[0]: best=(sc,y0,A)
        if best[0]<2.6: continue
        _,y0,A=best
        # to the right as long as the lines go on
        xe=x; miss=0; ys=[(x,y0)]; yc=y0; X=x
        while X<W/F-10:
            c=slice(int(X*F),int((X+10)*F)); prof=hl[:,c].mean(1); b=(0,yc)
            for dy in (-.5,-.25,0,.25,.5):
                sc=sum(prof[min(H-1,max(0,int((yc+dy+k*A)*F)))] for k in range(5))
                if sc>b[0]+(.15 if dy else 0): b=(sc,yc+dy)
            if b[0]>2.0: xe=X+10; miss=0; yc=b[1]; ys.append((X+5,yc))
            else:
                miss+=1
                if miss>4: break
            X+=10
        if xe-x>28: out.append([s[1].start/F,y0,xe,A,ys])
    out.sort(key=lambda q:q[0]); keep=[]     # from the left, so that the stroke at the beginning comes first
    for q in out:      # a bar line within a staff
        for k in keep:
            if abs(np.interp(q[0],[t[0] for t in k[4]],[t[1] for t in k[4]])-q[1])<6 and q[0]<k[2]-3: k.append(q[0]); break
        else: keep.append(q)
    return sorted(keep,key=lambda q:(q[1]//25,q[0]))
def open_staves(v):
    # staves without a stroke at the beginning (the tables of pp. 64-72): five lines at one distance, in windows across the page
    H,W=v.shape; hl=nd.binary_opening(nd.binary_closing(v>.20,np.ones((1,F*5+1))),np.ones((1,F*14))).astype(float)
    hl=nd.maximum_filter1d(hl,F,axis=0); As=np.arange(11,13.3,.1); ww,ss=50,10; got=[]
    def score(c,A):
        prof=hl[:,c].mean(1); z=np.zeros(H)
        for k in range(5): z+=np.roll(prof,-int(round(k*A*F)))
        for k in range(4): z-=.6*np.roll(prof,-int(round((k+.5)*A*F)))
        return z
    for X in range(0,int(W/F)-ww,ss):
        S=np.array([score(slice(X*F,(X+ww)*F),A) for A in As]); b=S.max(0); m=nd.maximum_filter1d(b,F*30)
        for y in np.where((b==m)&(b>3.0))[0]: got.append([X,y/F,As[S[:,y].argmax()],b[y]])
    runs=[]
    for g in got:
        for r in runs:
            if 0<=g[0]-r[-1][0]<=3*ss and abs(g[1]-r[-1][1])<2.5: r.append(g); break
        else: runs.append([g])
    out=[]
    for r in runs:
        if len(r)<4: continue
        A=float(np.median([g[2] for g in r])); xs=[g[0]+ww/2 for g in r]; yy=[g[1]+2*(g[2]-A) for g in r]
        line=np.polyfit(xs,yy,1); yl=lambda x: np.polyval(line,x)
        on=lambda x: sum(hl[min(H-1,max(0,int((yl(x)+k*A+.3)*F))),int(x*F)] for k in range(5))
        a=xs[0]; 
        while a>3 and max(on(a-1),on(a-2),on(a-4))>=3: a-=1
        b=xs[-1]
        while b<W/F-6 and max(on(b+1),on(b+2),on(b+4))>=3: b+=1
        out.append([a,yl(a),b,A,[(x,yl(x)) for x in np.linspace(a,b,6)]])
    keep=[]     # one staff found twice, or a piece of text
    for q in sorted(out,key=lambda q:q[0]-q[2]):
        if q[2]-q[0]>100 and not any(abs(q[1]-k[1])<30 and q[0]<k[2] and q[2]>k[0] for k in keep): keep.append(q)
    return sorted(keep,key=lambda q:(q[0]>W/F*.45,q[1]))
OPEN=False
def prepare(p):
    im=page(p); W,H=im.size
    g=np.array(im.convert('L').resize((W*F,H*F),Image.LANCZOS)).astype(float)
    bg=nd.zoom(nd.gaussian_filter(nd.percentile_filter(g[::F,::F],80,size=25),6),F,order=1)[:g.shape[0],:g.shape[1]]
    return im,np.clip((.90-np.clip(g/np.maximum(bg,1),0,1.1))/.36,0,1)
def lines_out(v,st):
    # the lines out, where nothing stands on them
    x0,y0,x1,A,ys=st[:5]; xs=np.array([q[0] for q in ys]); yy=np.array([q[1] for q in ys]); yy=nd.gaussian_filter1d(yy,1.5) if len(yy)>3 else yy
    yl=lambda x: np.interp(x,xs,yy)
    u=v.copy(); th=int(round(.1*A*F))+1; gp=int(round(.26*A*F)); W=v.shape[1]
    for c in range(max(0,int((x0-3)*F)),min(W,int((x1+6)*F))):
        for k in range(5):
            y=int(round((yl(c/F)+k*A)*F)); up=v[y-gp,c]>.4; dn=v[y+gp,c]>.4
            if not(up and dn): u[y-(0 if up else th):y+(1 if dn else th+1),c]=0
    return u,yl
# the model notes, cut from the scan itself (it is metal type): page, staff, box x0 y0 x1 y1 and the middle of the head,
# in pixels of the page; 4: two forms, as the head stands on a line or between two
MODELS={'4':[(58,2,(127.6,546.2,139.1,577.4),(133.3,551.1)),(58,2,(112.9,551.5,125.4,588.3),(118.4,557.1))],
 '2':[(58,2,(172.9,536.2,184.5,564.9),(177.8,551.6)),(58,2,(411.5,536.2,424,564.9),(416.5,551.6))],
 '1':[(58,2,(158.4,532.9,170.5,557.1),(164.4,545.1)),(58,2,(427.7,545.5,441.2,569.6),(434.4,557.4))],
 '.':[(58,2,(188.4,546.6,200.5,557.2),(194.4,552))],'b':[(58,2,(816.7,517.8,832.8,544.4),(825,534))],'K':[(58,2,(81.1,565,94.9,596.7),(88,571))]}
def models():
    got={}; out=[]
    for t,l in MODELS.items():
        for p,k,(a,b,c,d),(hx,hy) in l:
            if p not in got: im,v=prepare(p); got[p]=(v,staves(v))
            v,st=got[p]; q=st[k]; u,_=lines_out(v,q); out.append((t,u[int(b*F):int(d*F),int(a*F):int(c*F)].copy(),(hx-a)*F,(hy-b)*F,q[3]))
    return out
_M=None
def ncc(z,T):
    T0=T-T.mean(); n=T.size; one=np.ones_like(T)
    num=corr(z,T0); m=corr(z,one)/n; s2=np.maximum(corr(z*z,one)/n-m*m,1e-4)
    return num/np.sqrt(s2*n*(T0*T0).sum())
def read(p):
    global _M
    if _M is None: _M=models()
    im,v=prepare(p); H,W=v.shape; res=[]
    for st in (open_staves if OPEN else staves)(v):
        x0,y0,x1,A=st[:4]; bars=sorted(st[5:]); u,yl=lines_out(v,st)
        t=max(0,int((y0-4*A)*F)); b=min(H,int((y0+7.4*A)*F)); l=max(0,int((x0-8)*F)); z=u[t:b,l:min(W,int((x1+16)*F))]; C=[]
        for ty,T,hx,hy,A1 in _M:
            T=nd.zoom(T,A/A1,order=1); hx*=A/A1; hy*=A/A1; m=ncc(z,T); h,w=T.shape
            pk=(m==nd.maximum_filter(m,size=(int(.5*A*F),int(.5*A*F))))&(m>.64)
            for cy,cx in zip(*np.where(pk)):
                x=(l+cx-(w-1)/2+hx)/F; y=(t+cy-(h-1)/2+hy)/F; d=(yl(x)+4*A-y)/(A/2)
                if x0+3<x<x1+6 and -2.6<d<12.6: C.append((m[cy,cx]-(.06 if ty=='.' else 0),x,y,d,ty))
        C.sort(reverse=True); N=[]
        for c in C:
            if all(abs(c[1]-q[1])>(.9 if c[4]=='.' else .62)*A or (c[4]!='.' and abs(c[2]-q[2])>2.2*A) for q in N): N.append(c)
        N.sort(key=lambda q:q[1]); res.append((x0,y0,x1,A,[q for q in N],[q-x0 for q in bars]))
    return im,res
def words(x0,A,items,bars,raw=False):
    out=[]
    for s,x,y,d,ty in items:
        if ty=='K': continue
        if OPEN and ty in '.2' and (d>9.6 or (ty=='.' and s<.72)): continue     # a joint of the lines
        D=d+(.15 if d<8.6 else -.05 if d>9 else 0)*(ty=='2'); f=abs(D-round(D)); n=('flat' if ty=='b' else name(round(D))+ty)+('?' if f>.38 or s<.70 else '')+(f'[{D:.2f},{s:.2f}]' if raw else ''); out.append((x-x0,n))
    for b in bars: out=[q for q in out if abs(q[0]-b)>.4*A]+[(b,'|')]
    return sorted(out)
COL={'4':(0,150,0),'2':(210,0,0),'1':(150,0,200),'.':(240,130,0),'b':(0,90,255)}
if __name__=='__main__':
    a=argparse.ArgumentParser(); a.add_argument('page',type=int,nargs='+'); a.add_argument('-o'); a.add_argument('-d',action='store_true'); a.add_argument('-t',action='store_true'); a=a.parse_args(); OPEN=a.t
    for p in a.page:
        im,res=read(p); S=2; big=im.convert('RGB').resize((im.width*S,im.height*S),Image.LANCZOS); dr=ImageDraw.Draw(big,'RGBA')
        print(f'== {p}',flush=True)
        for k,(x0,y0,x1,A,items,B) in enumerate(res):
            ws=words(0,A,items,[x0+b for b in B],a.d)
            print(f'x: {x0:.0f}, y: {y0:.1f}, w: {x1-x0:.0f}, a: {A:.2f}, "'+' '.join(f'{n}@{x:.0f}' for x,n in ws)+'"',flush=True)
            # rulers in pixels of the page, and the readings as dots on the heads: green a quarter, red a half, violet a whole
            for X in range(int(x0//25*25),int(x1)+1,25):
                dr.line([(X*S,(y0-6*A)*S),(X*S,(y0+7*A)*S)],fill=(0,120,255,90 if X%50==0 else 45),width=1)
                if X%50==0: dr.text((X*S+2,(y0-6*A)*S),str(X),fill=(0,90,255,200),font_size=17)
            for s_,x,y,d,ty in items:
                if ty in COL: dr.ellipse([(x*S-4,y*S-4),(x*S+4,y*S+4)],fill=COL[ty]+(255,))
        for Y in range(0,im.height,20):
            dr.line([(0,Y*S),((14 if Y%100 else 24)*S,Y*S)],fill=(0,120,255,160),width=1)
            if Y%40==0: dr.text((2,Y*S),str(Y),fill=(0,90,255,220),font_size=17)
        if a.o: big.save(f'{a.o}/s{p}.png')
