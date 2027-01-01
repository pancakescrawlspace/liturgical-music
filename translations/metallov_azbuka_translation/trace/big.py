"""big.py OUT: crops of doubtful marks, 9x: page:cx,cy (page coordinates)"""
import sys
from PIL import Image,ImageDraw,ImageFont
import json,re
AK=json.load(open('marks.json')); O={k:v for k,v in json.load(open('org.json')).items() if k in AK}; H={}
C={'c1':['055','061','062','063'],'c2':['064','065','066','067','068'],'b1':['069','070','071','072','073'],'b2':['074','076','077'],'b3':['078','079','080','081','082','083'],'b4':['084','085','086','087','088']}
def conv(c,X,Y):
    if c=='p': return None,X,Y
    y=0
    for p in C[c]:
        h=Image.open(f'marks-{p}.png').height
        if Y<y+h:
            Y-=y; best=None
            for k,(tx,ty,x0,y0,z) in O.items():
                if k.startswith('p'+p) and tx<=X+4 and ty<=Y and (best is None or (ty,tx)>(best[1],best[0])): best=(tx,ty,x0,y0,z)
            # the row whose top is nearest above, then the column
            rows=[v for k,v in O.items() if k.startswith('p'+p) and v[1]<=Y]; t=max(v[1] for v in rows); v=max((v for v in rows if v[1]==t and v[0]<=X+2),key=lambda v:v[0])
            return p,v[2]+(X-v[0])/v[4],v[3]+(Y-v[1]-22)/v[4]
        y+=h
if __name__=='__main__':
    F=ImageFont.truetype('/System/Library/Fonts/Helvetica.ttc',14); Z=9; T=[]
    for s in sys.argv[2:]:
        c,xy=s.split(':'); X,Y=map(float,xy.split(',')); p,x,y=conv(c,X,Y); im=Image.open(f'pg/p-{p}.jpg').convert('L').crop((int(x-19),int(y-13),int(x+19),int(y+13))).resize((38*Z//2*1,26*Z//2*1),Image.BICUBIC)
        t=Image.new('L',(im.width+4,im.height+18),255); t.paste(im,(0,16)); ImageDraw.Draw(t).text((1,1),f'{p} {s}',fill=0,font=F); T.append(t)
    W=10; S=Image.new('L',(W*(T[0].width+4),((len(T)-1)//W+1)*(T[0].height+4)),120)
    for i,t in enumerate(T): S.paste(t,(i%W*(t.width+4),i//W*(t.height+4)))
    S.save(sys.argv[1])
