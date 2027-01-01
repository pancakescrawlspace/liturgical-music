"""staff.py PAGE...: the staves of a page, read from the scan: places, bar lines, and the notes as x:pitch+value (x: left edge
of the head), ready for `staff` in tables.typ. Shapes not understood are printed as '?w h'."""
import sys,json,numpy as np
from PIL import Image
from scipy import ndimage as nd
NAMES='F G A B c d e f g a b cc dd ee ff'.split()
K=3
TEXT=False   # a staff in the line of the text
def staves(a):
    d=nd.binary_closing(a<172,np.ones((1,13))); h=nd.binary_opening(d,np.ones((1,45))); l,n=nd.label(h,np.ones((3,3))); L=[]
    for i,o in enumerate(nd.find_objects(l),1):
        if o[1].stop-o[1].start<60: continue
        ys,xs=np.where(l==i); L.append([xs.min(),xs.max(),ys.mean()])
    # pieces of one line
    L.sort(key=lambda r:r[2]); S=[]
    used=set()
    for i,r in enumerate(L):
        if i in used: continue
        g=[i]
        for j in range(len(L)):
            if j!=i and j not in used and -1<L[j][2]-r[2]<47 and min(L[j][1],r[1])-max(L[j][0],r[0])>25: g.append(j)
        ys=sorted(L[j][2] for j in g); 
        rows=[]
        for y in ys:
            if rows and y-rows[-1][-1]<4: rows[-1].append(y)
            else: rows.append([y])
        m=[np.mean(q) for q in rows]
        best=None
        for y in m:
            for st in (9.7,9.9,10.1):
                hit=[min(m,key=lambda v:abs(v-y-q*st)) for q in range(5)]; e=[abs(v-y-q*st) for q,v in enumerate(hit)]
                if sum(v<1.6 for v in e)>=4 and (best is None or (sum(v<1.6 for v in e),-sum(min(v,2) for v in e))>best[0]): best=((sum(v<1.6 for v in e),-sum(min(v,2) for v in e)),y,y+4*st)
        if best:
            x0=min(L[j][0] for j in g); x1=max(L[j][1] for j in g)
            hh=nd.binary_opening(nd.binary_closing(a<178,np.ones((1,7))),np.ones((1,18)))[:,x0:x1+1]
            bb=(-1,)
            for y in np.arange(best[1]-24,best[1]+16,.5):
                for st in (9.7,9.8,9.9,10.0):
                    cv=[max(hh[int(round(y+q*st))+e].mean() for e in (-1,0,1)) for q in range(5)]; sc=min(cv)+.2*sum(hh[int(round(y+q*st))].mean() for q in range(5))
                    if sc>bb[0]: bb=(sc,y,y+4*st,min(cv))
            if bb[3]<.3 or any(abs(bb[1]-z[2])<20 and min(z[1],x1)-max(z[0],x0)>20 for z in S): used|=set(g); continue
            m=[bb[1],bb[2]]; g=[j for j in g if m[0]-3<L[j][2]<m[1]+3]
            if not g: continue
            # extend with pieces sharing the rows
            x0=min(L[j][0] for j in g); x1=max(L[j][1] for j in g); ch=True
            while ch:
                ch=False
                for j in range(len(L)):
                    if j not in g and j not in used and m[0]-4<L[j][2]<m[-1]+4 and L[j][0]<x1+30 and L[j][1]>x0-30:
                        g.append(j); x0=min(x0,L[j][0]); x1=max(x1,L[j][1]); ch=True
            used|=set(g); hh=nd.binary_opening(nd.binary_closing(a<178,np.ones((1,7))),np.ones((1,18)))
            v=np.zeros(a.shape[1])
            for q in range(5):
                yy=int(round(m[0]+q*(m[-1]-m[0])/4)); v+=hh[yy-2:yy+3].any(0)
            while x0>2 and v[max(0,x0-9):x0].max()>=2: x0-=1
            while x1<a.shape[1]-3 and v[x1+1:x1+10].max()>=2: x1+=1
            S.append((int(x0),int(x1),m[0],m[-1]))
    return S
