import sys,numpy as np
from PIL import Image
from scipy import ndimage as nd
for p in sys.argv[1:]:
    a=np.array(Image.open(f'pg/p-{p}.jpg').convert('L')).astype(float)
    core=nd.binary_erosion(a<110,np.ones((4,4))); lab,n=nd.label(a<190,np.ones((3,3)))
    obj=nd.find_objects(lab); R=[]
    for i in set(lab[core])-{0}:
        s=obj[i-1]; R.append([s[1].start,s[0].start,s[1].stop,s[0].stop])
    R=[r for r in R if r[1]>335]
    # merge near ones
    ch=True
    while ch:
        ch=False
        for i in range(len(R)):
            for j in range(i+1,len(R)):
                A,B=R[i],R[j]
                if A[0]<B[2]+9 and B[0]<A[2]+9 and A[1]<B[3]+4 and B[1]<A[3]+4:
                    R[i]=[min(A[0],B[0]),min(A[1],B[1]),max(A[2],B[2]),max(A[3],B[3])]; R.pop(j); ch=True; break
            if ch: break
    print(p,*[tuple(r) for r in sorted(R,key=lambda r:(round(r[1]/30),r[0]))],sep=' ')
