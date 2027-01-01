"""trline.py PAGE...: every line of neumes of the reading exercises (ex/items.json): the black signs traced to ex/tr/e<page>-<i>.svg,
the cinnabar marks recorded with a name (nearest of the marks already named in the tables and the text). -> ex/tr/<page>.json"""
import sys,re,json,os,glob,pickle,numpy as np
PG=sys.argv[1:]; sys.argv=['x','/dev/null','ex/tr']
src=open('trace.py').read(); exec(src[:src.index('for line in open')].replace("'-a','1.1','-O','0.6'","'-a','1.1','-O','1.2','-u','2'"))
IT=json.load(open('ex/items.json')); FIX=json.load(open('ex/fix.json')) if os.path.exists('ex/fix.json') else {}
sys.path.insert(0,'ex'); import meas; from meas import g as gray
_pv=open('ex/pv.py').read(); exec(_pv[_pv.index('def tight'):_pv.index("if __name__")],{**meas.__dict__},_ns:={}) if 0 else None
ns={**meas.__dict__}; exec(_pv[_pv.index('def tight'):_pv.index("if __name__")],ns); tight,dot=ns['tight'],ns['dot']
TX,TY=pickle.load(open('ex/train.pkl','rb'))
def name(a,b):
    m=['',*b]; t=tight(p,m)
    if t is None: return '?',9
    d=((TX-t)**2).sum(1); o=np.argsort(d)[:7]; V={}
    for j in o: V[TY[j]]=V.get(TY[j],0)+1/(d[j]+.05)
    k=max(V,key=V.get); conf=V[k]/sum(V.values())
    if k in('p','m','v') and b[3]-b[1]>10.5: k+='t'
    return k,round(min(float(d[o[0]]),9)+(0 if conf>.75 else 5),2)
OV=json.load(open('ex/names.json')); tones={}; _p=None; _i=0
for l in open('ex/text.txt'):
    l=l.rstrip('\n')
    if re.match(r'P \d+$',l): _p=int(l[2:]); _i=0; continue
    if re.match(r'H\d ',l) or l=='R' or not l: continue
    for t,x in re.findall(r'\{([^}@]*)@(\d+)\}',l):
        xx=int(x)/1.45+json.load(open('ex/b0.json'))[str(_p)]; tones.setdefault((_p,_i),[]).append((xx-4,xx+(122 if len(t)>6 else 34)))
    _i+=1
