import json,sys
from PIL import Image,ImageDraw,ImageFont
F=ImageFont.truetype('/System/Library/Fonts/Helvetica.ttc',16); T=[]
for p in sys.argv[2:]:
    im=Image.open(f'pg/p-{p}.jpg').convert('RGB'); d=ImageDraw.Draw(im); n=s=0
    for k,b,r in json.load(open(f'rd/{p}.json')):
        d.rectangle(b,outline='red' if k=='N' else 'blue'); d.text((b[2]-14,b[1]-15),str(n if k=='N' else s),fill='red' if k=='N' else 'blue',font=F)
        if k=='N': n+=1
        else: s+=1
    T.append(im.crop((90,90,1060,1560)))
S=Image.new('RGB',(970*len(T),1470)); [S.paste(t,(970*i,0)) for i,t in enumerate(T)]; S.save(sys.argv[1])
