"""rg2.py: as rowgen.py fix, for the strings of Part II (spec2.txt); places of marks put in by hand are read off the combined sheets"""
import json,sys
from big import conv
M=json.load(open('tr2/z.json')); AUTO=json.load(open('marks.json')); F=json.load(open('fix.json')); PL=json.load(open('places.json'))
PL={k:v for k,v in PL.items() if int(k[1:4])<55}
for l in open('spec2.txt'):
    k,_,r=l.strip().partition(' '); K='p'+k; a,_,b=r.partition('+'); ns=a.split(); ad=b.split(); m=M[K]; X,Y=m[4]; pl=[[p[0]+X,p[1]+Y,p[2]+X,p[3]+Y] for p in m[3]]
    ex=[t.split('@')[1] for t in AUTO[K].split() if '@' in t]; al=len(pl)
    if len(ns)!=al+len(ex): print('COUNT',k,len(ns),al,len(ex),AUTO[K]); continue
    L=[]; res=[]; er=[]
    for i,n in enumerate(ns):
        if i<al: q=pl[i]
        else: cx,cy=map(float,ex[i-al].split(',')); q=[cx-5,cy-5,cx+5,cy+5]
        if n=='-': continue
        if n=='line': c=(q[1]+q[3])/2; res.append(['line',q[0],c,q[2]]); L.append([q[0],c,q[2],c]); continue
        cx,cy=(q[0]+q[2])/2,(q[1]+q[3])/2
        if n=='b': cx=q[2]-7
        if n=='m' and q[2]-q[0]<14.5: cx=q[2]-7.5
        res.append([n,round(cx,1),round(cy,1)])
    for t in ad:
        n,c=t.split('~'); s,c=c.split(':'); c=list(map(float,c.split(',')))
        if n=='l': _,a1,b1=conv(s,*c[:2]); _,a2,b2=conv(s,c[2],c[3]); L.append([a1,b1,a2,b2]); res.append(['line',round(a1,1),round(b1,1),round(a2,1)])
        else:
            _,cx,cy=conv(s,*c); res.append([n,round(cx,1),round(cy,1)]); w={'kg':12,'kn':10,'v':10}.get(n,6); er.append([cx-w,cy-6,cx+w,cy+6])
    PL[K]=res; f=f'{int(k[:3])}.{k[4:]}'; e={q:v for q,v in F.get(f,{}).items() if q not in('lines','marks','nolines')}
    if L: e['lines']=L
    e['nolines']=1
    if er: e['marks']=er; e['lim']=84
    F[f]=e
# the foot of the pauk touches a note of the staff below
F['65.1']['marks']=F['65.1'].get('marks',[])+[[425,494,441,523],[380,517,440,524]]; F['65.1']['lim']=0
F['70.0']['stroke']=[848,628,661]
json.dump(PL,open('places.json','w')); json.dump(F,open('fix.json','w'),indent=1)
out=[l.rstrip('\n') for l in open('rows.out') if float(l.split('"')[1])<55]
ids=[k for k in M if int(k[1:4])>=55]
for K in ids:
    f=f'{int(K[1:4])}.{K[5:]}'; s=[]
    for r in sorted(PL.get(K,[]),key=lambda r:r[1]): s.append({'line':'line@%.0f,%.1f,%.0f'}.get(r[0],r[0]+'@%.0f,%.0f')%tuple(r[1:]))
    out.append(f'row("{f}", "{" ".join(s)}")')
open('rows.out','w').write('\n'.join(out)+'\n'); print(len(ids),'strings')
