"""resid.py: ink of the neume lines that is in the scan and not in our drawing (R), and pale ink that we draw black (B): sheets ex/rs<k>.png, list ex/rs.json"""
import json,re,subprocess,numpy as np,scipy.ndimage as nd,sys,io
from PIL import Image,ImageDraw,ImageFont
IT=json.load(open('ex/items.json')); cells=[]; F=ImageFont.truetype('/System/Library/Fonts/Helvetica.ttc',11); DONE=json.load(open('ex/done.json')) if len(sys.argv)>1 else []
for p in range(98,128):
    im=Image.open(f'pg/p-{p+11:03d}.jpg').convert('L'); a=np.array(im).astype(float); R=json.load(open(f'ex/tr/{p}.json'))
    for i,r in enumerate(R):
        svg=open(f'ex/tr/e{p}.{i}.svg').read(); png=subprocess.run(['rsvg-convert','-w',str(round(r['w']*2)),'-h',str(round(r['h']*2))],input=svg.encode(),capture_output=True).stdout
        m=np.array(Image.open(io.BytesIO(png)))[:,:,3]>110; X,Y=int(r['x'])-30,int(r['base'])-94; W,H=int(r['w'])+60,72
        big=np.array(im.crop((X,Y,X+W,Y+H)).resize((W*2,H*2),3)).astype(float); blk=np.zeros(big.shape,bool); oy,ox=round((r['y']-Y)*2),round((r['x']-X)*2)
        ya,yb=max(0,oy),min(H*2,oy+m.shape[0]); blk[ya:yb,ox:ox+m.shape[1]]=m[ya-oy:yb-oy,:min(m.shape[1],blk.shape[1]-ox)]
        cov=nd.binary_dilation(blk,np.ones((5,5))); 
        for k,x0,y0,x1,y1,d in r['marks']:
            e=3 if k not in('line',) else 2; cov[max(0,int((y0-Y-e)*2)):int((y1-Y+e)*2),max(0,int((x0-X-e)*2)):int((x1-X+e)*2)]=True
        bad=(big<205)&~cov; lab,n=nd.label(nd.binary_dilation(bad,np.ones((3,3))))
        for c,o in enumerate(nd.find_objects(lab),1):
            q=bad[o]&(lab[o]==c); ar=q.sum()/4; b=(o[1].start/2+X,o[0].start/2+Y,o[1].stop/2+X,o[0].stop/2+Y)
            if ar<9 or b[1]<Y+2 and b[3]<Y+12 or b[1]>r['base']-34 and b[3]>r['base']-26 or b[3]>r['base']-25 or b[1]>r['base']-38 and b[2]-b[0]<10: continue
            cells.append(('R',p,i,*b))
        # pale parts of what we draw black: no dark pixel near
        loc=nd.minimum_filter(big,size=5); pale=blk&(loc>100); pale=nd.binary_opening(pale,np.ones((3,3))); lab,n=nd.label(nd.binary_dilation(pale,np.ones((5,5))))
        for c,o in enumerate(nd.find_objects(lab),1):
            ar=(pale[o]&(lab[o]==c)).sum()/4; b=(o[1].start/2+X,o[0].start/2+Y,o[1].stop/2+X,o[0].stop/2+Y)
            if ar<14 or b[2]-b[0]<6 or b[1]>r['base']-50: continue
            cells.append(('B',p,i,*b))
json.dump(cells,open('ex/rs.json','w')); print(len(cells),sum(c[0]=='R' for c in cells))
CW,CH=212,163; NX=8; NY=11
for s in range(0,len(cells),NX*NY):
    S=Image.new('RGB',(CW*NX,CH*NY),'white'); d=ImageDraw.Draw(S)
    for q,(t,p,i,x0,y0,x1,y1) in enumerate(cells[s:s+NX*NY]):
        im=Image.open(f'pg/p-{p+11:03d}.jpg').convert('L'); cx,base=(x0+x1)/2,IT[str(p)][2][i]; c=im.crop((int(cx-35),base-96,int(cx+35),base-24)).resize((210,132*216//216),3).convert('RGB'); k=3; X=q%NX*CW; Yc=q//NX*CH
        c=im.crop((int(cx-35),base-96,int(cx+35),base-46)).resize((210,150),3).convert('RGB'); S.paste(c,(X,Yc+11)); d.rectangle((X+(x0-int(cx-35))*3-1,Yc+11+(y0-base+96)*3-1,X+(x1-int(cx-35))*3+1,Yc+11+(y1-base+96)*3+1),outline=(255,0,0) if t=='R' else (0,90,255)); d.text((X+2,Yc),f'{s+q} {t}{p}.{i}',fill=(0,0,0),font=F)
    S.save(f'ex/rs{s//(NX*NY)}.png')
