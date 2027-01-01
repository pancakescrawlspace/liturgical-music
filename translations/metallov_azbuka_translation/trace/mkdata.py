"""mkdata.py: strings of neumes (rows.out) and staves (rd/*.json with stcor.txt) of the text pages -> img/strings.json, img/staves.json.
stcor.txt: "62.0 clef=none x1=940 bars=789,938 -797 +823:c4 846:f2 …": -x drops the note at x, +x:note puts one in (or in place of the one at x)"""
import json,re,os
D=os.path.expanduser('~/dev/liturgical-music/translations/metallov_azbuka_translation')
S={}
for l in open('rows.out'):
    i,n=re.match(r'row\("([\d.]+\w?)", "(.*)"\)',l).groups()
    if int(i.split('.')[0])>=54: S[i]=n
json.dump(S,open(D+'/img/strings.json','w'),separators=(',',':'))
COR={}
if os.path.exists('stcor.txt'):
    for l in open('stcor.txt'):
        if l.strip(): a=l.split(); COR.setdefault(a[0],[]).extend(a[1:])
T={}
def add(i,x0,x1,y,g,clef,bars,notes):
    N={}; op=''
    for c in COR.get(i,[]):
        if c.startswith('x1='): x1=float(c[3:])
    for t in notes.split():
        x,q=t.split(':')
        if '?' in q or '!' in q or float(x)>x1-9 or float(x)<x0+3: continue
        N[float(x)]=q
    for c in COR.get(i,[]):
        if c.startswith('clef='): clef=None if c[5:]=='none' else float(c[5:])
        elif c.startswith('x0='): x0=float(c[3:])
        elif c.startswith('x1='): x1=float(c[3:])
        elif c.startswith('open='): op=c[5:]
        elif c.startswith('y='): y=float(c[2:])
        elif c.startswith('bars='): bars=[float(v) for v in c[5:].split(',') if v]
        else:
            x=float(c[1:].split(':')[0]); k=[q for q in N if abs(q-x)<6]
            if c[0]=='-': assert k,(i,c)
            k=[] if c[0]=='+' and c.endswith('!') else k
            for q in k: del N[q]
            if c[0]=='+': N[x]=c.split(':')[1].rstrip('!')
    if clef is not None and not x0<clef<x1: clef=None
    bars=[b for b in bars if x0+12<b<x1-9]
    T[i]=[round(x0,1),round(x1,1),round(y,1),round(g,2),clef and round(clef),[round(b) for b in bars],' '.join(f'{x:g}:{N[x]}' for x in sorted(N)),op]
add('54.0',251,724,577.2,9.9,None,[388,508,626],"260:d4 283:e4 308:d4 355:c4") if 0 else None
for p in range(55,89):
    if p==56: continue
    for i,(k,b,r) in enumerate(r for r in json.load(open(f'rd/{p:03d}.json')) if r[0]=='S'):
        add(f'{p}.{i}',b[0]+.5,b[2],r['y'],r['g'],r['clef'],r['bars'],r['notes'])
for l in open('stadd.txt') if os.path.exists('stadd.txt') else []:
    i,x0,x1,y,g,clef,bars,notes=l.strip().split('|'); add(i,float(x0),float(x1),float(y),float(g),float(clef) if clef else None,[float(b) for b in bars.split(',') if b],notes)
json.dump(T,open(D+'/img/staves.json','w'),separators=(',',':')); print(len(S),len(T))
