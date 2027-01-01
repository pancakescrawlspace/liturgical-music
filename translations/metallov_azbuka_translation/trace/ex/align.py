"""align.py: places the syllables, dashes and note numbers of ex/text.txt on the ink of the text lines -> ex/text.json"""
import re,json,sys,os,numpy as np
from PIL import Image,ImageFont
from scipy import ndimage as nd
IT=json.load(open('ex/items.json')); F=ImageFont.truetype(os.path.expanduser('~/dev/liturgical-music/translations/metallov_osmoglasie_translation/fonts/PonomarUnicode.otf'),200); SUP='⁰¹²³⁴⁵⁶⁷⁸⁹'
import unicodedata
def width(s):
    w=0
    for part in re.findall(r'[%s]+\)|[^%s]+|[%s]+'%(SUP,SUP,SUP),s):
        if part[0] in SUP: w+=len(part.rstrip(')'))*7.3+(7 if part.endswith(')') else 0)
        else: w+=sum(F.getlength(c) for c in unicodedata.normalize('NFC',part) if not unicodedata.combining(c) and not 0x2DE0<=ord(c)<=0x2DFF)/200*SZ
    return w
SZ=26.5
def tokens(l):
    l=re.sub(r'\{[^}]*\}\s*','',l); T=[]; 
    for w in re.findall(r'_|—|[^_—\s]+',l): T.append(('-' if w=='_' else '—' if w=='—' else 't',w))
    return T
def segs(a,base,x0,x1):
    z=a[base-27:base+9,x0:x1]; d=z<135
    lab,n=nd.label(d,np.ones((3,3))); dash=[]; rest=np.zeros(d.shape,bool)
    for q,o in enumerate(nd.find_objects(lab),1):
        h=o[0].stop-o[0].start; w=o[1].stop-o[1].start; y=(o[0].stop+o[0].start)/2+base-27; A=(lab[o]==q).sum()
        if A<4: continue
        if h<=5 and 6<=w<=18 and base-9<y<base+3 and A>.6*w*min(h,2): dash.append((o[1].start+x0,o[1].stop+x0,'-'))
        elif h<=4 and 24<=w<=48 : dash.append((o[1].start+x0,o[1].stop+x0,'—'))
        else: rest[o]|=lab[o]==q
    # long dashes: a thin pale line on the foot of the text, nothing above it
    low=(z[20:31].min(0)<222) if z.shape[0]>=31 else (z[20:].min(0)<222); clear=z[3:19].min(0)>150; clear=nd.binary_erosion(clear,np.ones(3)); l_=nd.binary_closing(low,np.ones(4))&clear; ll,nn=nd.label(l_)
    for o in nd.find_objects(ll):
        c,d_=o[0].start+x0,o[0].stop+x0
        if d_-c<27: continue
        dash=[q for q in dash if min(q[1],d_)-max(q[0],c)<2]; n_=max(1,round((d_-c)/52)) if d_-c>70 else 1
        dash.append((c,d_,'—')); rest[:,c-x0:d_-x0]=False; z=z.copy(); z[:,max(0,c-x0-1):d_-x0+1]=255
    col=rest.any(0)|((z<185).sum(0)>4); xs=np.where(col)[0]; S=[]
    for c,b,_ in dash: col[max(0,c-x0-1):b-x0+1]&=rest[:,max(0,c-x0-1):b-x0+1].any(0)
    l,n=nd.label(col); R=[[o[0].start+x0,o[0].stop+x0] for o in nd.find_objects(l)]; M=[]
    for r in R:
        if M and r[0]-M[-1][1]<4.5 and not any(M[-1][1]-2<=c<=r[0]+2 for c,_,_ in dash): M[-1][1]=r[1]
        else: M.append(list(r))
    return sorted([(a_,b_,'t') for a_,b_ in M if b_-a_>2]+dash)
def fit(T,S):
    INF=1e9; n,m=len(T),len(S); C=np.full((n+1,m+1),INF); B={}; C[0,0]=0
    for i in range(n+1):
        for j in range(m+1):
            c=C[i,j]
            if c>=INF: continue
            if j<m and c+30<C[i,j+1]: C[i,j+1]=c+30+(S[j][1]-S[j][0])*.5; B[i,j+1]=(i,j,None)      # ink left over
            if i<n:
                k,w=T[i]
                if k!='t':
                    if j<m and S[j][2]!='t':
                        v=c+(0 if S[j][2]==k else 12)
                        if v<C[i+1,j+1]: C[i+1,j+1]=v; B[i+1,j+1]=(i,j,(j,j))
                    if c+18<C[i+1,j]: C[i+1,j]=c+18; B[i+1,j]=(i,j,None)
                else:
                    wt=width(w)
                    for e in range(j,min(m,j+7)):
                        if any(S[q][2]!='t' for q in range(j,e+1)): break
                        v=c+abs(S[e][1]-S[j][0]-wt)*1.0+sum(max(0,S[q+1][0]-S[q][1]-5)*2 for q in range(j,e))
                        if v<C[i+1,e+1]: C[i+1,e+1]=v; B[i+1,e+1]=(i,j,(j,e))
                    if c+60<C[i+1,j]: C[i+1,j]=c+60; B[i+1,j]=(i,j,None)
    i,j=n,m; out=[None]*n
    while i or j:
        pi,pj,sp=B[i,j]
        if pi<i: out[pi]=None if sp is None else (S[sp[0]][0],S[sp[1]][1])
        i,j=pi,pj
    return out,C[n,m]
if __name__=='__main__':
    P={};p=None
    for l in open('ex/text.txt'):
        l=l.rstrip('\n')
        if re.match(r'P \d+$',l): p=int(l[2:]); P[p]=[]; continue
        if re.match(r'H\d ',l) or l=='R' or not l: continue
        P[p].append(l)
    OUT={}; WW=[]
    for p,L in P.items():
        a=np.array(Image.open(f'pg/p-{p+11:03d}.jpg').convert('L')).astype(float); x0,x1,B=IT[str(p)]; OUT[p]=[]
        for i,(l,b) in enumerate(zip(L,B)):
            T=tokens(l); S=segs(a,b,x0-12,x1+14); o,c=fit(T,S); R=[]
            for (k,w),q in zip(T,o):
                R.append([k,w,q and q[0],q and q[1]])
                if q and k=='t' and len(w)>3 and not re.search('[%s]'%SUP,w): WW.append((q[1]-q[0])/width(w))
            R0=[list(r) for r in R]
            for q,r in enumerate(R):
                if r[2] is None:
                    pv=next((R[v][3] for v in range(q-1,-1,-1) if R[v][3]),x0); nx=next((R[v][2] for v in range(q+1,len(R)) if R[v][2]),x1); w=9 if r[0]=='-' else 38 if r[0]=='—' else width(r[1]); r[2]=round((pv+nx-w)/2); r[3]=round(r[2]+w)
            OUT[p].append(R); R=R0; miss=[w for k,w,x,y in R if x is None]
            if c>75 or miss: print(p,i,round(c),'miss',miss,'|',l[:60])
    print('ratio',np.median(WW),np.percentile(WW,[10,90])); json.dump(OUT,open('ex/text.json','w'),ensure_ascii=False)
