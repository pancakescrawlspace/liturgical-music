# finds the little staves and the neumes (with their grey marks) on a page; reads the staves; draws a contact sheet
import sys,json,numpy as np
from PIL import Image,ImageDraw,ImageFont
from scipy import ndimage as nd
P=["F","G","A","B","c","d","e","f","g","a","b","cc","dd","ee"]
F=ImageFont.truetype('/System/Library/Fonts/Helvetica.ttc',17)
def staves(a):
    dark=a<150; out=[]
    # thick vertical bars 38-46 px high
    lab,n=nd.label(nd.binary_opening(a<165,np.ones((25,2))),np.ones((3,3)))
    bars=[(s[1].start,s[1].stop,s[0].start,s[0].stop) for s in nd.find_objects(lab) if 33<=s[0].stop-s[0].start<=50 and s[1].stop-s[1].start<=6]
    bars.sort()
    for i,b in enumerate(bars):
        for c in bars[i+1:]:
            w=c[1]-b[0]
            if w>420: break
            if 30<w and abs(c[2]-b[2])<9 and abs(c[3]-b[3])<9:
                # lines between?
                y0=(b[2]+c[2])/2; y1=(b[3]+c[3])/2
                x=np.arange(b[1]+1,c[0]-1); ok=0; L=[]
                for k in range(5):
                    yy=y0+2+(y1-y0-3.5)*k/4
                    prof=[(a[int(round(yy+d)),x]<205).mean() for d in (-3,-2,-1,0,1,2,3)]
                    j=int(np.argmax(prof)); ok+=prof[j]>.55; L.append(yy+j-3)
                if ok>=3: out.append((b[0],int(y0),c[1],int(y1),L)); break
    return out
def read(a,s):
    x0,y0,x1,y1,L=s; X0=x0+5; X1=x1-4; t0=max(0,int(y0)-26); sub=a[t0:int(y1)+16,X0:X1]
    A=np.polyfit(range(5),L,1); g=A[0]
    ink=sub<150
    # remove thin lines: keep parts at least 3 px thick both ways, then grow back
    core=nd.binary_opening(ink,np.ones((4,2))) 
    lab,n=nd.label(core,np.ones((3,3))); R=[]
    for i,o in enumerate(nd.find_objects(lab)):
        m=lab[o]==i+1; h=o[0].stop-o[0].start; w=o[1].stop-o[1].start
        if m.sum()<9 or o[0].start==0 or o[0].stop==sub.shape[0]: continue
        if o[0].stop+t0<y0-9 or o[0].start+t0>y1+1: continue
        ys,xs=np.nonzero(m); ys=ys+o[0].start+t0; xs=xs+o[1].start+X0
        k=xs<xs.min()+max(2,w*(.34 if h>=21 else .45)); yh=ys[k].mean()
        R.append([xs.min(),h,w,int(m.sum()),yh,(A[1]+4*g-ys.mean())/g*2,(A[1]+4*g-yh)/g*2,ys.mean()])
    R.sort(key=lambda r:r[0]); res=[]; used=set()
    for i,r in enumerate(R):
        if i in used: continue
        if r[1]>=21: res.append((r[0],P[max(0,min(13,round(r[6])))],''))
        elif r[1]>=13: res.append((r[0],P[max(0,min(13,round(r[6])))],'2'))
        else:
            pair=[j for j,q in enumerate(R) if j!=i and j not in used and q[1]<13 and abs(q[0]-r[0])<4 and 5<abs(q[7]-r[7])<15]
            if pair: used.add(pair[0]); res.append((r[0],P[max(0,min(13,round((r[5]+R[pair[0]][5])/2)))],'1'))
            else: res.append((r[0],P[max(0,min(13,round(r[5])))],'.'))
    return ' '.join(p+v for _,p,v in res)
def neumes(a,S):
    a=a.copy()
    for s in S: a[max(0,s[1]-3):s[3]+3,s[0]-1:s[2]+2]=255
    core=nd.binary_erosion(a<110,np.ones((4,4))); lab,n=nd.label(a<185,np.ones((3,3)))
    obj=nd.find_objects(lab); R=[]
    for i in set(lab[core])-{0}:
        o=obj[i-1]; R.append([o[1].start,o[0].start,o[1].stop,o[0].stop])
    R=[r for r in R if r[2]-r[0]>7 and r[3]-r[1]>4]
    ch=True
    while ch:
        ch=False
        for i in range(len(R)):
            for j in range(i+1,len(R)):
                A,B=R[i],R[j]
                if A[0]<B[2]+9 and B[0]<A[2]+9 and A[1]<B[3]+10 and B[1]<A[3]+10:
                    R[i]=[min(A[0],B[0]),min(A[1],B[1]),max(A[2],B[2]),max(A[3],B[3])]; R.pop(j); ch=True; break
            if ch: break
    return R
if __name__=='__main__':
    J='items.json'
    try: D=json.load(open(J))
    except: D={}
    for p in sys.argv[2:]:
        im=Image.open(f'pg/p-{p}.jpg').convert('L'); a=np.array(im).astype(float)
        S=staves(a); N=neumes(a,S)
        it=[('S',s[:4],read(a,s)) for s in S]+[('N',tuple(r),'') for r in N]
        it=[i for i in it if i[1][1]>130 and i[1][3]-i[1][1]<90]
        # reading order: lines of text
        it.sort(key=lambda i:i[1][1]+i[1][3]); rows=[]
        for i in it:
            c=(i[1][1]+i[1][3])/2
            if rows and abs(c-rows[-1][0])<24: rows[-1][1].append(i)
            else: rows.append([c,[i]])
        it=[i for r in rows if any(i[0]=='S' for i in r[1]) or len(r[1])<5 or max(i[1][3]-i[1][1] for i in r[1])>29 for i in sorted(r[1],key=lambda i:i[1][0])]
        D[p]=[(k,[int(v) for v in b],t) for k,b,t in it]
    json.dump(D,open(J,'w'))
    Z=4; W=1900; x=y=6; rowh=0; can=Image.new('L',(W,6000),255); d=ImageDraw.Draw(can)
    for p in sys.argv[2:]:
        im=Image.open(f'pg/p-{p}.jpg').convert('L')
        for n,(k,b,t) in enumerate(D[p]):
            m=(4,20,4,14) if k=='S' else (24,16,16,12)
            c=im.crop((b[0]-m[0],b[1]-m[1],b[2]+m[2],b[3]+m[3])); c=c.resize((c.width*Z,c.height*Z),Image.BICUBIC)
            lab=f'{p}.{n} {t}'; w=max(c.width,int(d.textlength(lab,font=F)))+14
            if x+w>W: x=6; y+=rowh+6; rowh=0
            d.text((x,y),lab,fill=0,font=F); can.paste(c,(x,y+20)); d.rectangle((x-2,y-2,x+w-8,y+22+c.height),outline=170); x+=w; rowh=max(rowh,c.height+24)
    can.crop((0,0,W,y+rowh+8)).save(sys.argv[1]); print(W,y+rowh)