yt_=lambda o:o[3]
def read(a,S,verbose=False,noclef=False):
    x0,x1,y0,y1=S; big=None
    X0,Y0=x0-6,int(y0)-26; im=Image.fromarray(a[Y0:int(y1)+20,X0:x1+8].astype('uint8')); big=np.array(im.resize((im.width*K,im.height*K),Image.BICUBIC)).astype(float)
    d=big<150
    # lines: follow each of them along x (a slant of a pixel or two)
    g=(y1-y0)/4; W=d.shape[1]; prof=np.zeros(d.shape[0]); ln=[]
    long=nd.binary_opening(nd.binary_closing(big<175,np.ones((1,9*K))),np.ones((1,16*K)))
    for i in range(5):
        yy=(y0-Y0+i*g)*K; pts=[]
        for c in range(0,W,10*K):
            b=long[int(yy-4*K):int(yy+4*K),c:c+10*K]; r=b.sum(1)
            if r.max()>5*K:
                pts.append((c+5*K,yy-4*K+ (r*np.arange(len(r))).sum()/r.sum()))
        if len(pts)>3:
            px_,py=np.array(pts).T; k=np.polyfit(px_,py,1); res=abs(py-np.polyval(k,px_)); ok=res<1.2*K; k=np.polyfit(px_[ok],py[ok],1); ln.append(np.polyval(k,np.arange(W)))
        else: ln.append(np.full(W,yy))
    ln=np.array(ln); gg=(ln[4]-ln[0]).mean()/4
    c=d.copy()
    for l in ln:
        for x in range(W):
            y=int(round(l[x])); col=d[:,x]; lo=max(0,y-K)
            seg=[v for v in range(max(0,y-K),min(len(col),y+K+1)) if col[v]]
            if not seg: continue
            p,q=seg[0],seg[-1]
            while p>0 and col[p-1]: p-=1
            while q<len(col)-1 and col[q+1]: q+=1
            if q-p+1<=3.4*K: c[p:q+1,x]=False
    c=nd.binary_closing(c,np.ones((K+1,1)))
    lab,n=nd.label(c,np.ones((3,3))); out=[]; bars=[]; comps=[]
    for i,o in enumerate(nd.find_objects(lab),1):
        m=lab[o]==i; ar=m.sum()/K/K; w=(o[1].stop-o[1].start)/K; h=(o[0].stop-o[0].start)/K
        if ar<7: continue
        xl=o[1].start/K+X0; yt=o[0].start/K; yb=o[0].stop/K
        if TEXT:    # parts of the lines of text above and below
            xi=min(W-1,max(0,o[1].start)); tp=ln[0][xi]/K; bt=ln[4][xi]/K
            if yt<.5 or yb>c.shape[0]/K-.5 or yt>bt+2 or (yb<tp-2 and not(4.5<w<10 and 4.5<h<10 and abs(w-h)<3)): continue
        comps.append((xl,w,yt,yb,ar,m))
    comps.sort(key=lambda c:c[0])
    def pit(y,x): # y,x in crop px
        xi=min(W-1,max(0,int((x-X0)*K))); return round(2*(ln[4][xi]/K-y)/(gg/K))+0  # half-steps above the bottom line
    def nm(v): v=v  ; return NAMES[v] if 0<=v<len(NAMES) else f'?{v}'
    dia=[]
    for xl,w,yt,yb,ar,m in comps:
        h=yb-yt; xi=min(W-1,max(0,int((xl-X0)*K))); top=ln[0][xi]/K; bot=ln[4][xi]/K
        if w<6 and yt<top+4 and yb>bot-4 and h>gg/K*3.5: bars.append(xl+w/2); continue
        if yb<top-14 and h>9: continue
        out.append([xl,w,h,(yt-Y0*0),yb,ar,m])
    res=[]; i=0
    small=[o for o in out if o[2]<12.5 and o[1]<13]; rest=[o for o in out if o not in small]
    for o in small:
        xl,w,h,yt,yb,ar,m=o; cy=(yt+yb)/2; res.append([xl,'D' if ar>28 else 'o',cy,o,w])
    for o in rest:
        xl,w,h,yt,yb,ar,m=o
        prof=m.sum(1)/K
        if h>=19.5 and w<15:
            # head: rows at the top wider than the stem
            rows=np.where(prof>5)[0]; cy=yt+(rows.min()+rows.max())/2/K if len(rows) else yt+4; res.append([xl,'4',cy,o,w])
        elif h>=12 and w<14: 
            rows=np.where(prof>5)[0]; cy=yt+(rows.min()+rows.max())/2/K if len(rows) else (yt+yb)/2; res.append([xl,'2',cy,o,w])
        else: res.append([xl,'?%dx%d'%(w,h),(yt+yb)/2,o,w])
    res.sort(key=lambda r:r[0]); toks=[]; k=0; lastx=lasty=-99; clef=None
    if noclef: clef=-99
    while k<len(res):
        xl,t,cy,o,w=res[k]
        if clef is None: clef=xl; k+=1; continue
        if xl<clef+10 : k+=1; continue
        p=pit(cy,xl)
        if t=='D':
            lastx,lasty=-99,-99
            if k+1<len(res) and res[k+1][1] in 'D' and abs(res[k+1][0]-xl)<4:
                q=pit(res[k+1][2],xl); lo,hi=min(p,q),max(p,q); toks.append(f'{min(xl,res[k+1][0]):.0f}:{nm(lo+ (1 if hi-lo==2 else 0))}1'+('' if hi-lo==2 else f'!{hi-lo}')); k+=2; continue
            toks.append(f'{xl:.0f}:?D{nm(p)}')
        elif t=='o':
            if toks and not toks[-1].endswith('.') and 2.5<w<7.5 and 2.5<o[2]<7.5 and 9<xl-lastx<26 and abs(cy-lasty)<7: toks[-1]+='.'
        elif t in '42':
            lastx,lasty=xl,cy
            if toks and toks[-1].endswith(':b2') and 5<xl-float(toks[-1].split(':')[0])<22 and nm(p) in('b','a','cc'): toks.pop(); toks.append(f'{xl:.0f}:_b{t}'); k+=1; continue
            toks.append(f'{xl:.0f}:{nm(p)}{t}'+(f'({w:.0f}x{o[2]:.0f})' if verbose else ''))
        elif 15.5<w<20 and 20<o[2]<38 and -2<yt_(o)<99 and nm(pit(cy,xl)) and o[3]<30: toks.append(f'{xl+8.5:.0f}:_b'+('2' if o[2]<26 else '4')); lastx,lasty=xl+8.5,cy
        elif t.startswith('?') and 10<w<18 and o[2]<8 and toks and toks[-1][-1]=='2' and xl-float(toks[-1].split(':')[0])<10: toks[-1]+='.'
        elif w>10 and nm(p)!='?-24': toks.append(f'{xl:.0f}:{nm(p)}{t}')
        k+=1
    yt=ln[0].mean()/K+Y0
    return dict(x0=x0,x1=x1,y=round(float(yt),1),g=round(float(gg/K),2),clef=clef,bars=[round(float(b)) for b in bars],notes=' '.join(toks))
