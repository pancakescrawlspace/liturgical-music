# The signs of the table on p. 9 (p13-tab, as trace/cut.py makes it) row by row, p13-r1 … p13-r6, so that the rows can be set a
# little further apart than in the print, where they run into each other. Run it in the directory of the edition, after cut.py.
import json,re
J='img/pieces.json'; P=json.load(open(J)); X,Y,W,H,_=P['p13-tab']
t=open('img/p13-tab.svg').read(); vw,vh=map(int,re.search(r'viewBox="0 0 (\d+) (\d+)"',t).groups()); U=vw/W
parts=[]; x=y=0
for s in re.search(r' d="([^"]+)"',t).group(1).split('z'):   # each outline: its start made absolute, and its extent
    tk=re.findall(r'[a-zA-Z]|-?\d+',s)
    if not tk: continue
    a,b=int(tk[1]),int(tk[2]); x,y=(a,b) if tk[0]=='M' else (x+a,y+b); sx,sy=x,y; xs,ys=[x],[y]; i=3; c='l'
    rest=' '.join(tk[3:]); rest=rest if tk[3].isalpha() else 'l '+rest
    while i<len(tk):
        if tk[i].isalpha(): c=tk[i]; i+=1
        n={'l':2,'c':6}[c]; x+=int(tk[i+n-2]); y+=int(tk[i+n-1]); i+=n; xs.append(x); ys.append(y)
    x,y=sx,sy
    parts.append((min(xs)/10/U,(vh-max(ys)/10)/U,max(xs)/10/U,(vh-min(ys)/10)/U,f'M{sx} {sy} {rest}z'))
under=[p for p in parts if p[2]-p[0]>8 and p[3]-p[1]<9 and any(abs((p[1]+p[3])/2-l)<7 for l in (70,141,207,271,344,414))]
def row(p):
    if p in under: return min(range(6),key=lambda k:abs((p[1]+p[3])/2-(70,141,207,271,344,414)[k]))
    m=(p[1]+p[3])/2; near=[(u[1]+u[3])/2 for u in under if u[0]-8<p[2] and u[2]+8>p[0]]
    return sum(m>l+1 for l in (70,141,207,271,344)) if not near else sum(m>min([v for v in near if abs(v-l)<7],default=l) for l in (70,141,207,271,344))
rows=[[] for _ in range(6)]
for p in parts:
    if p[1]<16.5 and p[3]<20: continue   # feet of the letters above the table
    rows[row(p)].append(p)
for k,r in enumerate(rows):
    y0=min(p[1] for p in r)-1; y1=max(p[3] for p in r)+1
    open(f'img/p13-r{k+1}.svg','w').write(f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 {y0*U:.0f} {vw} {(y1-y0)*U:.0f}" width="{W}" height="{y1-y0:.3f}"><path fill="#000" transform="translate(0,{vh}) scale(0.1,-0.1)" d="{" ".join(p[4] for p in r)}"/></svg>')
    P[f'p13-r{k+1}']=[X,round(Y+y0,2),W,round(y1-y0,2),round(Y+y1,2)]; print(k+1,len(r),P[f'p13-r{k+1}'])
json.dump(P,open(J,'w'),indent=0,sort_keys=True)
