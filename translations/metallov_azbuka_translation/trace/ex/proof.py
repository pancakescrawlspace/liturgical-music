import json,statistics,os,subprocess,sys
from PIL import Image
D=os.path.expanduser('~/dev/liturgical-music/translations/metallov_azbuka_translation'); IT=json.load(open('ex/items.json')); TX=json.load(open('ex/text.json')); T=['#import "/translations/metallov_azbuka_translation/ex.typ": *','#set page(width: 104mm, height: auto, margin: (x: 3mm, y: 1mm))']
R='ex/proof'
for p in map(int,sys.argv[1:]):
    im=Image.open(f'pg/p-{p+11:03d}.jpg').convert('L'); left=int(statistics.median([t[0][2] for t in TX[str(p)]]))
    for i,b in enumerate(IT[str(p)][2]):
        s=im.crop((left-14,b-92,left+828,b+14)); s=s.resize((s.width*2,s.height*2),3); f=f'{D}/_proof/{p}.{i}.png'; os.makedirs(D+'/_proof',exist_ok=True); s.save(f)
        T.append(f'#block(width:100%,height:104*px,above:0pt,below:0pt,place(top+left,dx:-14*px,image("/translations/metallov_azbuka_translation/_proof/{p}.{i}.png", width: 842*px)))#exline("{p}.{i}")#block(above:0pt,below:3pt,line(length:100%,stroke:.3pt+blue))')
    T.append('#pagebreak(weak: true)')
open(D+'/_proof.typ','w').write('\n'.join(T)); r=os.path.expanduser('~/dev/liturgical-music')
subprocess.run(['typst','compile','--root',r,'--font-path',D+'/fonts','--font-path',D+'/../metallov_osmoglasie_translation/fonts','--font-path',D+'/../metallov_translation/fonts',D+'/_proof.typ',R+'/p.pdf'],check=True)
for f in os.listdir(D+'/_proof'): os.remove(D+'/_proof/'+f)
os.rmdir(D+'/_proof'); os.remove(D+'/_proof.typ')
