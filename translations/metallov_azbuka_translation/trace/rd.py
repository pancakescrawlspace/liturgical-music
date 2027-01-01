"""rd.py PAGE...: pages of text: finds the staves set in the line and the strings of neumes, reads the staves with staff.read;
writes rd/PAGE.json [[kind,box,reading],…] in reading order and a contact sheet rd-PAGE.png"""
import sys,re,json,os,numpy as np
from PIL import Image,ImageDraw,ImageFont
from scipy import ndimage as nd
import staff as st, det
F=ImageFont.truetype('/System/Library/Fonts/Helvetica.ttc',17)
src=open('det.py').read().replace('if w>420: break','if w>860: break'); st.TEXT=True; ns={}; exec(src[:src.index("if __name__")],ns); staves=ns['staves']; neumes=ns['neumes']
os.makedirs('rd',exist_ok=True)
def run(p):
    im=Image.open(f'pg/p-{p}.jpg').convert('L'); a=np.array(im).astype(float); it=[]
    S=find(a)
    # two staves found inside each other: the outer one
    S=[s for s in S if not any(t is not s and abs(t[1]-s[1])<12 and t[0]<=s[0]+2 and t[2]>=s[2]-2 and (t[2]-t[0])>(s[2]-s[0])+3 for t in S)]
    for x0,x1,y in MAN.get(p,[]):
        S=[s for s in S if not(abs(s[1]-y)<29 and min(s[2],x1)-max(s[0],x0)>30)]+[[x0,y,x1,y+40,[y+10*q for q in range(5)]]]
    U=[]
    for s in sorted(S,key=lambda s:s[0]):
        u=[t for t in U if abs(t[1]-s[1])<12 and s[0]<t[2]+4]
        if u: u[0][2]=max(u[0][2],s[2])
        else: U.append(list(s))
    for s in U:
        y=s[4][0]
        try: r=st.read(a,st.force(a,s[0]+1,s[2]-1,y),noclef=not bar(a,s))
        except Exception as e: r=dict(x0=s[0],x1=s[2],y=y,g=9.9,clef=0,bars=[],notes='ERR '+str(e))
        it.append(['S',[s[0],s[1],s[2],s[3]],r])
    N=[r for r in neumes(a,U) if r[1]>130 and r[3]-r[1]<90]
    N=[r for r in N if not any(r[3]>s[1]-9 and r[1]>s[1]-34 and r[3]<s[3]+12 and r[0]>s[0]-4 and r[2]<s[2]+6 for s in U)]   # notes above a staff
    # strings: neumes close together on one line
    N.sort(key=lambda r:r[0]); R=[]
    for r in N:
        for q in R:
            if -4<r[0]-q[2]<36 and min(r[3],q[3])-max(r[1],q[1])>-14 and max(r[3],q[3])-min(r[1],q[1])<80: q[0],q[1],q[2],q[3]=min(q[0],r[0]),min(q[1],r[1]),max(q[2],r[2]),max(q[3],r[3]); break
        else: R.append(list(r))
    it+=[['N',r,''] for r in R]; it.sort(key=lambda i:i[1][1]+i[1][3]); rows=[]
    for i in it:
        c=(i[1][1]+i[1][3])/2
        if rows and abs(c-rows[-1][0])<22: rows[-1][1].append(i)
        else: rows.append([c,[i]])
    return [i for r in rows for i in sorted(r[1],key=lambda i:i[1][0])],im
def find(a):
    "staves by their five lines: [x0,y0,x1,y1,[line ys]]"
    m=nd.binary_opening(nd.binary_closing(a<182,np.ones((1,7))),np.ones((1,14))); m=nd.maximum_filter(m.astype(float),(3,1)); out=[]; H,W=a.shape; best=np.zeros((H,W)); gs=np.zeros((H,W))
    for g in (9.7,9.85,10.0):
        s=np.zeros((H,W))
        for q in range(5):
            o=int(round(q*g)); s[:H-o]+=m[o:]
        s=nd.uniform_filter1d(s,31,axis=1); u=s>best; best[u]=s[u]; gs[u]=g
    while True:
        y,x=np.unravel_index(np.argmax(best[130:]),best[130:].shape); y+=130
        if best[y,x]<4.2: break
        band=best[max(0,y-3):y+4].max(0); ok=nd.binary_closing(np.pad(band>2.6,40),np.ones(41))[40:-40]; x0=x1=x
        while x0>0 and ok[x0-1]: x0-=1
        while x1<W-1 and ok[x1+1]: x1+=1
        g=gs[y,x]; x0+=13; x1-=13
        v=sum(m[int(round(y+q*g))] for q in range(5))>=3      # to the very ends
        while x0>18 and v[x0-18:x0].any(): x0-=1
        while x1<W-19 and v[x1+1:x1+19].any(): x1+=1
        b=[x for x in range(max(0,x0-24),x0+7) if (a[int(y)+2:int(y+4*g)-1,x:x+3].min(1)<175).mean()>.93]   # the bar at the beginning
        if b: x0=b[0]
        if x1-x0>45: out.append([x0,y,x1,int(y+4*g),[y+q*g for q in range(5)]])
        best[max(0,y-44):y+45,max(0,x0-25):x1+26]=0
    out.sort(key=lambda s:s[0]); R=[]
    for s in out:
        u=[t for t in R if abs(t[1]-s[1])<7 and s[0]<t[2]+22]
        if u: u[0][2]=max(u[0][2],s[2])
        else: R.append(s)
    return R
MAN={'080':[(123,925,291),(122,928,888)],'083':[(227,1037,895),(227,1026,969)],'074':[(142,611,623)],'076':[(188,890,1262)],'062':[(303,481,1089)]}   # places read off the page: x0, x1, top line
def bar(a,s):
    "does it begin with a bar line (and so with a clef)?"
    return any((a[int(s[1])+2:int(s[3])-1,x:x+3].min(1)<170).mean()>.93 for x in range(max(0,s[0]-4),s[0]+6))
def short(n): return ' '.join(re.sub('4$','',u.split(':')[1]) for u in st.clean(n).split(' ') if ':' in u)
def sheet(p,it,im):
    Z=3; W=1750; x=y=6; rowh=0; can=Image.new('L',(W,5000),255); d=ImageDraw.Draw(can)
    for n,(k,b,t) in enumerate(it):
        m=(4,20,4,14) if k=='S' else (30,18,18,12)
        c=im.crop((b[0]-m[0],b[1]-m[1],b[2]+m[2],b[3]+m[3])); z=min(Z,(W-20)/c.width); c=c.resize((int(c.width*z),int(c.height*z)),Image.BICUBIC)
        lab=f'{p}.{n} '+(short(t['notes']) if k=='S' else ''); w=max(c.width,int(d.textlength(lab,font=F)))+14
        if x+w>W: x=6; y+=rowh+6; rowh=0
        d.text((x,y),lab,fill=0,font=F); can.paste(c,(x,y+20)); d.rectangle((x-2,y-2,x+w-8,y+22+c.height),outline=170); x+=w; rowh=max(rowh,c.height+24)
    can.crop((0,0,W,y+rowh+8)).save(f'rd-{p}.png')
if __name__=='__main__':
    for p in sys.argv[1:]:
        it,im=run(p); json.dump(it,open(f'rd/{p}.json','w'),default=float); sheet(p,it,im); print(p,sum(i[0]=='S' for i in it),'staves',sum(i[0]=='N' for i in it),'strings',flush=True)
