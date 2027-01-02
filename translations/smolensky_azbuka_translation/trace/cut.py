"""cut.py [NAME...]: traces the pieces listed in pieces.txt (all, or the named ones) to ../img/NAME.svg, cut to their ink, and
writes their places to ../img/pieces.json: NAME -> [x, y, width, height, baseline], in pixels of the page.
pieces.txt: name page x0 y0 x1 y1 [b=BASELINE] [k=THRESHOLD] [e=x0,y0,x1,y1] [m=AREA] [l=X,Y] [red] [soft]
            name page x0 y0 x1 @FILE [e=…]
  fine: from the finer scan (layers.py); the cinnabar is traced then, also with soft.
  @FILE: a strip of neumes over a staff; the staff that follows put("NAME") in ../FILE tells where the strip ends, and which
  of its notes stand out above the top line and are to be kept out of the strip.
  f=X0,X1: a fold or the shadow of the gutter between X0 and X1: each column of pixels is taken by its own tone.
  g=X0,X1: the same, and the ink, pale in the shadow, made as dark as elsewhere.
  w=X0,X1: a fold, between X0 and X1, with no cinnabar in it.
  c=x0,y0,x1,y1: what lies there is cinnabar (pages 1120 and 1121, from a grey scan).
  red: the cinnabar alone; black: the black alone; ink: all of it black (where there is no cinnabar); soft: the cinnabar not traced, but kept in its soft tones as NAME-r.png
  (the tables, where the marks are too small to trace). Pages 143-170, the tables, are measured from the corner of the picture."""
import sys, json, os, re; sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from layers import *
here=os.path.dirname(os.path.abspath(__file__)); out=here+'/../img'; J=out+'/pieces.json'
meta=json.load(open(J)) if os.path.exists(J) else {}
def fold(im,x0,x1,gain=False):
    f=size(im); a=np.array(im).astype(float); q=a[:,x0*f:x1*f]; was=q.copy()
    for c in range(3): q[...,c]*=230/np.maximum(nd.gaussian_filter1d(nd.percentile_filter(q[...,c],72,size=(71*f,1)),8*f,axis=0),20)
    if gain:   # the ink in the shadow is pale as well: as dark there as on the open page
        g=q.mean(axis=2); lo=nd.gaussian_filter1d(nd.minimum_filter1d(np.percentile(g[471*f:1290*f],1.5,axis=0),9*f),2*f); k=np.clip(165/np.maximum(230-lo,1),1,2.6)
        q[:]=230+(q-230)*k[None,:,None]
    if f>1:   # passing gradually into what lies beside it
        n=x1*f-x0*f; r=np.clip((np.arange(n)+.5)/(5*f),0,1); r=r if x1>1180 else np.minimum(r,r[::-1]); q[:]=r[None,:,None]*q*1.0+(1-r)[None,:,None]*was*(230/np.maximum(np.percentile(was,72,axis=(0,1)),20))
    a[:,x0*f:x1*f]=np.clip(q,0,255); return Image.fromarray(a.astype('uint8'))