def force(a,x0,x1,y):
    hh=nd.binary_opening(nd.binary_closing(a<178,np.ones((1,7))),np.ones((1,18)))[:,x0:x1+1]; bb=(-1,)
    for v in np.arange(y-7,y+7,.5):
        for st in (9.7,9.8,9.9,10.0,10.1):
            cv=[max(hh[int(round(v+q*st))+e].mean() for e in (-1,0,1)) for q in range(5)]; sc=min(cv)+.2*sum(cv)
            if sc>bb[0]: bb=(sc,v,v+4*st)
    return (x0,x1,bb[1],bb[2])
def clean(t):
    return ' '.join(u for u in t.split(' ') if '?' not in u or 'x' in u.split('?')[1] and not u.endswith('x1') and not u.endswith('x0') or '!' in u)
if __name__=='__main__':
    MAN=json.load(open('staves-man.json'))
    for p in sys.argv[1:]:
        a=np.array(Image.open(f'pg/p-{p}.jpg').convert('L')).astype(float); m=[force(a,*q) for q in MAN.get(p,[])]
        for S in sorted(m+[s for s in staves(a) if not any(abs(s[2]-q[2])<22 and min(s[1],q[1])-max(s[0],q[0])>20 for q in m)],key=lambda s:(round(s[2]/12),s[0])):
            r=read(a,S); xs=[b for b in r['bars'] if r['x0']+4<b<r['x1']-4]
            print(p,'staff(%d, %d, %.1f, clef: %.0f, bars: (%s), g: %.1f, "%s")'%(r['x0'],r['x1'],r['y'],r['clef'] or 0,''.join('%d, '%b for b in xs),r['g'],clean(r['notes'])),flush=True)
