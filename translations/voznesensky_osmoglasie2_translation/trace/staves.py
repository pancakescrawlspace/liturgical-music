"""staves.py: finds the staves on the scan's pages (page images p001.png … in the directory $BOL): print page, then x0, x1 and the
y of the top and the bottom line of each staff. Used to write pieces.txt."""
import os,sys,glob
import numpy as np
from PIL import Image
def staves(a):
    # five lines at an equal distance (22-25 px): a comb on the length of the horizontal runs of each row, in the left and the
    # right half apart, since the staves are not quite level
    h,w=a.shape; d=(a|np.roll(a,1,0)|np.roll(a,-1,0))[:, :]
    def score(d):
        L=np.zeros(h)
        for y in range(h):
            z=np.flatnonzero(np.diff(np.r_[0,d[y].astype(int),0])); q=z[1::2]-z[::2]; L[y]=q[q>=14].sum()/d.shape[1]
        L=np.maximum(np.maximum(L,np.roll(L,1)),np.roll(L,-1)); best=np.zeros(h); gap=np.zeros(h)
        for g in np.arange(22,25.1,.5):
            o=[int(round(g*k)) for k in range(5)]; m=np.min([np.roll(L,-k) for k in o],axis=0); u=m>best; best[u]=m[u]; gap[u]=g
        return best,gap
    best,gap=score(d[:,w//12:w//2]); o=[]
    while best.max()>.22:
        y=int(best.argmax()); y=int(np.mean([v for v in range(max(0,y-4),y+5) if best[v]>=best.max()-.02])); o.append((y,int(y+4*gap[y]),round(float(best.max()),2))); best[max(0,y-120):y+120]=0
    return sorted(o)
if __name__=='__main__':
    for p in map(int,sys.argv[1:]):
        a=np.array(Image.open(f"{os.environ['BOL']}/p{p+2:03d}.png").convert('L'))<128
        o=[]
        for y0,y1,n in staves(a):
            x=np.flatnonzero(a[y0:y1].any(0)); o.append((int(x[0]),int(x[-1]),y0,y1,n))
        print(p,a.shape[::-1],*o)
