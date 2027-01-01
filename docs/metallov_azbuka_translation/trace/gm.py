# gm.py PAGE x0 x1: small grey marks in a strip of the page: centre, size
import sys,numpy as np
from PIL import Image
from scipy import ndimage as nd
p,x0,x1=sys.argv[1],int(sys.argv[2]),int(sys.argv[3])
im=Image.open(f'pg/p-{p}.jpg').convert('L').crop((x0,0,x1,1660)); K=4
b=nd.gaussian_filter(np.array(im.resize((im.width*K,im.height*K),Image.BICUBIC)).astype(float),1); l,n=nd.label(b<205,np.ones((3,3)))
for i,o in enumerate(nd.find_objects(l),1):
    w=(o[1].stop-o[1].start)/K; h=(o[0].stop-o[0].start)/K; m=l[o]==i
    if 3<h<22 and 2<w<30 and np.percentile(b[o][m],8)>84: print('%.0f,%.0f  %.0fx%.0f'%(x0+(o[1].start+o[1].stop)/2/K,(o[0].start+o[0].stop)/2/K,w,h))
