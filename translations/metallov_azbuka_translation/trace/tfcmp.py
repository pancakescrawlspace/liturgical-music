# sfcmp.py OUT ID-PAGES…: each staff of the text pages, print above, drawn below
import sys,json,os,subprocess
D=os.path.expanduser('~/dev/liturgical-music/translations/metallov_azbuka_translation'); T=json.load(open(D+'/img/tabs.json')); c=''
for i,t in T.items():
    if i not in sys.argv[2:]: continue
    p=i.split('.')[0]
    x0,x1,y=t[:3]; X,Y=int(x0)-6,int(y)-24; w,h=int(x1-x0)+12,68
    subprocess.run(['magick',f'pg/p-{int(p):03d}.jpg','-crop',f'{w}x{h}+{X}+{Y}','+repage','-resize','300%',f'cmpi/f{i}.png'])
    c+=f'box(width:{w}*px,stack(text(5pt,fill:blue)[{i}],image("/{os.getcwd()}/cmpi/f{i}.png",width:{w}*px),block(width:{w}*px,height:{h-6}*px,{{let (x0,x1,y,g,clef,bars,notes,open)=json("{D}/img/tabs.json").at("{i}").slice(0,8);let (staff,)=(on({X},{Y}).staff,);staff(x0,x1,y,notes,bars:bars,clef:clef,g:g,open:open)}}))),\n'
open('sf.typ','w').write(f'#import "{D}/tables.typ": *\n#set page(width:1680*px,height:auto,margin:1pt)\n#set text(font:modern,size:12pt)\n#set par(leading:3pt)\n#({c}).join(h(4*px))')
r=subprocess.run(['typst','compile','--root','/','--font-path',D+'/fonts','sf.typ',sys.argv[1],'--ppi','420'],capture_output=True,text=True); print(r.stderr[-800:])
