# dash.py PAGE: short rules standing for "not used" in the tables: y: x0-x1 ...
import sys,numpy as np
from PIL import Image
from scipy import ndimage as nd
for p in sys.argv[1:]:
    a=np.array(Image.open(f'pg/p-{p}.jpg').convert('L')).astype(float); d=nd.binary_closing(a<165,np.ones((1,5)))
    l,n=nd.label(d,np.ones((3,3))); R={}
    for o in nd.find_objects(l):
        w=o[1].stop-o[1].start; h=o[0].stop-o[0].start
        if 28<w<50 and h<=5: R.setdefault(round(o[0].start/6),[]).append((o[1].start,o[1].stop,o[0].start))
    for k in sorted(R): print(p,R[k][0][2],[(x,y) for x,y,_ in sorted(R[k])])
