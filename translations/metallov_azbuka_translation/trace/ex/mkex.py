"""mkex.py: ex/tr/*.json (signs and marks), ex/text.json (text) -> img/ex.json of the edition, one record per line"""
import json,re,os
_s=open('ex/align.py').read(); exec(_s[:_s.index('def segs')])
OVX=json.load(open('ex/ovx.json')) if os.path.exists('ex/ovx.json') else {}
D=os.path.expanduser('~/dev/liturgical-music/translations/metallov_azbuka_translation'); TX=json.load(open('ex/text.json')); B0=json.load(open('ex/b0.json')); IT=json.load(open('ex/items.json')); PT=json.load(open('ex/patch.json')); O={}; L={}; p=None; import statistics
for l in open('ex/text.txt'):
    l=l.rstrip('\n')
    if re.match(r'P \d+$',l): p=int(l[2:]); L[p]=[]; continue
    if re.match(r'H\d ',l) or l=='R' or not l: continue
    L[p].append(l)
for p in range(98,128):
    R=json.load(open(f'ex/tr/{p}.json')); T=TX[str(p)]; left=statistics.median([t[0][2] for t in T]); 
    for i,r in enumerate(R):
        b=r['base']; svg=open(f'ex/tr/e{p}.{i}.svg').read(); M=[]; ms=[list(m) for m in r['marks']]
        for x,a,b_ in PT.get(f'{p}.{i}',[]):
            q=min([q for q in ms if q[0]==a],key=lambda q:abs((q[1]+q[3])/2-x)); assert abs((q[1]+q[3])/2-x)<25,(p,i,a,x,q)
            if b_ is None: ms.remove(q)
            else: q[0]=b_
        u=0
        while u<len(ms):
            q=ms[u]; ms=[z for v,z in enumerate(ms) if not(v!=u and q[0] not in('line','i','bar','x') and (z[0]==q[0] and v>u or z[0]=='g' and q[0]=='gn') and abs(z[1]+z[3]-q[1]-q[3])<24 and abs(z[2]+z[4]-q[2]-q[4])<18)]; u=ms.index(q)+1
        for m in [m for m in ms if m[0]=='x']:
            n=min([q for q in ms if q[0] in('n','m')],key=lambda q:abs((q[1]+q[3])/2-(m[1]+m[3])/2)); x0,y0,x1,y1=min(m[1],n[1]),min(m[2],n[2]),max(m[3],n[3]),max(m[4],n[4]); ms=[q for q in ms if q is not m and q is not n]+[['k-n',x0,y0,x1,y1,0]]
        for k,x0,y0,x1,y1,d in ms:
            if k=='?': print('?',p,i,x0); continue
            f=lambda v:round(v,1)
            if k=='line': M.append([k,f(x0-left),f((y0+y1)/2-b),f(x1-x0)])
            elif k in('i','bar'): M.append([k,f((x0+x1)/2-left),f(y0-b),f(y1-y0)])
            else: M.append([k,f((x0+x1)/2-left),f((y0+y1)/2-b)])
        for a,x in OVX.get(f'{p}.{i}',{}).items(): T[i][int(a)][2:4]=[x,x+(width(T[i][int(a)][1]) if T[i][int(a)][0]=='t' else 8)]
        for a,z in enumerate(T[i]):
            if z[0]=='-' and a and f'{p}.{i}' not in OVX:
                pe=T[i][a-1][2]+width(T[i][a-1][1]); nx=T[i][a+1][2] if a+1<len(T[i]) else 2000
                if z[2]<pe+1 or z[2]+8>nx: c=max(pe+1,(pe+nx)/2-4) if nx<2000 else pe+1.5; z[2:4]=[c,c+min(8,max(4,nx-c-1))]
        t=[[w if k=='t' else k,round(x-left)]+([round(y-x)] if k!='t' else []) for k,w,x,y in T[i]]
        tn=[[a,round(int(x)/1.45+B0[str(p)]+(0)-left)] for a,x in re.findall(r'\{([^}@]*)@(\d+)\}',L[p][i])]
        O[f'{p}.{i}']={'s':[round(r['x']-left,1),round(r['y']-b,1),round(r['w'],1),round(r['h'],1)],'svg':svg,'m':M,'t':t,**({'g':tn} if tn else {})}
json.dump(O,open(D+'/img/ex.json','w'),ensure_ascii=False,separators=(',',':')); print(len(O),os.path.getsize(D+'/img/ex.json'))
