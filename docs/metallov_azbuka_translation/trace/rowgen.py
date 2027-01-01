# rowgen.py fix | typ : from rowspec.txt (names of the marks that marks.py found, in its order; "-" drops one; after "+" marks and
# lines put in by hand, at places read off the sheets) -- fix: lines and added marks into fix.json, for trace2.py; typ: rows.out
import json,sys,re
M=json.load(open('tr2/z.json')); O=json.load(open('org.json')); AUTO=json.load(open('marks.json')); F=json.load(open('fix.json'))
PL=json.load(open('places.json')) if sys.argv[1]=='typ' else {}
out={}
for l in open('rowspec.txt'):
    l=l.rstrip('\n'); k,_,r=l.partition(' '); K='p'+k; a,_,b=r.partition('+'); ns=a.split(); ad=b.split()
    if sys.argv[1]=='fix':
        m=M[K]; X,Y=m[4]; pl=[[p[0]+X,p[1]+Y,p[2]+X,p[3]+Y] for p in m[3]]
        ex=[t.split('@')[1] for t in AUTO[K].split() if '@' in t]; al=len(pl)
        if len(ns)>al+len(ex) or len(ns)<al: print('COUNT',k,len(ns),al,len(ex),AUTO[K])
        L=[]; res=[]
        for i,n in enumerate(ns):
            if i<al: q=pl[i]
            else: cx,cy=map(float,ex[i-al].split(',')); q=[cx-5,cy-5,cx+5,cy+5]
            if n=='-': continue
            if n=='line': res.append(['line',q[0],(q[1]+q[3])/2,q[2]]); L.append([q[0],(q[1]+q[3])/2,q[2],(q[1]+q[3])/2]); continue
            cx,cy=(q[0]+q[2])/2,(q[1]+q[3])/2
            if n=='b' : cx=q[2]-7
            if n=='m' and q[2]-q[0]<14.5: cx=q[2]-7.5
            res.append([n,round(cx,1),round(cy,1)])
        tx,ty,x0,y0,z=O[K]; er=[]
        for t in ad:
            n,c=t.split('~'); c=list(map(float,c.split(','))); P=lambda x,y:(round(x0+(x-tx)/z,1),round(y0+(y-ty-22)/z,1))
            if n=='l':
                (a1,b1),(a2,b2)=P(*c[:2]),P(*c[2:]); L.append([a1,b1,a2,b2]); res.append(['sl',a1,b1,a2,b2] if abs(b1-b2)>2 else ['line',a1,b1,a2])
            else: cx,cy=P(*c); res.append([n,cx,cy]); w=9 if n in('m','v','ts','vt','mt') else 6; er.append([cx-w,cy-5.5,cx+w,cy+5.5])
        PL[K]=res; f=f'{int(k[:3])}.{k[4:]}'; e=F.get(f,{}); e.pop('lines',0); e.pop('marks',0)
        if L: e['lines']=L; e['nolines']=1
        if er: e['marks']=er; e['lim']=84
        if e: F[f]=e
    else:
        f=f'{int(k[:3])}.{k[4:]}'; s=[]
        for r in sorted(PL[K],key=lambda r:r[1]): s.append({'line':'line@%.0f,%.1f,%.0f','sl':'sl@%.0f,%.0f,%.0f,%.0f'}.get(r[0],r[0]+'@%.0f,%.0f')%tuple(r[1:]))
        out[f]=f'row("{f}", "{" ".join(s)}")'
if sys.argv[1]=='fix': json.dump(PL,open('places.json','w')); json.dump(F,open('fix.json','w'),indent=1)
else: open('rows.out','w').write('\n'.join(out.values())+'\n')
