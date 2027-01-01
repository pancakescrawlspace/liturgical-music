import re,json,numpy as np
from PIL import Image
from scipy import ndimage as nd
P={};p=None
for l in open('ex/text.txt'):
    l=l.rstrip('\n')
    if re.match(r'P \d+$',l): p=int(l[2:]); P[p]=[]; continue
    if re.match(r'H\d ',l) or l=='R' or not l: continue
    P[p].append(l)
OUT={}
for p,L in P.items():
    a=np.array(Image.open(f'pg/p-{p+11:03d}.jpg').convert('L')).astype(float); m=(a<100); m[:130 if p!=98 else 320]=0
    if p==105 or p==107 or p==121 or p==123: m[1490:]=0
    # text: many short strokes; count ink columns per row
    r=m[:,60:1100].sum(1).astype(float)
    # transitions per row = number of strokes crossed
    t=(np.diff(m[:,60:1100].astype(int),axis=1)==1).sum(1).astype(float); s=nd.uniform_filter1d(t,13)
    pk=[y for y in range(20,len(s)-20) if s[y]==s[y-20:y+21].max() and s[y]>4]
    pk2=[]
    for y in pk:
        if pk2 and y-pk2[-1]<30: 
            continue
        pk2.append(y)
    print(p,len(L),[(y,round(s[y])) for y in pk2])
