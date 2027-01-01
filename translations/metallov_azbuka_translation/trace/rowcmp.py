# rowcmp.py PAGE...: for each row of the tables the print above, the typeset row below -> rowcmp-PAGE.png
import sys,re,json,os,subprocess
D=os.path.expanduser('~/dev/liturgical-music/translations/metallov_azbuka_translation'); M=json.load(open('tr2/z.json')); rows=json.load(open('tr2/z.json'))
os.makedirs('cmpi',exist_ok=True)
L=[l.strip() for l in open('rows.out') if l.strip()]
for p in sys.argv[1:]:
    c=''
    for l in L:
        i=re.match(r'row\("([\d.]+)"',l).group(1); pp,q=i.split('.')
        if int(pp)!=int(p): continue
        m=M[f'p{int(pp):03d}-{q}']; x,y=m[4]; X0,Y0=int(x)-36,int(y)-9; W=int(m[0])+60; H=int(m[1])+18
        subprocess.run(['magick',f'pg/p-{int(pp):03d}.jpg','-crop',f'{W}x{H}+{X0}+{Y0}','+repage','-resize','300%',f'cmpi/r{i}.png'])
        c+=f'box(stroke:.3pt+luma(150),clip:true,width:{W}*px,{{text(4pt)[{i}];image("/{os.getcwd()}/cmpi/r{i}.png",width:{W}*px);block(width:{W}*px,height:{H}*px,above:1pt,{{let (row,)=(on({X0},{Y0}).row,);{l}}})}}),\n'
    open('rc.typ','w').write(f'#import "{D}/tables.typ": *\n#set page(width:900*px,height:auto,margin:4pt)\n#set text(font:serif,size:12pt)\n#set par(leading:4pt)\n#({c}).join(h(4pt))')
    r=subprocess.run(['typst','compile','--root','/','--font-path',D+'/fonts','--font-path',D+'/../metallov_osmoglasie_translation/fonts','--font-path',D+'/../metallov_translation/fonts','rc.typ',f'rowcmp-{p}.png','--ppi','420'],capture_output=True,text=True); print(p,r.stderr[-500:])
