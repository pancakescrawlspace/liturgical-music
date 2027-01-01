import json,sys
from PIL import Image,ImageDraw,ImageFont
M=json.load(open('tr2/z.json')); K=json.load(open('marks.json')); T=json.load(open('tab.json')); P={'kgn':'G','kn':'A','ts':'B','g':'c','n':'d','s':'e','m':'f','p':'g','v':'a','mt':'_b','pt':'cc','vt':'dd'}
import re
first={}
for r in T:
    N=sorted((float(a.split(':')[0]),a.split(':')[1]) for a in r[7].split())
    for x,num,sid,nm,nx in r[10]:
        nn=[q for a,q in N if a>x-5][:1]
        if sid: first[sid]=nn[0] if nn else '-'
bad=[]
for s,f in first.items():
    p,q=s.split('.'); k=f'p{int(p):03d}-{q}'; ms=[m.split('@')[0] for m in K.get(k,'').split()]; pm=[P[m] for m in ms if m in P]
    f0=re.sub(r'[0-9.!?]','',f).split('/')[0]
    if not pm or pm[0]!=f0: bad.append(s); print(s,f,ms)
ids=bad+[a for a in sys.argv[1:] if a not in bad]; ft=ImageFont.truetype('/System/Library/Fonts/Supplemental/Arial.ttf',22); tiles=[]
for s in ids:
    p,q=s.split('.'); m=M[f'p{int(p):03d}-{q}']; X,Y=m[4]; ink=m[5]; x0=int(X+min(0,ink[0])-14); im=Image.open(f'pg/p-{int(p):03d}.jpg').convert('L').crop((x0,int(Y-6),int(min(x0+235,X+m[0]+10)),int(Y+m[1]+6))); im=im.resize((im.width*4,im.height*4),Image.BICUBIC); t=Image.new('L',(960,im.height+26),255); t.paste(im,(0,26)); d=ImageDraw.Draw(t); d.text((2,0),s+'  '+str(first.get(s))+'  '+K[f'p{int(p):03d}-{q}'],fill=0,font=ft); tiles.append(t)
n=0
for c in range(0,len(tiles),16):
    b=tiles[c:c+16]; S=Image.new('L',(1930,8*270),200)
    y=[0,0]
    for i,t in enumerate(b): j=i%2; S.paste(t,(j*966,y[j])); y[j]+=t.height+6
    S.crop((0,0,1930,max(y))).save(f'zd-{n}.png'); print(f'zd-{n}.png',S.size,max(y)); n+=1
