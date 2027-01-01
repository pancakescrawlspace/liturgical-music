"""mkplaces.py: marks.json (proposed names), corrected by eye -> tabplaces.json {string id: names}"""
import json
K=json.load(open('marks.json')); C={'91.5':'b s lo b','91.10':'p -','91.11':'p -','91.14':None,'91.16':'b p -','91.17':'p -','92.9':'mt','92.13':'v z','92.14':'v -','92.16':'v ink','93.4':'v p p m b p - line line line','94.2':'b p b v p','94.12':'p',
'95.3':'p - line','95.5':'- - line m@610,451','95.6':'p m - line','95.8':'b p - g@433,708','95.10':'p - line','95.16':'p m - line','95.20':'v v s g','96.0':'mt b v','96.4':'p mt - line','96.5':'m s line','97.0':'v b s',
'98.6':'p lo b m','98.7':'n p lo','99.1':'s m line line','99.6':'p v line@336,928.8,353','99.7':'- - pt mt@275,1071','100.0':'v','102.2':'p p','102.4':'p lo','102.5':'m line@167,1220.3,187','103.9':'n b m','104.1':'n','104.2':'n v - line','104.5':'n','104.8':'m',
'105.0':'m p m line@259,201,278 line@313,201,329','105.6':'v line@639,1225,657','106.0':'v','106.1':'s line@183,540,201','106.4':'p m'}
O={}
for p,rows in json.load(open('items.json')).items():
    if not 90<=int(p)<=107: continue
    for i,r in enumerate(rows):
        s=f'{int(p)}.{i}'; k=f'p{int(p):03d}-{i}'
        if r[0]!='N' or k not in K: continue
        v=C.get(s) or K[k]
        if '?' in v or '@' in v and not C.get(s): print('look',s,v)
        O[s]=v
json.dump(O,open('tabplaces.json','w'),indent=0); print(len(O))
