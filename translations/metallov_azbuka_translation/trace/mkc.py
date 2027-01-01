# mkc.py: writes the table pages 33-42 (part1c.typ after the first page) from the template below
import re,os
ST=[l.rstrip('\n') for l in open('staves2.txt')]; RW={re.match(r'row\("([\d.]+)"',l).group(1):l.strip() for l in open('rows.out') if l.strip()}
def S(p,y,x=None):
    c=[l for l in ST if l.startswith(f'{p:03d} ') and abs(float(re.match(r'\d+ staff\(\d+, \d+, ([\d.]+)',l).group(1))-y)<6 and (x is None or abs(int(re.match(r'\d+ staff\((\d+)',l).group(1))-x)<14)]
    if len(c)>1: c=[min(c,key=lambda l:abs(float(re.match(r'\d+ staff\(\d+, \d+, ([\d.]+)',l).group(1))-y))]
    assert len(c)==1,(p,y,x,c); return c[0][4:].replace(', bars: ()','').replace(', )',',)').replace(', clef: none','')
D=os.path.expanduser('~/dev/liturgical-music/translations/metallov_azbuka_translation/part1c.typ'); base=open(D).read().split('\n// p. 33')[0].rstrip()+'\n'
out=[]
used=set()
for blk in open('pages.txt').read().split('\n@')[1:]:
    h,_,b=blk.partition('\n'); scan,x0,y0,y1=map(int,h.split()); o=[f'\n// p. {scan-11}\n#pagebreak(weak: true)\n#{{\n  let (x0, y0) = ({x0}, {y0})\n  let (at, txt, head, col, lab, dash, row, staff) = on(x0, y0)\n  tpage(y0, {y1}, {{\n    at({x0}, {y0+12}, pg({scan-11}))']
    for l in b.split('\n'):
        if not l.strip(): continue
        t=l.split(None,1); k=t[0]; r=t[1] if len(t)>1 else ''
        if k=='S':
            for q in r.split(): a=q.split(','); o.append('    '+S(scan,float(a[0]),int(a[1]) if len(a)>1 else None))
        elif k=='R':
            for q in r.split(): o.append('    '+RW[f'{scan}.{q}']); used.add(f'{scan}.{q}')
        elif k=='D': a=r.split(); o.append(f'    dash({a[0]}, {", ".join(a[1:])})')
        elif k=='L': a,bb=r.split(' ',1); x,y=a.split(','); o.append(f'    lab({x}, {y})'+''.join(f'[{z.strip()}]' for z in bb.split('|')))
        elif k=='H': a,bb=r.split(' ',1); x,y=a.split(','); o.append(f'    head({x}, {y}'+(f', size: {9*76/len(bb):.1f}pt' if len(bb)>76 else '')+f')[{bb}]')
        elif k=='C': # column names: y x name; …
            y,bb=r.split(' ',1); o.append(f'    col({y}, '+', '.join((lambda u:f'({u[0]}, '+({'s':'agr.at(0)','d':'agr.at(1)','b':'agr.at(2)','t':'agr.at(3)'}.get(u[1].strip()) or f'[{u[1].strip()}]')+')')(z.strip().split(' ',1)) for z in bb.split(';'))+')')
        elif k=='Y': o.append(f'    let (at, txt, head, col, lab, dash, row, staff) = on(x0, y0 + {r.strip()}) // the lower parts of this page a little closer together than in the print')
        elif k=='N': a,bb=r.split(' ',1); x,y=a.split(','); o.append(f'    txt({x}, {y}, size: 13pt, align: center, text(font: modern)[{bb}])')
        elif k=='O': x,y=r.split(','); o.append(f'    at({x}, {y}, line(length: 84 * px, stroke: .4pt))')
        elif k=='T': a,bb=r.split(' ',1); x,y=a.split(','); o.append(f'    txt({x}, {y})[{bb}]')
        else: raise SystemExit(l)
    o.append('  })\n}'); out.append('\n'.join(o))
open(D,'w').write(base+'\n'.join(out)+'\n'); print('rows not used:',sorted(k for k in RW if k not in used and int(k.split('.')[0])<54))
