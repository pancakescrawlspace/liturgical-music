# stcmp.py PAGE...: every staff, print above, typeset below -> stcmp-PAGE.png
import sys,re,os,subprocess
D=os.path.expanduser('~/dev/liturgical-music/translations/metallov_azbuka_translation'); W=900
for p in sys.argv[1:]:
    c=''
    for j,l in enumerate(l for l in open('staves2.txt') if l.startswith(p)):
        l=l[4:].strip(); x0,x1,y=map(float,re.match(r'staff\((\d+), (\d+), ([\d.]+)',l).groups()); X,Y=int(x0)-6,int(y)-22; w,h=int(x1-x0)+14,72
        subprocess.run(['magick',f'pg/p-{p}.jpg','-crop',f'{w}x{h}+{X}+{Y}','+repage','-resize','300%',f'cmpi/s{p}-{j}.png'])
        c+=f'box(clip:true,width:{w}*px,stack(image("/{os.getcwd()}/cmpi/s{p}-{j}.png",width:{w}*px),block(width:{w}*px,height:{h-8}*px,{{let (staff,)=(on({X},{Y}).staff,);{l}}}))),\n'
    open('sc.typ','w').write(f'#import "{D}/tables.typ": *\n#set page(width:870*px,height:auto,margin:4pt)\n#set text(font:serif,size:12pt)\n#set par(leading:4pt)\n#({c}).join(h(10pt))')
    r=subprocess.run(['typst','compile','--root','/','--font-path',D+'/fonts','sc.typ',f'stcmp-{p}.png','--ppi','330'],capture_output=True,text=True); print(p,r.stderr[-600:])
