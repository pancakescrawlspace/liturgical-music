"""trace2.py OUTDIR PAGE...: every 'N' item of items.json: the black parts traced to OUTDIR/p<page>-<i>.svg, the grey
(cinnabar) ones only recorded. OUTDIR/z.json: name -> [width, height, base, [[x0,y0,x1,y1] of each mark, left to right]]"""
import sys; sys.argv,args=['x','/dev/null',sys.argv[1]],sys.argv[2:]
src=open('trace.py').read(); exec(src[:src.index('for line in open')])
D=json.load(open('items.json'))
try: FIX=json.load(open('fix.json'))   # boxes put right by hand
except: FIX={}
try: PLACES=json.load(open('places.json'))
except: PLACES={}
for p in args:
    im,a,base=page(p)
    L=[]
    for i,(k,bx,_) in enumerate(D[p]):
        if k!='N': continue
        if FIX.get(f'{int(p)}.{i}',{}).get('split'):
            core=nd.binary_erosion(a[bx[1]-2:bx[3]+2,bx[0]-2:bx[2]+2]<125,np.ones((4,3))); lb,nn=nd.label(a[bx[1]-2:bx[3]+2,bx[0]-2:bx[2]+2]<185,np.ones((3,3))); ob=nd.find_objects(lb)
            R=[[ob[q-1][1].start+bx[0]-2,ob[q-1][0].start+bx[1]-2,ob[q-1][1].stop+bx[0]-2,ob[q-1][0].stop+bx[1]-2] for q in set(lb[core])-{0}]
            for gx,gy in ((4,7),(7,7),(9,9)):
                ch=True
                while ch:
                    ch=False
                    for u in range(len(R)):
                        for v in range(u+1,len(R)):
                            A,B=R[u],R[v]
                            if A[0]<B[2]+gx and B[0]<A[2]+gx and A[1]<B[3]+gy and B[1]<A[3]+gy and max(A[3],B[3])-min(A[1],B[1])<=50:
                                R[u]=[min(A[0],B[0]),min(A[1],B[1]),max(A[2],B[2]),max(A[3],B[3])]; R.pop(v); ch=True; break
                        if ch: break
            R=[r for r in R if r[2]-r[0]>8]; m=(min(r[1] for r in R)+max(r[3] for r in R))/2
            R.sort(key=lambda r:((r[1]+r[3])/2>m,r[0]))
            L+=[(f'{i}{chr(97+q)}',r) for q,r in enumerate(R)]
        else: L.append((str(i),bx))
    for i,bx in L:
        fx=FIX.get(f'{int(p)}.{i}',{}); gr=fx.get('grow',[0,0,0,0]); bx=fx.get('box',bx); bx=[bx[0]-gr[0],bx[1]-gr[1],bx[2]+gr[2],bx[3]+gr[3]]
        x0,y0,x1,y1=bx[0]-44,bx[1]-26,bx[2]+26,bx[3]+18
        big=np.array(im.crop((x0,y0,x1,y1)).resize(((x1-x0)*K,(y1-y0)*K),Image.BICUBIC)).astype(float); big=nd.gaussian_filter(big,K*0.25)
        # tikhaya: a grey horizontal line, running through the neume
        grey=(big>88)&(big<190); ln=nd.binary_opening(grey,np.ones((1,8*K))); ll,nl=nd.label(nd.binary_dilation(ln,np.ones((K,3*K)))); lines=[]
        for o in nd.find_objects(ll):
            b=[o[1].start/K,o[0].start/K,o[1].stop/K,o[0].stop/K]
            if 'nolines' in fx and int(p)>=55: break
            if b[3]-b[1]<5 and b[2]-b[0]>13.5 and b[3]-b[1]>=2.6 and b[1]>bx[1]-y0-2 and b[3]<bx[3]-y0+6 and b[2]>bx[0]-x0+3 and b[0]<bx[2]-x0-10:
                lines.append([b[0]+1,b[1],b[2]-1,b[3],'line']); q=big[o]; q0=big.copy(); up=np.roll(q0,4*K,0)[o]; dn=np.roll(q0,-4*K,0)[o]; q[(q>88)&((up>165)|(dn>165))]=255
        if 'nolines' in fx: lines=[]
        if 'line' in fx:
            lines=[]
            r=fx['line']; lines.append([r[0]-x0,r[1]-y0,r[2]-x0,r[3]-y0,'line']); o=(slice(int((r[1]-y0-1.5)*K),int((r[3]-y0+1.5)*K)),slice(int((r[0]-x0-1)*K),int((r[2]-x0+1)*K)))
            q=big[o]; q0=big.copy(); up=np.roll(q0,4*K,0)[o]; dn=np.roll(q0,-4*K,0)[o]; q[(up>165)|(dn>165)]=255
        for r in fx.get('lines',[]):      # [x0,y0,x1,y1] of the middle of a grey line, level or slanting; removed from the ink
            L_=int(max(r[2]-r[0],1)*K); g0=big.copy()
            for q in range(L_+1):
                x=int((r[0]-x0)*K+q); y=int((r[1]-y0+(r[3]-r[1])*q/L_)*K)
                if not(0<=x<big.shape[1]): continue
                h2=int(2.2*K); ya,yb_=max(0,y-h2),min(big.shape[0]-1,y+h2); w_=np.linspace(0,1,yb_-ya+1); up,dn=g0[ya,x],g0[yb_,x]
                fill=up*(1-w_)+dn*w_; big[ya:yb_+1,x]=np.maximum(fill,np.minimum(big[ya:yb_+1,x],fill)) if min(up,dn)>70 or True else big[ya:yb_+1,x]
        for r in fx.get('marks',[]):      # marks that touch the neume: rectangles on the page
            q=big[int((r[1]-y0)*K):int((r[3]-y0)*K),int((r[0]-x0)*K):int((r[2]-x0)*K)]; q[q>fx.get('lim',96)]=255
        lab,n=nd.label(big<185,np.ones((3,3))); blk=np.zeros(big.shape,bool); mk=[]
        edge=set(lab[0])|set(lab[-1])|set(lab[:,0])|set(lab[:,-1]); obj=nd.find_objects(lab)
        for c in range(1,n+1):
            o=obj[c-1]; m=lab[o]==c; area=m.sum()/K/K
            if area<3: continue
            b=[o[1].start/K,o[0].start/K,o[1].stop/K,o[0].stop/K]
            dark=np.percentile(big[o][m],8)
            # does it lie in the neume's own box?
            ix=min(b[2],bx[2]-x0+1)-max(b[0],bx[0]-x0-1); iy=min(b[3],bx[3]-y0+1)-max(b[1],bx[1]-y0-1)
            inside=ix>0 and iy>0 and ix*iy>.6*(b[2]-b[0])*(b[3]-b[1])
            if dark<84 and inside: blk[o]|=m&(big[o]<(185 if (b[2]-b[0])<4 or True else 165))
            elif dark>=84 and c not in edge: mk.append([*b,round(float(dark)),round(float(area))])
        if not blk.any(): print(p,i,'EMPTY',bx); continue
        # the strokes of one mark together
        ch=True
        while ch:
            ch=False
            for u in range(len(mk)):
                for v in range(u+1,len(mk)):
                    A,B=mk[u],mk[v]
                    gx=3 if max(A[2]-A[0],B[2]-B[0])<6 or min(A[3]-A[1],B[3]-B[1])<4 else 1.6
                    if A[0]<B[2]+gx and B[0]<A[2]+gx and A[1]<B[3]+3 and B[1]<A[3]+3:
                        mk[u]=[min(A[0],B[0]),min(A[1],B[1]),max(A[2],B[2]),max(A[3],B[3]),max(A[4],B[4]),A[5]+B[5]]; mk.pop(v); ch=True; break
                if ch: break
        if int(p)>=55: mk=[m for m in mk if bx[1]-y0-7<(m[1]+m[3])/2<bx[3]-y0+4 and bx[0]-x0-37<(m[0]+m[2])/2<bx[2]-x0+1]   # not the lines of text above and below
        mk=[m for m in mk if m[5]>=5 and m[3]-m[1]>=3.5 and m[2]-m[0]>=3 and m[2]>bx[0]-x0-36 and m[1]>4 and m[3]<(bx[3]-y0+14)]; mk+=[[r[0]-x0,r[1]-y0,r[2]-x0,r[3]-y0,0,0] for r in fx.get('marks',[])]; mk.sort(); mk+=[l+[0] for l in lines]
        # ink of the neume: thick strokes at 165, thin ones at 185
        thin=blk&~nd.binary_opening(blk,np.ones((1,4*K)))
        blk&=(big<165)|(nd.binary_opening(thin,np.ones((9*K,1))))
        if int(p)>=44:      # thin upright strokes, often printed as pale as the cinnabar
            th=big<205; rod=nd.binary_opening(nd.binary_closing(th,np.ones((3*K,1))),np.ones(((15 if int(p)<55 else 9)*K,1))); rod&=~nd.binary_opening(rod,np.ones((1,int(4.2*K))))
            for r in PLACES.get(f'p{p}-{i}',[]):   # not the marks' own strokes
                if r[0] in('line','sl'): continue
                hw,hh=(9,10) if r[0] in('b','z') else (10,7) if r[0] in('m','mt','v') else (6.5,7); rod[max(0,int((r[2]-hh-y0)*K)):int((r[2]+hh-y0)*K),max(0,int((r[1]-hw-x0)*K)):int((r[1]+hw-x0)*K)]=False
            rod=nd.binary_opening(rod,np.ones(((12 if int(p)<55 else 8)*K,1))); rl,rn=nd.label(rod,np.ones((3,3)))
            for o in nd.find_objects(rl):
                X=(o[1].start+o[1].stop)/2/K+x0; Y=(o[0].start/K+y0,o[0].stop/K+y0)
                if Y[1]-Y[0]>=(12 if int(p)<55 else 8) and (o[1].stop-o[1].start)/K<6 and bx[0]-2<X<bx[2]+2 and Y[0]>bx[1]-3 and Y[1]<bx[3]+4: blk[o]|=(rl[o]>0)&(big[o]<195)
        if 'stroke' in fx:
            sx,s0,s1=fx['stroke']; blk[int((s0-y0)*K):int((s1-y0)*K),int((sx-x0-.8)*K):int((sx-x0+.8)*K)]=True
        if int(p)>=44:
            blk|=nd.binary_closing(np.pad(blk,3*K),np.ones((3*K,1)))[3*K:-3*K,3*K:-3*K]&(big<225); sl_,sn=nd.label(blk,np.ones((3,3)))
            for c,o in enumerate(nd.find_objects(sl_),1):
                if (sl_[o]==c).sum()/K/K<7: blk[o]&=sl_[o]!=c
        ys,xs=np.where(blk); q=K//2
        X0=min([xs.min()-q]+[int(m[0]*K) for m in mk]); X1=max([xs.max()+q]+[int(m[2]*K) for m in mk])
        Y0=min([ys.min()-q]+[int(m[1]*K) for m in mk]); Y1=max([ys.max()+q]+[int(m[3]*K) for m in mk])
        X0,Y0=max(0,X0),max(0,Y0); g,pp=potrace(blk[Y0:Y1,X0:X1]); w,h=(X1-X0)/K,(Y1-Y0)/K; name=f'p{p}-{i}'
        open(f'{out}/{name}.svg','w').write(f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 {X1-X0} {Y1-Y0}" width="{w:.2f}" height="{h:.2f}"><g transform="{g}">{pp}</g></svg>')
        yb=y0+ys.max()/K; yt=y0+ys.min()/K; cc=[b for b in base if yt+4<b<yb+16]
        b=min(cc,key=lambda v:abs(v-yb+4)) if cc else None
        meta[name]=[float(round(w,1)),float(round(h,1)),round(float((b if b else yb)-y0-Y0/K),1),[[float(round(v,1)) for v in (m[0]-X0/K,m[1]-Y0/K,m[2]-X0/K,m[3]-Y0/K)]+(['line'] if m[4]=='line' else []) for m in mk],[float(x0+X0/K),float(y0+Y0/K)],[float(round(v,1)) for v in ((xs.min()-X0)/K,(ys.min()-Y0)/K,(xs.max()-X0)/K,(ys.max()-Y0)/K)]]
        print(name,meta[name],'' if b else 'NO BASELINE',flush=True)
json.dump(meta,open(J,'w'))
