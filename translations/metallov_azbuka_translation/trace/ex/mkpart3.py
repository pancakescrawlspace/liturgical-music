import re,os
D=os.path.expanduser('~/dev/liturgical-music/translations/metallov_azbuka_translation'); EN=[l.rstrip('\n') for l in open('ex/en.txt')]; out=['// The reading exercises (pp. 98–127). Made from ex.typ and img/ex.json; the English of the hymns is the translation\'s own.','#import "common.typ": *','#import "ex.typ": *','','#exhead']
NUM=dict(zip(['а҃','в҃','г҃','д҃','є҃','ѕ҃','з҃','и҃','ѳ҃'],range(1,10)))
def english(h):
    t=' '.join(h)
    n=lambda w: NUM[re.search(w+r'ъ? ?(\S҃)',t).group(1)]
    m=re.search(r'Гла́съ (\S+?)\.',t); tone=f'Tone {NUM[m.group(1)]}' if m else ''
    m=re.search(r'Пѣ́снь (\S+?)\.',t); ode=f'Ode {NUM[m.group(1)]}' if m else ''
    if 'І҆рмосы̀' in t: return 'Irmosy of the Znamenny chant. Tone 1'
    if 'Па́схи' in t: return 'Of Pascha. '+ode
    if 'Стїхи̑ры' in t: return 'Stichera of the Resurrection. Tone 1'
    if 'Ѻ҆смогла́сника' in t: return tone+'. From the Osmoglasnik'
    if 'На оу҆спе́нїе' in t: return 'For the Dormition'
    if 'На срѣ́тенїе' in t: return 'For the Meeting of the Lord'
    if 'Четверогла́сникъ' in t: return 'Sticher{on} at the Litiya. In four tones (#emph[chetveroglasnik])'.replace('{on}','on')
    if 'Ѻ҆смогла́сникъ' in t and 'стїхи́ра' in t: return 'Sticheron at the stichovna. In eight tones (#emph[osmoglasnik])'
    if 'Ѻ҆смогла́сникъ' in t: return 'In eight tones (#emph[osmoglasnik])'
    k='Theotokion' if 'Богоро́диченъ' in t else 'Sticheron' if 'Стїхи́ра' in t else ''
    w='at "Lord, I have cried"' if 'воззва́хъ' in t else 'at the stichovna' if 'стїхо́внѣ' in t else ''
    if k or w: return ((tone+'. ') if tone else '')+((k+' '+w) if k else w[0].upper()+w[1:])
    return ode or tone
p=None; i=0; n=0; pend=False; inhymn=False; first=False; pgno=None; prev=''
def close():
    global inhymn,n
    if inhymn:
        t=EN[n]; n+=1; inhymn=False
        out[-1]=out[-1][:-1]+', last: true)' if 'pg-no' not in out[-1] else out[-1].replace(', pg-no',', last: true, pg-no')
        t=re.sub(r'\[(\d)\]',r'#tn(\1)',t); out.append(f'#entext[{t}]')
for l in open('ex/text.txt'):
    l=l.rstrip('\n')
    if not l: continue
    m=re.match(r'P (\d+)$',l)
    if m: p=int(m.group(1)); i=0; pgno=p; continue
    if l=='R': close(); out[-1]=out[-1].replace('#entext[','#entext(end: true)[',1); out.append(''); continue
    m=re.match(r'H(\d) (.*)',l)
    if m:
        close(); lv=m.group(1); parts=m.group(2).split('|'); f=[]
        for q,t in enumerate(parts):
            s='h1' if (lv=='1' and q==0) or (lv=='2' and len(parts)>1 and q==1) else 'h2' if t.startswith('Гла́съ') and len(t)<13 or lv=='2' and len(parts)==1 else 'h3'
            f.append(f'{s}("{t}")')
        out.append(f'#exh({lv}, ({", ".join(f)},), en: [{english(parts)}]'+(f', pg-no: {pgno}' if pgno else '')+')'); pgno=None; first=True; continue
    out.append(f'#exline("{p}.{i}"'+(', init: true' if first else '')+(f', pg-no: {pgno}' if pgno else '')+')'); i+=1; pgno=None; first=False; inhymn=True
close(); assert n==len(EN),(n,len(EN))
out.append('#v(1fr)\n#align(center, pic("tail-127", 352))\n#v(2fr)'); open(D+'/part3.typ','w').write('\n'.join(out)+'\n'); print(n,'hymns')