for p in PG:
    p=int(p); X0p,X1p,B=IT[str(p)]; im=Image.open(f'pg/p-{p+11:03d}.jpg').convert('L'); a=np.array(im).astype(float); R=[]
    for i,base in enumerate(B):
        fx=FIX.get(f'{p}.{i}',{}); x0,y0,x1,y1=X0p-30,base-100,X1p+30,base-20
        big=np.array(im.crop((x0,y0,x1,y1)).resize(((x1-x0)*K,(y1-y0)*K),Image.BICUBIC)).astype(float); big=nd.gaussian_filter(big,K*0.25)
        lines=[]; ex=[]
        # thin upright strokes in cinnabar: ravno (high, left of the sign). Pale, free of the black
        th=(big<212); rod=nd.binary_opening(nd.binary_closing(th,np.ones((3*K,1))),np.ones((11*K,1))); rod&=~nd.binary_opening(rod,np.ones((1,int(3.6*K))))
        lb200,_=nd.label(big<200,np.ones((3,3))); ob200=nd.find_objects(lb200); rl,rn=nd.label(rod,np.ones((3,3))); strokes=[]; blackcore=nd.binary_opening(big<110,np.ones((int(2.2*K),int(2.2*K))))
        for o in nd.find_objects(rl):
            b=[o[1].start/K,o[0].start/K,o[1].stop/K,o[0].stop/K]
            if b[3]-b[1]<12 or b[2]-b[0]>5: continue
            z=blackcore[max(0,o[0].start-K):o[0].stop+K,max(0,o[1].start-int(.6*K)):o[1].stop+int(.6*K)]
            cc=lb200[o][rl[o]>0]; cc=cc[cc>0]; wide=False
            if len(cc): oo=ob200[np.bincount(cc).argmax()-1]; wide=(oo[1].stop-oo[1].start)/K>5.2
            strokes.append([*[round(v,1) for v in b],int(np.median(big[o].min(1))),bool(z.any()) or wide])
        for r in fx.get('ravno',[]): strokes=[s for s in strokes if abs(s[0]+x0-r[0])>4]+[[r[0]-x0-1,r[1]-y0,r[0]-x0+1,r[2]-y0,150,False]]
        rav=[]
        for s in strokes:
            if any(abs((s[0]+s[2])/2+x0-q)<4 for q in fx.get('noravno',[])): continue
            if s[5] or not(14<=s[3]-s[1]<=24) or not(base-88<y0+(s[1]+s[3])/2<base-53): continue
            # a dark sign begins within 24 px to the right, nothing dark close at the left
            xr=s[2]; z=blackcore[int((s[1]-6)*K):int((s[3]+26)*K),int((xr+.5)*K):int((xr+26)*K)]
            zl=big[int((s[1]+4)*K):int((s[3]+2)*K),max(0,int((s[0]-15)*K)):int((s[0]-2)*K)]; lt=((zl>95)&(zl<185)).sum()/K/K
            if z.any() and not(lt>14 and blackcore[int((s[1]-2)*K):int((s[1]+12)*K),int((s[2]+4)*K):int((s[2]+18)*K)].any()): rav.append(s)
        for s in rav: big[int((s[1]-1)*K):int((s[3]+1)*K),int((s[0]-1)*K):int((s[2]+1)*K)]=255
        # tikhaya: a grey level line
        grey=(big>88)&(big<190); ln=nd.binary_opening(grey,np.ones((1,8*K))); ll,nl=nd.label(nd.binary_dilation(ln,np.ones((K,3*K))))
        for o in nd.find_objects(ll):
            b=[o[1].start/K,o[0].start/K,o[1].stop/K,o[0].stop/K]
            if b[3]-b[1]<5 and b[2]-b[0]>13.5 and b[3]-b[1]>=2.6 and base-92<b[1]+y0 and b[3]+y0<base-26:
                if any(r[0]<(b[0]+b[2])/2+x0<r[2] and r[1]<(b[1]+b[3])/2+y0<r[3] for r in fx.get('noline',[])): continue
                lines.append([b[0]+1,b[1],b[2]-1,b[3]]); q=big[o]; q0=big.copy(); up=np.roll(q0,4*K,0)[o]; dn=np.roll(q0,-4*K,0)[o]; q[(q>88)&((up>165)|(dn>165))]=255
        for r in fx.get('lines',[]):
            L_=int(max(r[2]-r[0],1)*K); g0=big.copy(); lines.append([r[0]-x0,r[1]-y0-1.5,r[2]-x0,r[1]-y0+1.5])
            for q in range(L_+1):
                x=int((r[0]-x0)*K+q); y=int((r[1]-y0)*K); h2=int(2.2*K); ya,yb_=max(0,y-h2),min(big.shape[0]-1,y+h2); w_=np.linspace(0,1,yb_-ya+1); fill=g0[ya,x]*(1-w_)+g0[yb_,x]*w_; big[ya:yb_+1,x]=np.maximum(fill,np.minimum(big[ya:yb_+1,x],fill))
        mk=[]
        for r in fx.get('marks',[]):      # marks that touch a sign: [x0,y0,x1,y1,name]
            q=big[int((r[1]-y0)*K):int((r[3]-y0)*K),int((r[0]-x0)*K):int((r[2]-x0)*K)]; q[q>fx.get('lim',96)]=255; ex.append([r[0]-x0,r[1]-y0,r[2]-x0,r[3]-y0,r[4]])
        for r in fx.get('black',[]): pass
        lab,n=nd.label(big<185,np.ones((3,3))); blk=np.zeros(big.shape,bool); obj=nd.find_objects(lab)
        for c in range(1,n+1):
            o=obj[c-1]; m=lab[o]==c; area=m.sum()/K/K
            if area<3: continue
            b=[o[1].start/K,o[0].start/K,o[1].stop/K,o[0].stop/K]; dark=np.percentile(big[o][m],8); cy=(b[1]+b[3])/2+y0
            force=any(r[0]<(b[0]+b[2])/2+x0<r[2] and r[1]<cy<r[3] for r in fx.get('black',[])); drop=any(r[0]<(b[0]+b[2])/2+x0<r[2] and r[1]<cy<r[3] for r in fx.get('drop',[]))
            if drop: continue
            if b[1]*K<1 and b[3]<14 or b[3]*K>big.shape[0]-1.5 and b[3]-b[1]<14: continue      # tails of the text above, accents of the text below
            if (dark<84 or force or (b[2]-b[0]<4.5 and b[3]-b[1]>12)) : blk[o]|=m
            elif base-93<cy<base-25: mk.append([*b,float(dark),float(area)])
        ch=True
        while ch:
            ch=False
            for u in range(len(mk)):
                for v in range(u+1,len(mk)):
                    A,C=mk[u],mk[v]; gx=3 if max(A[2]-A[0],C[2]-C[0])<6 or min(A[3]-A[1],C[3]-C[1])<4 else 1.6
                    if A[0]<C[2]+gx and C[0]<A[2]+gx and A[1]<C[3]+3 and C[1]<A[3]+3 and max(A[2],C[2])-min(A[0],C[0])<26:
                        mk[u]=[min(A[0],C[0]),min(A[1],C[1]),max(A[2],C[2]),max(A[3],C[3]),max(A[4],C[4]),A[5]+C[5]]; mk.pop(v); ch=True; break
                if ch: break
        mk=[m for m in mk if m[5]>=5 and m[3]-m[1]>=3.5 and m[2]-m[0]>=3 and m[3]<base-22-y0 and not any(tl[0]<(m[0]+m[2])/2+x0<tl[1] for tl in tones.get((p,i),[]))]
        nm=[name(a,(m[0]+x0,m[1]+y0,m[2]+x0,m[3]+y0)) for m in mk]
        for q,m in enumerate(mk):
            for ox,oy,ol in OV.get(f'{p}.{i}',[]):
                if abs((m[0]+m[2])/2+x0-ox)<4 and abs((m[1]+m[3])/2+y0-oy)<5: nm[q]=(ol,0)
        for m,(k,d) in list(zip(mk,nm)):
            if k=='ar':       # a hook or a magpie's foot: part of the black sign
                o=(slice(max(0,int((m[1]-1)*K)),int((m[3]+1)*K)),slice(max(0,int((m[0]-1)*K)),int((m[2]+1)*K))); blk[o]|=big[o]<185
        NM={id(m):q for m,q in zip(mk,nm)}; mk=[m for m,(k,d) in zip(mk,nm) if k not in('ar','junk')]
        lines=[l for l in lines if not(l[2]-l[0]<17.5 and any(m[0]-3<(l[0]+l[2])/2<m[2]+3 and m[1]-5<l[1]<m[3]+5 for m,(k,d) in zip(mk,[q for q in nm if q[0] not in('ar','junk')])))]
        for r in fx.get('ink',[]):
            o=(slice(max(0,int((r[1]-y0)*K)),int((r[3]-y0)*K)),slice(int((r[0]-x0)*K),int((r[2]-x0)*K))); inkm=np.zeros(big.shape,bool); inkm[o]=big[o]<205; fx.setdefault('_i',[]).append(inkm)
        thin=blk&~nd.binary_opening(blk,np.ones((1,4*K))); blk&=(big<165)|(nd.binary_opening(thin,np.ones((9*K,1))))
        # thin upright strokes of the signs themselves, often as pale as cinnabar
        th=big<205; rod=nd.binary_opening(nd.binary_closing(th,np.ones((3*K,1))),np.ones((9*K,1))); rod&=~nd.binary_opening(rod,np.ones((1,int(4.2*K))))
        for m in mk: rod[int((m[1]-1)*K):int((m[3]+1)*K),max(0,int((m[0]-1)*K)):int((m[2]+1)*K)]=False
        rod=nd.binary_opening(rod,np.ones((8*K,1))); rl,rn=nd.label(rod,np.ones((3,3)))
        for o in nd.find_objects(rl):
            b=[o[1].start/K,o[0].start/K,o[1].stop/K,o[0].stop/K]
            if b[3]-b[1]>=8 and b[2]-b[0]<6 and base-94<b[1]+y0 and b[3]+y0<base-22 and not(b[1]<1): blk[o]|=(rl[o]>0)&(big[o]<198)
        blk|=nd.binary_closing(np.pad(blk,3*K),np.ones((3*K,1)))[3*K:-3*K,3*K:-3*K]&(big<225); sl_,sn=nd.label(blk,np.ones((3,3)))
        for c,o in enumerate(nd.find_objects(sl_),1):
            if (sl_[o]==c).sum()/K/K<7: blk[o]&=sl_[o]!=c
        for q in fx.pop('_i',[]): blk|=q
        for t0,t1 in tones.get((p,i),[]): blk[:,max(0,int((t0-x0-3)*K)):max(0,int((t1-x0+4)*K))]=False
        ys,xs=np.where(blk); xa,xb,ya,yb=max(0,xs.min()-K),xs.max()+K,max(0,ys.min()-K),min(blk.shape[0],ys.max()+K)
        g,pp=potrace(blk[ya:yb,xa:xb]); w,h=(xb-xa)/K,(yb-ya)/K
        open(f'ex/tr/e{p}.{i}.svg','w').write(f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 {xb-xa} {yb-ya}" width="{w:.2f}" height="{h:.2f}"><g transform="{g}">{pp}</g></svg>')
        N=[]
        for m in mk:
            b=(m[0]+x0,m[1]+y0,m[2]+x0,m[3]+y0); k,d=NM[id(m)]; d=round(d,2); N.append([k,*[round(v,1) for v in b],d])
        N+=[['i',round(s[0]+x0,1),round(s[1]+y0,1),round(s[2]+x0,1),round(s[3]+y0,1),0] for s in rav]
        N+=[['line',round(l[0]+x0,1),round(l[1]+y0,1),round(l[2]+x0,1),round(l[3]+y0,1),0] for l in lines]
        N+=[[e[4],*[round(float(v),1) for v in (e[0]+x0,e[1]+y0,e[2]+x0,e[3]+y0)],0] for e in ex]; N.sort(key=lambda n:n[1])
        R.append({'base':base,'x':float(x0+xa/K),'y':float(y0+ya/K),'w':w,'h':h,'marks':N}); print(p,i,round(w),len(N),' '.join(n[0]+('?' if n[5]>.35 else '') for n in N),flush=True)
    json.dump(R,open(f'ex/tr/{p}.json','w'))
