"""marks.py PAGE...: proposes the names of the cinnabar marks of the rows of a page (nearest of those already named in the edition),
adds small grey marks that trace2.py missed, and draws a sheet per page to check them: marks-PAGE.png"""
import sys,re,json,glob,os,numpy as np
from PIL import Image,ImageDraw,ImageFont
from scipy import ndimage as nd
D=os.path.expanduser('~/dev/liturgical-music/translations/metallov_azbuka_translation'); M=json.load(open('tr2/z.json')); IM={}
def img(p):
    if p not in IM: IM[p]=np.array(Image.open(f'pg/p-{p}.jpg').convert('L')).astype(float)
    return IM[p]
def feat(p,b):
    a=img(p); x0,y0,x1,y1=b; c=Image.fromarray(a[int(y0):int(np.ceil(y1)),int(x0):int(np.ceil(x1))].astype('uint8')).resize((16,16),Image.BICUBIC)
    v=255-np.array(c).astype(float); v=nd.gaussian_filter(v,.7); v/=np.linalg.norm(v)+1e-6; return np.concatenate([v.ravel(),[(x1-x0)/22,(y1-y0)/22]])
T=[]; ITEMS=json.load(open('items.json'))
SRC=[(i,n) for f in glob.glob(D+'/*.typ') for i,n in re.findall(r'(?:zz|row)\("([0-9]+\.[0-9]+[a-z]?)", *"([^"]*)"',open(f).read())]
for i,n in SRC:
    p,q=i.split('.'); p=f'{int(p):03d}'
    if p in sys.argv[1:]: continue
    m=M[f'p{p}-{q}']; ns=n.split()
    for k,pl in zip(ns,m[3]):
        if '@' in k or k in('-','line'): continue
        x,y=m[4]; b=(pl[0]+x,pl[1]+y,pl[2]+x,pl[3]+y)
        if b[2]-b[0]>2 and b[3]-b[1]>2: T.append((k,feat(p,b)))
if __name__=='__main__':
    print(len(T),'known marks'); F=np.array([t[1] for t in T]); ft=ImageFont.truetype('/System/Library/Fonts/Supplemental/Arial.ttf',15); OUT=json.load(open('marks.json')) if os.path.exists('marks.json') else {}
    def name(p,b):
        d=((F-feat(p,b))**2).sum(1); o=np.argsort(d)[:5]; V={}
        for j in o: V[T[j][0]]=V.get(T[j][0],0)+1/(d[j]+.02)
        return max(V,key=V.get),float(d[o[0]])
    for p in sys.argv[1:]:
        a=img(p); org={}; rows=sorted([k for k in M if k.startswith(f'p{p}-')],key=lambda k:int(re.sub(r'\D','',k.split('-')[1]))); tiles=[]
        for k in rows:
            m=M[k]; X,Y=m[4]; ink=m[5]; x0,y0=int(X+min(0,ink[0])-40),int(Y-10); x1,y1=int(X+m[0]+30),int(Y+m[1]+10)
            have=[(pl[0]+X,pl[1]+Y,pl[2]+X,pl[3]+Y) for pl in m[3]]; nm=[]
            for pl,b in zip(m[3],have): nm.append(('line',0) if len(pl)>4 else name(p,b))
            K=4; c=Image.fromarray(a[y0:y1,x0:x1].astype('uint8')); g=nd.gaussian_filter(np.array(c.resize((c.width*K,c.height*K),Image.BICUBIC)).astype(float),1); l,n=nd.label(g<205,np.ones((3,3))); ex=[]
            for i,o in enumerate(nd.find_objects(l),1):
                w=(o[1].stop-o[1].start)/K; h=(o[0].stop-o[0].start)/K
                if (int(p)<55 or (D0:=ITEMS[p][int(k.split('-')[1])][1]) and D0[1]-7<y0+(o[0].start+o[0].stop)/2/K<D0[3]+4 and D0[0]-37<x0+(o[1].start+o[1].stop)/2/K<D0[2]+1) and 5<h<22 and 2.5<w<30 and np.percentile(g[o][l[o]==i],8)>84:
                    b=(x0+o[1].start/K,y0+o[0].start/K,x0+o[1].stop/K,y0+o[0].stop/K)
                    if all(min(b[2],q[2])-max(b[0],q[0])<1 or min(b[3],q[3])-max(b[1],q[1])<1 for q in have): ex.append(b)
            en=[name(p,b) for b in ex]; s=' '.join([q for q,_ in nm]+[f'{q}@{(b[0]+b[2])/2:.0f},{(b[1]+b[3])/2:.0f}' for (q,_),b in zip(en,ex)]); OUT[k]=s; print(k,s,flush=True)
            z=2.4; t=Image.fromarray(a[y0:y1,x0:x1].astype('uint8')).resize((int((x1-x0)*z),int((y1-y0)*z)),Image.BICUBIC).convert('RGB'); tt=Image.new('RGB',(max(t.width+60,300),t.height+22),'white'); tt.paste(t,(0,22)); d=ImageDraw.Draw(tt); d.text((2,2),k,fill='black',font=ft)
            for j,((q,e),b) in enumerate(zip(nm+en,have+ex)):
                r=[(b[0]-x0)*z,(b[1]-y0)*z+22,(b[2]-x0)*z,(b[3]-y0)*z+22]; col='red' if j<len(have) else 'blue'; d.rectangle(r,outline=col); d.text((r[0],r[1]-16),q if e<.35 else q+'?',fill=col,font=ft)
            tiles.append(tt); org[k]=[x0,y0,z]
        W=1700; x=y=h=0; pos=[]
        for t in tiles:
            if x+t.width>W and x: x=0; y+=h+6; h=0
            pos.append((x,y)); x+=t.width+10; h=max(h,t.height)
        S=Image.new('RGB',(W,y+h),'#ccc')
        for t,q in zip(tiles,pos): S.paste(t,q)
        S.save(f'marks-{p}.png'); O=json.load(open('org.json')) if os.path.exists('org.json') else {}; O.update({k:[*q,*org[k]] for k,q in zip(rows,pos)}); json.dump(O,open('org.json','w'))
    json.dump(OUT,open('marks.json','w'),indent=0)