def soft(im,box,bk,er=()):
    # the scan keeps colour more coarsely than brightness: the shape of a mark from the brightness, that it is red from the colour
    F=4; P=10; W,H=box[2]-box[0],box[3]-box[1]
    a=np.array(im.crop((box[0]-P,box[1]-P,box[2]+P,box[3]+P)).resize(((W+2*P)*F,(H+2*P)*F),Image.LANCZOS)).astype(float)/255
    red=nd.gaussian_filter(a[...,0]-(a[...,1]+a[...,2])/2,F*.8); red-=nd.median_filter(red[::F,::F],size=31).repeat(F,0).repeat(F,1)[:red.shape[0],:red.shape[1]]
    L=a@np.array([.15,.70,.15]); s=L[::F,::F]; bg=nd.gaussian_filter(nd.percentile_filter(s,75,size=13),3); bg=nd.zoom(bg,F,order=1)[:L.shape[0],:L.shape[1]]
    L=L+.35*(L-nd.gaussian_filter(L,F*1.3))            # a little sharper
    al=np.clip((bg-L-.055)/.17,0,1)*np.clip((red-.035)/.035,0,1)
    black=np.pad(nd.binary_dilation(bk[::K//F,::K//F],iterations=2),P*F); al[black]=0
    lab,n=nd.label(al>.3); ok=np.isin(lab,1+np.where(nd.sum(al>.3,lab,range(1,n+1))>=3*F*F)[0]) if n else lab>0
    al*=np.clip(nd.gaussian_filter(nd.binary_dilation(ok,iterations=3).astype(float),1),0,1); al=al[P*F:-P*F,P*F:-P*F]
    for e in er: al[max(0,int((e[1]-box[1])*F)):max(0,int((e[3]-box[1])*F)),max(0,int((e[0]-box[0])*F)):max(0,int((e[2]-box[0])*F))]=0
    return Image.fromarray(np.dstack([np.full(al.shape,196),np.full(al.shape,40),np.full(al.shape,27),al*255]).astype('uint8'),'RGBA')
DEG={'C,':-3,'D,':-2,'E,':-1,**{c:i for i,c in enumerate('FGABcdefgabCD')}}
def notes_over(f,name,y1):
    t=open(f'{here}/../{f}').read(); q=r'([\d.]+), ([\d.]+), ([\d.]+), ([\d.]+),\s*"([^"]*)"'
    m=re.search(rf'sig\(c, {name[1:]}, '+q,t) if re.fullmatch(r'z\d+',name) else re.compile(r'st\(at, '+q).search(t,t.index(f'put("{name}")')); x,y,w,A=map(float,m.groups()[:4]); e=[]
    for q in m[5].split():
        n,nx=q.split('@'); nx=float(nx)
        if n=='|' or '/' in n: continue
        if n=='flat' or n[0]=='-': e.append((nx-(1.2 if n=='flat' else 2.6)*A,y-2.3*A,nx+(1 if n=='flat' else -.5)*A,y+2))
        if n=='flat': continue
        n=n.strip('-^'); hy=y+(4-DEG[n[:-1]]/2)*A; ty=n[-1]; up={'2':1.5,'4':.5,'8':.5,'1':1.0,'.':.5}[ty]; a,b={'2':(.65,1.0),'1':(.65,.65),'.':(.6,.6)}.get(ty,(.65,.8))
        if hy-up*A<y and ty=='2': e+=[(nx-a*A,hy-.6*A,nx+b*A,y+2),(nx+.1*A,hy-up*A,nx+.8*A,y+2)]   # the head, and its thin stem
        elif hy-up*A<y: e.append((nx-a*A,hy-up*A,nx+b*A,y+2))
    return (y-2.5 if y1 is None else y1),e
for l in open(here+'/pieces.txt'):
    l=l.split('#')[0].split()
    if not l or (sys.argv[1:] and l[0] not in sys.argv[1:]): continue
    name,p=l[0],int(l[1]); at=[x[1:] for x in l if x[0]=='@']; l=[x for x in l if x[0]!='@']; ov=[]
    if at: y1,ov=notes_over(at[0],name,None); l.insert(5,str(y1))
    b=[int(float(v)) for v in l[2:6]]; o=dict(x.split('=') for x in l[6:] if '=' in x and x[0] not in 'efgcw'); fl=[x for x in l[6:] if '=' not in x]
    er=[tuple(map(float,x[2:].split(','))) for x in l[6:] if x.startswith('e=')]+ov
    dx,dy=(10,471) if 143<=p<1000 else (0,0); B=[b[0]+dx,b[1]+dy,b[2]+dx,b[3]+dy]; er=[(e[0]+dx,e[1]+dy,e[2]+dx,e[3]+dy) for e in er]
    hi='fine' in fl; im=fine(p) if hi else page(p)
    for q in l[6:]:
        if q[:2] in ('f=','g='): im=fold(im,*[int(float(v))+dx for v in q[2:].split(',')],gain=q[0]=='g')
    bk,rd=layers(im,B,float(o.get('k',.66)),er)
    cin=[tuple(float(v) for v in x[2:].split(',')) for x in l[6:] if x.startswith('c=')]
    if cin:
        pale=layers(im,B,.86,er)[0]
        for e in cin:
            s=np.s_[max(0,int((e[1]-b[1])*K)):int((e[3]-b[1])*K),max(0,int((e[0]-b[0])*K)):int((e[2]-b[0])*K)]; rd[s]=pale[s]; bk[s]=False
    if 'l' in o:   # the names at the left of the staves: the black out, left of X and below Y
        lx,ly=map(float,o['l'].split(',')); bk[max(0,int((ly-b[1])*K)):,:max(0,int((lx-b[0])*K))]=False
    if 'm' in o or 'soft' in fl:   # specks: smaller than m pixels, or the tops and tails of letters cut by the edge of a strip
        lab,n=nd.label(bk,np.ones((3,3)))
        if n:
            ar=nd.sum(bk,lab,range(1,n+1))/K/K; bad=ar<float(o.get('m',0))
            if 'soft' in fl:
                ed=set(np.unique(lab[:3]))|set(np.unique(lab[-3:])); sl_=nd.find_objects(lab)
                for i,o_ in enumerate(sl_):   # bits of the rules, and the edge of the paper, at the sides
                    h,w,l_,r_=o_[0].stop-o_[0].start,o_[1].stop-o_[1].start,o_[1].start,bk.shape[1]-o_[1].stop
                    if min(l_,r_)<14*K and h>2.5*w and w<5*K and (min(l_,r_)<K or h>24*K) or r_<3*K and h>50*K or min(l_,r_)<16*K and h>100*K and w<25*K: bad[i]=True
                    elif ar[i]<9 and not (lab[max(0,o_[0].start-22*K):o_[0].stop+22*K,max(0,o_[1].start-22*K):o_[1].stop+22*K]*(lab[max(0,o_[0].start-22*K):o_[0].stop+22*K,max(0,o_[1].start-22*K):o_[1].stop+22*K]!=i+1)).any(): bad[i]=True   # a speck by itself
                bad|=np.array([(i in ed) and (sl_[i-1][0].stop-sl_[i-1][0].start)<9*K and ar[i-1]<22 for i in range(1,n+1)])
            bk&=~np.isin(lab,1+np.where(bad)[0])
    if 'ink' in fl: bk|=rd; rd[:]=False
    if 'red' in fl: bk[:]=False
    if hi:   # a long thin streak of red, by itself, is the shadow of a fold
        lab,n=nd.label(rd)
        for i,s in enumerate(nd.find_objects(lab)):
            h,w_=s[0].stop-s[0].start,s[1].stop-s[1].start
            if h>24*K and h>4.5*w_:
                q=tuple(slice(max(0,v.start-4*K),v.stop+4*K) for v in s); c=lab[q]==i+1
                if ((bk[q]|rd[q])&~c).mean()<.04: rd[q][c]=False
    for q in l[6:]:   # no cinnabar between X0 and X1, only the colour of a fold
        if q[:2]=='w=': u,v=(int((float(v)-b[0])*K) for v in q[2:].split(',')); rd[:,max(0,u):v]=False
    if 'black' in fl or 'soft' in fl and not hi: rd[:]=False
    if 'soft' in fl:
        if not hi: soft(im,B,bk,er).save(f'{out}/{name}-r.png',optimize=True)
        y0=x0=0; y1,x1=bk.shape
    else:
        ys,xs=np.where(bk|rd); x0,x1,y0,y1=max(0,xs.min()-4),xs.max()+5,max(0,ys.min()-4),ys.max()+5
    save(f'{out}/{name}.svg',[bk[y0:y1,x0:x1],rd[y0:y1,x0:x1]])
    meta['fine']=sorted(set(meta.get('fine',[]))-{name}|({name} if hi else set()))
    meta[name]=[round(float(v),2) for v in (b[0]+x0/K,b[1]+y0/K,(x1-x0)/K,(y1-y0)/K,float(o.get('b',b[1]+y1/K)))]; print(name,meta[name],flush=True)
json.dump(meta,open(J,'w'),indent=0,sort_keys=True)
