# cmp.py PAGES...: contact sheet, print above, typeset below
import sys,re,json,glob,os,subprocess
D=os.path.expanduser('~/dev/liturgical-music/translations/metallov_azbuka_translation'); M=json.load(open('tr2/z.json')); W=set(sys.argv[1:]); seen=[]
for f in sorted(glob.glob(D+'/*.typ')):
    for i,n in re.findall(r'zz\("([0-9]+\.[0-9]+[a-z]?)", *"([^"]*)"',open(f).read()):
        if i.split('.')[0] in W and (i,n) not in seen: seen.append((i,n))
os.makedirs('cmpi',exist_ok=True); c=''
for i,n in seen:
    p,q=i.split('.'); m=M[f'p{int(p):03d}-{q}']; x,y=m[4]; ink=m[5]; f=f'cmpi/{i}.png'
    bx=[x+ink[0]-30,y+ink[1]-14,ink[2]-ink[0]+50,ink[3]-ink[1]+26]
    subprocess.run(['magick',f'pg/p-{int(p):03d}.jpg','-crop','%dx%d+%d+%d'%(bx[2],bx[3],bx[0],bx[1]),'+repage','-resize','300%',f])
    c+=f'box(stroke:.3pt+luma(180),inset:3pt,stack(spacing:3pt,text(6pt)[{i}: {n}],image("/{os.getcwd()}/{f}",width:{bx[2]}*px*1.5),box(height:30pt,inset:(top:22pt,left:4pt),scale(150%,reflow:false,origin:left+horizon,zz("{i}","{n}"))))),\n'
open('cmp.typ','w').write(f'#import "{D}/common.typ": *\n#set page(width:640pt,height:auto,margin:8pt)\n#set text(font:serif,size:12pt)\n#set par(leading:4pt)\n#({c}).join(h(4pt))')
r=subprocess.run(['typst','compile','--root','/','--font-path',D+'/fonts','--font-path',D+'/../metallov_osmoglasie_translation/fonts','--font-path',D+'/../metallov_translation/fonts','cmp.typ','cmp.png','--ppi','200'],capture_output=True,text=True); print(r.stderr[-800:],len(seen))
