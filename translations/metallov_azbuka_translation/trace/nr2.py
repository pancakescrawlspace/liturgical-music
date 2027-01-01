"""nr2.py: flats and dots added; check on the corrected staves, or (argument) the staves of tab.json -> tab.json with new notes"""
import sys,json,numpy as np; from nr import *
def flat(a,x,yc,g):   # dark ink where the flat stands, left of a b
    w=a[int(yc-15):int(yc+7),int(round(x-13)):int(round(x-2))]; return float((w<120).sum())
def dot(a,x,yc,nx):
    w=a[int(round(yc-4)):int(round(yc+5)),int(round(x+12)):int(round(min(x+19,nx-3)))]; return float((w<110).sum())>=13 if w.size else False
def full(T,a,x0,x1,y,g,bars,clefw=28,lim=.56):
    L=lev(a,x0,x1,y,g); R=[r for r in read(T,a,x0,x1,y,g,bars,clefw) if r[3]>=lim]; out=[]; low=[]; i=0; B=list(bars)+[x1]
    yc=lambda r:L(r[0])+(4-PI[r[1]]/2)*g
    # what stands for a dot, a flat or a stem is not a note
    K=[]
    for r in sorted(R,key=lambda r:-r[3]):
        if r[3]<.61 and not (r[2]!=1 and PI[r[1]]>=8): low.append(r); continue
        if r[3]<.79 and any((9<r[0]-k[0]<18 and k[3]>r[3] and dot(a,k[0],yc(k),9999)) or (k[1]=='b' and 7<k[0]-r[0]<17 and flat(a,k[0],yc(k),g)>26) for k in K): low.append(r); continue
        K.append(r)
    K.sort()
    for x,p,d,s in K:
        nx=min([b for b in B if b>x]+[r[0] for r in K if r[0]>x+2]); c=L(x)+(4-PI[p]/2)*g
        f=p=='b' and flat(a,x,c,g)>26
        out.append([x,('_' if f else '')+p+('' if d==4 else str(d))+('.' if nx-x>=17.5 and dot(a,x,c,nx) else ''),s])
    return out,low
if __name__=='__main__':
    T,n=train()
    if len(sys.argv)<2:
        St=json.load(open(D+'/img/staves.json'))
        for i,(x0,x1,y,g,clef,bars,notes,op) in St.items():
            a=page(i.split('.')[0]); o,low=full(T,a,x0,x1,y,g,bars,28 if clef else 3); m=[]
            for t in notes.split():
                x,q=t.split(':'); x=float(x); r=[k for k in o if abs(k[0]-x)<6]
                q=re.sub('4(?=\\.?$)','',q.strip('[]'))
                if q!='K' and (not r or r[0][1]!=q): m.append(f'{x:.0f}:{q}->{r[0][1:] if r else "-"}')
            e=[k for k in o if all(abs(k[0]-float(t.split(":")[0]))>=6 for t in notes.split())]
            if m or e: print(i,m,'extra' if e else '',e)
    else:
        J=json.load(open('tab.json')); n=0
        for r in J:
            i,x0,x1,y,g,clef,bars=r[:7]; a=page(i.split('.')[0]); o,low=full(T,a,x0,x1,y,g,bars)
            r[7]=' '.join(f'{k[0]:g}:{k[1]}' for k in o); w=[k for k in o if k[2]<(.72 if k[1].strip('_')[:1] in 'gabcd' and k[1].strip('_')[:2]!='c' else .84)]; n+=len(o)
            if low or w: print(i,'weak',w,'below',low)
        json.dump(J,open('tab.json','w')); print(n,'notes')
