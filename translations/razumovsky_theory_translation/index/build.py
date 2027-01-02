#!/usr/bin/env python3
"""Turns the typed index (p*.txt) into ../app3.typ, and reports references whose tone and folio disagree.
Line: bold | rest | English | references; "-" repeats the bold word; "-*" repeats the first word with a bold second one."""
import re,glob,os
here=os.path.dirname(os.path.abspath(__file__))
CH={'z':'Zn.','mz':'S. Zn.','g':'Gr.','k':'Kiev.','b':'Bulg.','p':'Put.','u':'unkn.'}
BK={'I':'I.','O':'O.','F':'F.','Ob':'Ob.','A':'A.'}
NM={'KM':'_Kosmas of Maiuma_','JD':'_John of Damascus_','KC':'_Kyr Kosmas_'}
T=lambda s:s.replace('тона','тона')
def refs(s):
    out=[]
    for part in re.split(r'(\{[^}]*\})',s):
        if part.startswith('{'):
            p=part[1:-1]
            for k,v in NM.items(): p=re.sub(rf'\b{k}\b',v,p)
            p=re.sub(r'\bacr\.','acr.',p); out.append(p); continue
        r=''
        for tok in re.findall(r'[A-Za-z]+(?=[^A-Za-z]|$)|[^A-Za-z]+|.',re.sub(r'(\d)v\b',r'\1ᵛ',part)):
            if tok in BK: r+=BK[tok]
            elif tok in CH: r+='_'+CH[tok]+'_'
            else: r+=tok
        r=r.replace('ᵛ','v.')
        # tone directly after the book gets a full stop
        r=re.sub(r'((?:I|O|F|Ob|A)\. \d)(?= _)',r'\1.',r)
        r=re.sub(r'(; \d)(?= _)',r'\1.',r)
        out.append(r)
    t=''.join(out).strip(); t=re.sub(r'\.\.','.',t); t=t.replace('v.–','v.–')
    return t if t.endswith('.') or t.endswith(')') or not t else t+'.'
RNG={'I':{1:(1,44),2:(44,85),3:(85,107),4:(106,153),5:(153,176),6:(176,203),7:(203,221),8:(221,262)},
     'O':{1:(1,17),2:(17,32),3:(31,45),4:(45,62),5:(62,79),6:(79,94),7:(94,107),8:(107,123)}}
E=[];page=None;prev='';warn=[]
for f in sorted(glob.glob(here+'/p*.txt')):
    for ln in open(f):
        ln=ln.rstrip('\n')
        if not ln: continue
        if ln[0]=='@': page=ln[1:]; continue
        mark=f'#pgc({page});' if page else ''; page=None
        if ln=='!alleluia': E.append(mark+'#alleluia'); continue
        a=[x.strip() for x in ln.split('|')]
        assert len(a)==4,ln
        b,rest,en,rf=a
        m=re.match(r'(.*?)#n(\w+)\[(.*)\]$',rest); note=''
        if m: rest,note=m[1],f'#n[{m[3]}]'
        m=re.search(r'#n\w+(\[.*\])',rf)
        if m:
            n2='#n'+m[1]; rf1=rf[:m.start()]; rf2=rf[m.end():]
            if rf1.count('{')>rf1.count('}'): rf1+='}'
            R=refs(rf1).rstrip('.')+n2+' '+refs(rf2)
        else: R=refs(rf)
        for mm in re.finditer(r'\b(I|O) (\d)((?: (?:z|mz|g|k|b|p),?)+) ([\dv. –]+)',rf):
            B,t=mm[1],int(mm[2])
            for x in re.findall(r'\d+',mm[4]):
                lo,hi=RNG[B][t]
                if not lo<=int(x)<=hi and not (B=='I' and t==6 and 262<=int(x)<=273): warn.append((ln[:60],mm[0]))
        if b=='-': h='#rp '
        elif b.startswith('-*'): h='#rp *'+b[2:].strip()+'* '
        else: h='*'+b+'* '
        ru=(rest+note).strip()
        m=re.search(r'\s*\(([^()]*\.)\)$',rest)   # the print's own abbreviations stay with the Slavonic
        en=re.sub(r' \(([^()]*)\)$',r'; \1',en)
        R=re.sub(r'\._\.$','._',R).replace('S. Zn.','S.~Zn.').replace('_ and _','_ and~_')
        R=re.sub(r'((?:I|O|F|Ob|A)\.) (?=\d)',r'\1~',R); R=re.sub(r'(_(?:S\.~)?(?:Zn|Gr|Kiev|Bulg|Put|unkn)\._) (?=\d)',r'\1~',R)
        body=f'#ix[{mark}{h}{'#ru['+ru+'] ' if ru else ''}({en})' + (f' {R}' if R else '')+']'
        E.append(body)
body='\n'.join(E)
body=re.sub(r'(\]|\));',r'\1\\;',body).replace('#pgc(','\x00')
body=re.sub('\x00(\\d+)\\)\\\\;',r'#pgc(\1);',body)
open(here+'/../app3.typ','w').write(open(here+'/head.typ').read()+body+'\n'+open(here+'/tail.typ').read())
print(len(E),'entries');print(*warn,sep='\n')
