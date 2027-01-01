# Traces the neumes from page images of the print (pg/p-NNN.jpg, 1145 x 1660 px, in the current directory):
#   python3 trace.py SPEC OUTDIR
"""trace.py SPEC OUTDIR: SPEC lines: name page x0 y0 x1 y1 [black|red|auto] [thr]
traces the ink in the rectangle to OUTDIR/name.svg: black parts black, grey (cinnabar) parts red.
Writes OUTDIR/z.json: name -> [width, height, base], in px of the scan; base = baseline of the text line, from the top"""
import sys,re,json,os,subprocess,tempfile,numpy as np
from PIL import Image
from scipy import ndimage as nd
K=8; RED='#b3261a'
cache={}
def page(p):
    if p not in cache:
        im=Image.open(f'pg/p-{p}.jpg').convert('L'); a=np.array(im).astype(float)
        r=(a[:,150:1000]<140).sum(1).astype(float); r=nd.uniform_filter1d(r,3)
        d=r[:-4]-r[4:]; b=[y+2 for y in range(5,len(d)-5) if d[y]==d[y-5:y+6].max() and d[y]>60]
        cache[p]=(im,a,b)
    return cache[p]
def potrace(mask):
    with tempfile.TemporaryDirectory() as t:
        Image.fromarray(np.where(mask,0,255).astype('uint8')).convert('1').save(t+'/a.pbm')
        subprocess.run(['potrace','-s','-t','20','-a','1.1','-O','0.6','-o',t+'/a.svg',t+'/a.pbm'],check=True)
        s=open(t+'/a.svg').read()
    g=re.search(r'<g transform="([^"]+)"',s).group(1); return g,''.join(f'<path d="{q}"/>' for q in re.findall(r'<path d="([^"]+)"',s,re.S))
out=sys.argv[2]; J=out+'/z.json'; meta=json.load(open(J)) if os.path.exists(J) else {}
for line in open(sys.argv[1]):
    f=line.split()
    if not f or f[0][0]=='#': continue
    name,p=f[0],f[1]; x0,y0,x1,y1=map(int,f[2:6]); mode=f[6] if len(f)>6 else 'black'; thr=float(f[7]) if len(f)>7 else 165
    amin=float(f[8]) if len(f)>8 else 2.5
    im,a,base=page(p)
    big=np.array(im.crop((x0,y0,x1,y1)).resize(((x1-x0)*K,(y1-y0)*K),Image.BICUBIC)).astype(float)
    big=nd.gaussian_filter(big,K*0.25)
    lab,n=nd.label(big<thr,np.ones((3,3))); blk=np.zeros(big.shape,bool); red=blk.copy(); info=[]
    edge=set(lab[0])|set(lab[-1])|set(lab[:,0])|set(lab[:,-1])
    big1=max((lab==i).sum() for i in range(1,n+1))/K/K
    for i in range(1,n+1):
        m=lab==i; area=m.sum()/K/K
        if area<amin or (i in edge and area<0.3*big1): continue
        dark=np.percentile(big[m],10)
        r= mode=='red' or (mode=='auto' and dark>88)
        (red if r else blk)[m]=True; info.append((round(area),round(dark),'R' if r else 'B'))
    ink=blk|red; ys,xs=np.where(ink); q=K
    X0,X1,Y0,Y1=max(0,xs.min()-q),xs.max()+q,max(0,ys.min()-q),ys.max()+q
    w,h=(X1-X0)/K,(Y1-Y0)/K
    parts=''
    for m,c in((blk,'#000'),(red,RED)):
        if m.any(): g,pp=potrace(m[Y0:Y1,X0:X1]); parts+=f'<g transform="{g}" fill="{c}">{pp}</g>'
    open(f'{out}/{name}.svg','w').write(f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 {X1-X0} {Y1-Y0}" width="{w:.2f}" height="{h:.2f}">{parts}</svg>')
    yb=y0+Y1/K; c=[b for b in base if y0+Y0/K+4<b<yb+14]; b=min(c,key=lambda v:abs(v-yb+4)) if c else None
    meta[name]=[float(round(w,2)),float(round(h,2)),float(round(b-y0-Y0/K,2)) if b else float(round(h,2))]
    print(name,meta[name],'baseline' if b else 'NO BASELINE',info,flush=True)
json.dump(meta,open(J,'w'),indent=0)
