"""zn.py PAGE  -> components.png: finds the neumes and staves on page image p-PAGE.jpg
   components that are not letters: taller than a letter with thick dark strokes, or boxes."""
import sys,numpy as np
from PIL import Image,ImageDraw
from scipy import ndimage as nd
p=sys.argv[1]; a=np.array(Image.open(f'pg/p-{p}.jpg').convert('L')).astype(float)
# thick ink: erosion of dark pixels survives 4x4
d=a<110
core=nd.binary_erosion(d,np.ones((4,4)))
lab,n=nd.label(a<190,np.ones((3,3)))
ids=set(lab[core])-{0}
obj=nd.find_objects(lab)
im=Image.open(f'pg/p-{p}.jpg').convert('RGB'); dr=ImageDraw.Draw(im)
for i in ids:
    s=obj[i-1]; y0,y1,x0,x1=s[0].start,s[0].stop,s[1].start,s[1].stop
    if y0<130: continue
    dr.rectangle([x0-1,y0-1,x1,y1],outline=(255,0,0)); dr.text((x0,y0-11),f'{x0},{y0}',fill=(0,0,255))
im.crop((60,100,1100,1560)).save(f'comp-{p}.png')
