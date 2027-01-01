"""signs.py [PAGE...]: traces the signs listed in signs.txt to ../img/pPP-NN.svg (numbered through each page in the order of the
list) and writes their places to ../img/pieces.json, as cut.py does. Letters that reach into a box are left out: a connected piece
of ink is kept only if the greater part of it lies in the box. Extra rectangles to leave out: erase.txt (name x0 y0 x1 y1)."""
import sys, json, os; sys.path.insert(0,os.path.dirname(os.path.abspath(__file__))); sys.dont_write_bytecode=True
from layers import *
here=os.path.dirname(os.path.abspath(__file__)); out=here+'/../img'; J=out+'/pieces.json'; meta=json.load(open(J))
er={}
if os.path.exists(here+'/erase.txt'):
    for l in open(here+'/erase.txt'):
        l=l.split('#')[0].split()
        if l: er.setdefault(l[0],[]).append(tuple(map(float,l[1:5])))
n={}; M=18
for l in open(here+'/signs.txt'):
    l=l.split('#')[0].split()
    if not l: continue
    p,b=int(l[0]),int(l[1])
    for s in l[2:]:
        n[p]=n.get(p,0)+1; name=f'p{p:02d}-{n[p]:02d}'
        if sys.argv[1:] and str(p) not in sys.argv[1:]: continue
        xs,_,t=s.partition('@'); x0,x1=map(int,xs.split('-')); y0=int(t) if t else b-47; y1=b+(17 if p>=18 or name=='p09-23' else 11)   # the strokes under the signs
        X,Y=max(0,x0-M),y0-M; B=[X,Y,x1+M,y1+M]; bk,_=layers(page(p),B,.8 if name=='p17-11' else .66,er.get(name,()))
        lab,k=nd.label(bk,np.ones((3,3))); inn=np.zeros_like(bk); inn[(y0-Y)*K:(y1-Y)*K,(x0-X)*K:(x1-X)*K]=True
        if k:
            a=nd.sum(bk,lab,range(1,k+1)); i=nd.sum(bk&inn,lab,range(1,k+1)); bk&=np.isin(lab,1+np.where(i>.55*a)[0])
        if not bk.any(): print(name,'EMPTY',flush=True); continue
        ys,xx=np.where(bk); c0,c1,d0,d1=max(0,xx.min()-4),xx.max()+5,max(0,ys.min()-4),ys.max()+5
        save(f'{out}/{name}.svg',[bk[d0:d1,c0:c1]]); meta[name]=[round(float(v),2) for v in (X+c0/K,Y+d0/K,(c1-c0)/K,(d1-d0)/K,b)]
    print(p,b,n[p],flush=True)
json.dump(meta,open(J,'w'),indent=0,sort_keys=True)
