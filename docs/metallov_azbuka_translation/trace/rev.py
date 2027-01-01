# rev.py OUT.png OUTDIR PAGE...: staves with the reading, neumes with their numbered marks
import sys,json
from PIL import Image,ImageDraw,ImageFont
D=json.load(open('items.json')); M=json.load(open(sys.argv[2]+'/z.json'))
F=ImageFont.truetype('/System/Library/Fonts/Helvetica.ttc',19); G=ImageFont.truetype('/System/Library/Fonts/Helvetica.ttc',15)
Z=3.4; W=1900; x=y=6; rowh=0; can=Image.new('RGB',(W,9000),'white'); d=ImageDraw.Draw(can)
for p in sys.argv[3:]:
    im=Image.open(f'pg/p-{p}.jpg').convert('RGB')
    LL=[(f'p{p}-{n}',k,b,t,n) for n,(k,b,t) in enumerate(D[p])]
    LL+=[(x,'N',None,'',x.split('-')[1]) for x in M if x.startswith(f'p{p}-') and x[-1].isalpha()]
    for nm,k,b,t,n in LL:
        if k=='N':
            if nm not in M: continue
            w,h,base,mk,(ox,oy),_=M[nm]; b=[ox,oy,ox+w,oy+h]; m=(4,3,4,3); t=''
        else: m=(2,14,2,10)
        box=[int(b[0]-m[0]),int(b[1]-m[1]),int(b[2]+m[2]),int(b[3]+m[3])]
        c=im.crop(box); c=c.resize((int(c.width*Z),int(c.height*Z)),Image.BICUBIC)
        if k=='N':
            e=ImageDraw.Draw(c)
            for i,q in enumerate(mk):
                X=(q[0]+ox-box[0])*Z; Y=(q[1]+oy-box[1])*Z
                e.rectangle((X,Y,(q[2]+ox-box[0])*Z,(q[3]+oy-box[1])*Z),outline=(255,120,120)); e.text((X,Y-2),str(i+1),fill='red',font=G)
        lab=f'{p[1:]}.{n} {t}'; w=max(c.width,int(d.textlength(lab,font=F)))+10
        if x+w>W: x=6; y+=rowh+5; rowh=0
        d.text((x,y),lab,fill='blue' if k=='S' else 'black',font=F); can.paste(c,(x,y+21)); d.rectangle((x-2,y-2,x+w-7,y+23+c.height),outline=(190,190,190)); x+=w; rowh=max(rowh,c.height+26)
can.crop((0,0,W,y+rowh+8)).save(sys.argv[1]); print(W,y+rowh)
