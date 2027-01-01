"""cut.py [NAME...]: traces the pieces listed in pieces.txt (all, or the named ones) to ../img/NAME.svg, cut to their ink, and
writes their places to ../img/pieces.json: NAME -> [x, y, width, height, baseline], in pixels of the page.
pieces.txt: name page x0 y0 x1 y1 [b=BASELINE] [k=THRESHOLD] [e=x0,y0,x1,y1] [m=AREA] [red] [soft]
  red: the cinnabar alone; black: the black alone; soft: the cinnabar not traced, but kept in its soft tones as NAME-r.png
  (the tables, where the marks are too small to trace). Pages 143-170, the tables, are measured from the corner of the picture."""
import sys, json, os; sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from layers import *
here=os.path.dirname(os.path.abspath(__file__)); out=here+'/../img'; J=out+'/pieces.json'
meta=json.load(open(J)) if os.path.exists(J) else {}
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
for l in open(here+'/pieces.txt'):
    l=l.split('#')[0].split()
    if not l or (sys.argv[1:] and l[0] not in sys.argv[1:]): continue
    name,p=l[0],int(l[1]); b=[int(float(v)) for v in l[2:6]]; o=dict(x.split('=') for x in l[6:] if '=' in x and x[0]!='e'); fl=[x for x in l[6:] if '=' not in x]
    er=[tuple(map(float,x[2:].split(','))) for x in l[6:] if x.startswith('e=')]
    dx,dy=(10,471) if p>=143 else (0,0); B=[b[0]+dx,b[1]+dy,b[2]+dx,b[3]+dy]; er=[(e[0]+dx,e[1]+dy,e[2]+dx,e[3]+dy) for e in er]
    im=page(p); bk,rd=layers(im,B,float(o.get('k',.66)),er)
    if 'm' in o or 'soft' in fl:   # specks: smaller than m pixels, or the tops and tails of letters cut by the edge of a strip
        lab,n=nd.label(bk,np.ones((3,3)))
        if n:
            ar=nd.sum(bk,lab,range(1,n+1))/K/K; bad=ar<float(o.get('m',0))
            if 'soft' in fl:
                ed=set(np.unique(lab[:3]))|set(np.unique(lab[-3:])); sl_=nd.find_objects(lab)
                bad|=np.array([(i in ed) and (sl_[i-1][0].stop-sl_[i-1][0].start)<9*K and ar[i-1]<22 for i in range(1,n+1)])
            bk&=~np.isin(lab,1+np.where(bad)[0])
    if 'red' in fl: bk[:]=False
    if 'black' in fl or 'soft' in fl: rd[:]=False
    if 'soft' in fl:
        soft(im,B,bk,er).save(f'{out}/{name}-r.png',optimize=True); y0=x0=0; y1,x1=bk.shape
    else:
        ys,xs=np.where(bk|rd); x0,x1,y0,y1=max(0,xs.min()-4),xs.max()+5,max(0,ys.min()-4),ys.max()+5
    save(f'{out}/{name}.svg',[bk[y0:y1,x0:x1],rd[y0:y1,x0:x1]])
    meta[name]=[round(float(v),2) for v in (b[0]+x0/K,b[1]+y0/K,(x1-x0)/K,(y1-y0)/K,float(o.get('b',b[1]+y1/K)))]; print(name,meta[name],flush=True)
json.dump(meta,open(J,'w'),indent=0,sort_keys=True)
