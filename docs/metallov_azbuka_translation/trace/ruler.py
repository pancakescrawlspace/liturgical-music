"""ruler.py OUT page:y0:y1 ...: strips of pages at 2x with a scale of x on top and y at the left"""
import sys
from PIL import Image,ImageDraw,ImageFont
F=ImageFont.truetype('/System/Library/Fonts/Helvetica.ttc',13); T=[]
for s in sys.argv[2:]:
    p,y0,y1=s.split(':'); y0,y1=int(y0),int(y1); im=Image.open(f'pg/p-{p}.jpg').convert('L').crop((110,y0,1050,y1)).resize((1880,(y1-y0)*2),Image.BICUBIC)
    c=Image.new('RGB',(1880,im.height+18),'white'); c.paste(im,(0,18)); d=ImageDraw.Draw(c)
    for x in range(120,1050,10): d.line(((x-110)*2,18,(x-110)*2,18+(8 if x%50==0 else 3)),fill='red')
    for x in range(150,1050,50): d.text(((x-110)*2-10,2),str(x),fill='red',font=F); d.line(((x-110)*2,18,(x-110)*2,c.height),fill=(255,190,190))
    for y in range((y0+9)//10*10,y1,10): d.line((0,18+(y-y0)*2,5,18+(y-y0)*2),fill='blue'); 
    d.text((2,2),f'{p} y{y0}-{y1}',fill='blue',font=F); T.append(c)
S=Image.new('RGB',(1880,sum(t.height+4 for t in T)),'#888'); y=0
for t in T: S.paste(t,(0,y)); y+=t.height+4
S.save(sys.argv[1])
