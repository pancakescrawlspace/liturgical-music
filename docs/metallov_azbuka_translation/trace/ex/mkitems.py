"""mkitems.py: finds the lines of neumes of the reading exercises (scan pages 109-138) with the baselines of their text -> ex/items.json"""
import re,json,numpy as np
from PIL import Image
from scipy import ndimage as nd
P={};p=None;TONE={}
for l in open('ex/text.txt'):
    l=l.rstrip('\n')
    if re.match(r'P \d+$',l): p=int(l[2:]); P[p]=[]; continue
    if re.match(r'H\d ',l) or l=='R' or not l: continue
    P[p].append(l)
OUT={}
for p,L in P.items():
    a=np.array(Image.open(f'pg/p-{p+11:03d}.jpg').convert('L')).astype(float); m=(a<100); m[:130 if p!=98 else 320]=0
    if p in(105,107,121,123): m[1490:]=0
    t=(np.diff(m[:,60:1100].astype(int),axis=1)==1).sum(1).astype(float); s=nd.uniform_filter1d(t,13); pk=[]
    for y in range(20,len(s)-20):
        if s[y]==s[y-20:y+21].max() and s[y]>3.5 and not(pk and y-pk[-1]<30): pk.append(y)
    # the text lines: the second of each pair
    T=[]; i=0
    while i<len(pk):
        if i+1<len(pk) and pk[i+1]-pk[i]<=52: T.append(pk[i+1]); i+=2
        else: T.append(pk[i]); i+=1
    T=T[:len(L)]; assert len(T)==len(L),(p,len(T),len(L))
    B=[]
    for y in T:
        c=[(t[v-4:v+1].mean()-t[v+2:v+6].mean(),v) for v in range(y-4,y+24)]; B.append(max(c)[1]+1)
    col=np.where(m[130:1500].sum(0)>12)[0]; x0=int(min(col[col>60])); x1=int(max(col[col<1100])); OUT[p]=[x0,x1,B]; print(p,x0,x1,B,np.diff(B))
json.dump(OUT,open('ex/items.json','w'))
