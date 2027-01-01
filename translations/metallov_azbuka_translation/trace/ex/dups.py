import json,numpy as np
from PIL import Image,ImageDraw
IT=json.load(open('ex/items.json')); cells=[]
for p in range(98,128):
    a=np.array(Image.open(f'pg/p-{p+11:03d}.jpg').convert('L')).astype(float)
    for i,r in enumerate(json.load(open(f'ex/tr/{p}.json'))):
        m=[q for q in r['marks'] if q[0] not in('line','i')]
        for u in range(len(m)):
            A=m[u]; cx,cy=(A[1]+A[3])/2,(A[2]+A[4])/2
            for B in m[u+1:]:
                dx=abs((B[1]+B[3])/2-cx); dy=abs((B[2]+B[4])/2-cy)
                if dx<11 and dy<9: cells.append((p,i,cx,f'{A[0]}+{B[0]}',A[:5],B[:5]))
            if A[0] in('m','p','v','mt','pt','vt'):
                top=A[2]+(5 if A[0][-1]=='t' else 0); z=a[int(top)-9:int(top)-1,int(cx)-5:int(cx)+6]; dot=z.min()<165 and z[:, :].max(1).min()>190 and (z<185).sum()<26
                if dot!=(A[0][-1]=='t'): cells.append((p,i,cx,f'{A[0]}?{int(z.min())}',A[:5]))
print(len(cells)); json.dump(cells,open('ex/du.json','w')); NX=12; S=Image.new('L',(NX*140,(len(cells)//NX+1)*124),255); d=ImageDraw.Draw(S)
for n,c in enumerate(cells):
    p,i,cx=c[:3]; b=IT[str(p)][2][i]; S.paste(Image.open(f'pg/p-{p+11:03d}.jpg').convert('L').crop((int(cx)-23,b-102,int(cx)+23,b-66)).resize((138,108),3),(n%NX*140,n//NX*124+12)); d.text((n%NX*140,n//NX*124),f'{n} {p}.{i} {c[3]}',fill=0)
S.save('ex/du.png'); print(S.size)
