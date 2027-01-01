"""tab.py: Tables One and Two. tabspec.txt (numbers and names over each staff) + the staves of rd/*.json, reread at their
full length -> tab.json: [id,x0,x1,y,g,clef,bars,notes,open,double,[[x,number,string id or "",name,x of the name],…]]; the boxes of the strings -> items.json"""
import json,re,numpy as np
from PIL import Image
from scipy import ndimage as nd
import staff as st; st.TEXT=True
P={}; 
def page(p):
    if p not in P: P[p]=np.array(Image.open(f'pg/p-{p:03d}.jpg').convert('L')).astype(float)
    return P[p]
XX={'99.4':543,'103.8':778}
YY={'96.2':487.5,'96.4':742,'105.7':1134}
SP=[]
for l in open('tabspec.txt'):
    i,r=l.strip().split(' ',1); SP.append((i,[t.strip() for t in r.split(';')]))
raw={}
for p in range(90,107):
    for k,(a,b,r) in enumerate(q for q in json.load(open(f'rd/{p:03d}.json')) if q[0]=='S'): raw[f'{p}.{k}']=(b,r)
for a,b in (('102.1','102.2'),('102.6','102.7'),('102.8','102.9'),('102.12','102.13')): raw[a][0][2]=raw[b][0][2]
def bar(a,x0,x1,y):   # the bar's columns between x0 and x1
    return [x for x in range(int(x0),int(x1)) if (a[int(y)+3:int(y)+37,x]<150).mean()>.9]
OUT=[]; IT=json.load(open('items.json'))
for p in range(90,107): IT[f'{p:03d}']=[]
import collections
ed=collections.defaultdict(list)
for i,_ in SP: ed[i.split('.')[0]].append(raw[i][0])
for i,items in SP:
    p=int(i.split('.')[0]); a=page(p); b,r=raw[i]; L=sorted(q[0] for q in ed[str(p)]); R=max(q[2] for q in ed[str(p)]); x0,x1=b[0],b[2]; y=YY.get(i,r['y'])
    lm=np.median(L)
    if abs(x0-lm)<40 or i in('102.1',): 
        x0=min(x0,lm+4) if abs(x0-lm)>8 else x0
    # the left bar
    q=bar(a,x0-6,x0+12,y); x0=q[0] if q else x0
    R=x0+811
    if x1>R-45: x1=R-1
    if i in XX: x1=XX[i]
    q=bar(a,x1-9,min(x1+11,1140),y); q=[v for v in q]; op='' if q else 'r'; x1=q[-1]+1 if q else max(x1,R-1)
    # the staff is not quite level: read it by halves? the top line at its middle
    try: r=st.read(a,st.force(a,int(x0+1),int(x1-1),y),noclef=False)
    except Exception as e: print(i,'ERR',e)
    bars=sorted(v for v in r['bars'] if x0+35<v<x1-14); dbl=bool([v for v in r['bars'] if x1-9<v<x1-3.5])
    segs=[x0]+[v for k,v in enumerate(bars) if not k or v-bars[k-1]>9]; n=len(items)
    if len(segs)!=n: print('SEGMENTS',i,n,[round(v) for v in segs])
    row=[]
    for k,t in enumerate(items[:len(segs)]):
        m=re.match(r'(=~?|\d+)(?: (.*)@(\d+))?$',t); num,name,nx=m.groups(); sx=segs[k] if k else x0; ex=int(nx)-6 if nx else (segs[k+1]-3 if k+1<len(segs) else 1040)
        sid=''
        if num!='=':
            xs=sx+(30 if num=='=~' else 30 if len(num)==1 else 45)
            Y0,Y1=int(y-64),int(y-11); w=a[Y0:Y1,int(xs):int(ex)]; lb,nn=nd.label(w<165,np.ones((3,3))); bx=None
            for c,o in enumerate(nd.find_objects(lb),1):
                mm=lb[o]==c; 
                if mm.sum()<9 or np.percentile(w[o][mm],8)>=84: continue
                cy=(o[0].start+o[0].stop)/2+Y0
                if cy>y-15.5 or o[0].stop+Y0>y-10 and cy>y-19: continue
                if o[0].start==0: continue
                q=[o[1].start+int(xs),o[0].start+Y0,o[1].stop+int(xs),o[0].stop+Y0]; bx=q if bx is None else [min(bx[0],q[0]),min(bx[1],q[1]),max(bx[2],q[2]),max(bx[3],q[3])]
            if bx is None: print('NO NEUMES',i,t); continue
            sid=f'{p}.{len(IT[f"{p:03d}"])}'; IT[f'{p:03d}'].append(['N',bx,0])
        row.append([round(float(sx),1),num,sid,name or '',int(nx) if nx else 0])
    OUT.append([i,round(float(x0),1),round(float(x1),1),round(r['y'],1),round(r['g'],2),r['clef'],[round(v) for v in bars],r['notes'],op,dbl,row])
json.dump(OUT,open('tab.json','w')); json.dump(IT,open('items.json','w')); print(len(OUT),'staves',sum(len(v) for k,v in IT.items() if 90<=int(k)<=106),'strings')

for u,v in zip(OUT,OUT[1:]):
    if (u[8]=='r')!=(v[10][0][1][0]=='='): print('END?',u[0],u[2],u[8],v[10][0][1])
