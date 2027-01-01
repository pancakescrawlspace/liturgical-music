"""faint.py: very pale upright strokes (ravno) at the left of a sign, not yet recorded -> sheet ex/fa.png, ex/fa.json"""
import json,numpy as np,scipy.ndimage as nd
from PIL import Image,ImageDraw
IT=json.load(open('ex/items.json')); out=[]
for p in range(98,128):
    a=np.array(Image.open(f'pg/p-{p+11:03d}.jpg').convert('L')).astype(float); R=json.load(open(f'ex/tr/{p}.json'))
    for i,r in enumerate(R):
        b=r['base']; X=int(r['x'])-20; X1=int(r['x']+r['w'])+10; best=[]
        for y in range(b-88,b-66,2):
            w=a[y:y+15,X:X1]; m=w.mean(0); mx=w.max(0); s=np.minimum(np.minimum(np.roll(m,3),np.roll(m,-3)),np.minimum(np.roll(m,4),np.roll(m,-4))); d=s-np.minimum(m,(m+np.minimum(np.roll(m,1),np.roll(m,-1)))/2)
            for x in range(6,len(d)-30):
                if d[x]>9 and d[x]==d[x-2:x+3].max() and m[x]>168 and mx[x]<250 and a[y+5:y+40,X+x+5:X+x+30].min()<90 and a[y:y+15,X+x-5:X+x+6].min()>95: best.append((d[x],X+x,y))
        best.sort(reverse=True); K=[]
        for v,x,y in best:
            if all(abs(x-k[1])>5 for k in K) and not any(q[1]-4<x<q[3]+4 and q[2]-6<y+8<q[4]+6 for q in r['marks']): K.append((v,x,y))
        out+=[(p,i,x,y,round(float(v),1)) for v,x,y in K]
out.sort(key=lambda o:-o[4]); json.dump(out,open('ex/fa.json','w')); print(len(out)); NX=12; S=Image.new('L',(NX*140,(len(out)//NX+1)*118),255); d=ImageDraw.Draw(S)
for n,(p,i,x,y,v) in enumerate(out):
    b=IT[str(p)][2][i]; c=Image.open(f'pg/p-{p+11:03d}.jpg').convert('L').crop((x-20,b-94,x+26,b-60)).resize((138,102),3).point(lambda t:max(0,min(255,int((t-90)*1.6)))); S.paste(c,(n%NX*140,n//NX*118+12)); d.text((n%NX*140,n//NX*118),f'{n} {p}.{i} {v}',fill=0)
S.save('ex/fa.png'); print(S.size)
