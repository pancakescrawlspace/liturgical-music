"""zoom.py 'page.line x0 x1' ...: pieces of the scan, enlarged (x in pixels from the left edge of the text, 0-814)"""
import sys,json,statistics
from PIL import Image,ImageDraw
IT=json.load(open('ex/items.json')); TX=json.load(open('ex/text.json')); C=[]
for a in sys.argv[1:]:
    k,x0,x1=a.split(); p,i=map(int,k.split('.')); L=int(statistics.median([t[0][2] for t in TX[str(p)]])); b=IT[str(p)][2][i]
    c=Image.open(f'pg/p-{p+11:03d}.jpg').convert('L').crop((L+int(x0),b-100,L+int(x1),b+12)); C.append((a,c.resize((c.width*4,c.height*4),3)))
W=max(c.width for a,c in C); cols=2 if W<800 else 1; W=W*cols+20; H=(len(C)+cols-1)//cols*465; S=Image.new('L',(W,H),255); d=ImageDraw.Draw(S)
for n,(a,c) in enumerate(C): S.paste(c,(n%cols*(W//2),n//cols*465+14)); d.text((n%cols*(W//2),n//cols*465),a,fill=0)
S.save('ex/zoom.png'); print(S.size)
