"""mktab.py: tab.json with the corrections of tabcor.txt (as stcor.txt) and the names of the marks -> img/tabs.json"""
import json,re,os
D=os.path.expanduser('~/dev/liturgical-music/docs/metallov_azbuka_translation'); COR={}
for l in open('tabcor.txt') if os.path.exists('tabcor.txt') else []:
    l=l.split('#')[0]
    if l.strip(): a=l.split(); COR.setdefault(a[0],[]).extend(a[1:])
PL=json.load(open('tabplaces.json')) if os.path.exists('tabplaces.json') else {}
T={}
for i,x0,x1,y,g,clef,bars,notes,op,dbl,row in json.load(open('tab.json')):
    N={}
    for t in notes.split():
        x,q=t.split(':')
        if '?' in q or '!' in q or float(x)>x1-9 or float(x)<x0+27: continue
        N[float(x)]=q
    for c in COR.get(i,[]):
        if c.startswith('x0='): x0=float(c[3:])
        elif c.startswith('x1='): x1=float(c[3:])
        elif c.startswith('open='): op=c[5:]
        elif c.startswith('y='): y=float(c[2:])
        elif c.startswith('bars='): bars=[float(v) for v in c[5:].split(',') if v]
        else:
            x=float(c[1:].split(':')[0]); k=[q for q in N if abs(q-x)<6]
            if c[0]=='-' and not k: print('NOT THERE',i,c)
            k=[] if c.endswith('!') else k
            for q in k: del N[q]
            if c[0]=='+': N[x]=c.split(':')[1].rstrip('!')
    if dbl and round(x1-5) not in bars: bars=bars+[round(x1-5)]
    R=[[sx,num,sid,name,nx,PL.get(sid,'')] for sx,num,sid,name,nx in row]
    T[i]=[round(x0,1),round(x1,1),round(y,1),round(g,2),round(x0+10),bars,' '.join(f'{x:g}:{N[x]}' for x in sorted(N)),op,R]
json.dump(T,open(D+'/img/tabs.json','w'),separators=(',',':'),ensure_ascii=False); print(len(T))
