# copies the traces used in the .typ files into img/ and their measures into img/z.json
import re,json,shutil,glob,os
D=os.path.expanduser('~/dev/liturgical-music/translations/metallov_azbuka_translation'); M=json.load(open('tr2/z.json')); Z=json.load(open(D+'/img/z.json')); miss=[]
ids=set(); rows=set(); T={}
for f in glob.glob(D+'/*.typ'): ids|=set(re.findall(r'zz\("([0-9]+\.[0-9]+[a-z]?)"',open(f).read()))
for f in glob.glob(D+'/*.typ'): rows|=set(re.findall(r'row\("([0-9]+\.[0-9]+[a-z]?)"',open(f).read()))
if glob.glob('rows.out'): rows|=set(re.findall(r'row\("([0-9]+\.[0-9]+[a-z]?)"',open('rows.out').read()))
rows|={r[2] for v in json.load(open(D+'/img/tabs.json')).values() for r in v[8] if r[2]}
for i in ids|rows:
    p,n=i.split('.'); k=f'p{int(p):03d}-{n}'
    if k not in M: miss.append(i); continue
    if i in rows: T['p'+i]=[round(v,1) for v in M[k][4]]
    Z['p'+i]=M[k][:4]+[M[k][5]]; shutil.copy(f'tr2/{k}.svg',D+f'/img/p{i}.svg')
json.dump(T,open(D+'/img/rows.json','w'),separators=(',',':')); json.dump(Z,open(D+'/img/z.json','w'),separators=(',',':')); print(len(ids),'missing',miss)
