"xend.py: the true right end of each staff: the last place where at least four of the five lines are still there"
import json,os,numpy as np
from PIL import Image
D=os.path.expanduser('~/dev/liturgical-music/translations/metallov_azbuka_translation'); T=json.load(open(D+'/img/staves.json')); I={}
for i,(x0,x1,y,g,c,b,n) in T.items():
    p=int(i.split('.')[0]); a=I.setdefault(p,np.array(Image.open(f'pg/p-{p:03d}.jpg').convert('L')).astype(float))
    # bars: a run of dark over the height of the staff
    def bar(x): return all((a[int(y)+2+k:int(y)+4+k,x:x+2]<165).any() for k in range(0,int(4*g)-3,2))
    R=[x for x in range(int(x1)-14,min(int(x1)+45,a.shape[1]-3)) if bar(x)]; L=[x for x in range(max(0,int(x0)-25),int(x0)+10) if bar(x)]
    r=R and R[-1]+2; l=L and L[0]
    if (r and abs(r-x1)>4) or (l and abs(l-x0)>4) or not r: print(i,'x0',x0,l,'x1',x1,r)
