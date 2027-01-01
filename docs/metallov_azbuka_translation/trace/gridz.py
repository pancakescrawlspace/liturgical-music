import json,sys
from PIL import Image,ImageDraw,ImageFont
M=json.load(open('tr2/z.json')); ft=ImageFont.truetype('/System/Library/Fonts/Supplemental/Arial.ttf',13); T=[]; Z=7
for a in sys.argv[2:]:
    s,o=(a.split('+')+['0'])[:2]; p,q=s.split('.'); m=M[f'p{int(p):03d}-{q}']; X,Y=m[4]; x0=int(X-14)+int(o); y0=int(Y-8); w,h=130,62
    im=Image.open(f'pg/p-{int(p):03d}.jpg').convert('RGB').crop((x0,y0,x0+w,y0+h)).resize((w*Z,h*Z),Image.BICUBIC); d=ImageDraw.Draw(im)
    for x in range(x0-x0%10+10,x0+w,10): d.line([((x-x0)*Z,0),((x-x0)*Z,h*Z)],fill='#9cf' if x%50 else '#06f'); d.text(((x-x0)*Z+1,0),str(x),fill='red',font=ft)
    for y in range(y0-y0%10+10,y0+h,10): d.line([(0,(y-y0)*Z),(w*Z,(y-y0)*Z)],fill='#9cf' if y%50 else '#06f'); d.text((1,(y-y0)*Z),str(y),fill='red',font=ft)
    d.text((40,h*Z-16),s,fill='black',font=ft); T.append(im)
W,H=130*Z+6,62*Z+6; S=Image.new('RGB',(2*W,(len(T)+1)//2*H),'white')
for i,t in enumerate(T): S.paste(t,(i%2*W,i//2*H))
S.save(sys.argv[1]); print(S.size)
