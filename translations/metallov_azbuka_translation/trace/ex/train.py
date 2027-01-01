import json,pickle,sys; sys.path.insert(0,'ex'); from pv import *
LK=json.load(open('ex/lk.json')); PV=json.load(open('ex/pv.json')); LAB={}
def cells(s): return [tuple(map(int,c.split(','))) for c in s.split()]
for key,(p,i,j) in LK.items():
    k=key.split(':')[0][:-1]
    if k in('p','v','i','line'): continue
    LAB[(p,i,j)]={'k-n':'n','kg':'x','kgn':'gn'}.get(k,k)
for n,(s,p,i,j) in enumerate(PV):
    r,c=divmod(n,34)
    LAB[(p,i,j)]='p' if r<=21 else 'v' if r>=24 else None
def put(sheet,lab,s):
    for r,c in cells(s): LAB[tuple(LK[f'{sheet}0:{r},{c}'])]=lab
def pvput(lab,s):
    for r,c in cells(s): _,p,i,j=PV[r*34+c]; LAB[(p,i,j)]=lab
pvput('v','0,0 2,15 2,16 2,25 4,7 5,3 6,31 7,4 9,17 9,21 11,5 14,29 16,33 17,15 19,21 20,15 20,25 21,23 21,28'); pvput('ka','13,15 17,29 19,24 21,27 21,29 22,18 22,20 22,29 22,32 23,0 23,11 23,15 23,16 23,22 23,29'); pvput(None,'0,1 0,2 8,12 24,5 25,7 2,0')
pvput('p','22,1 22,2 22,4 22,7 22,10 22,14 22,16 22,17 22,19 22,22 22,23 22,24 22,25 22,26 22,31 23,1 23,2 23,4 23,5 23,6'); pvput('v','22,0 22,5 22,6 22,11 22,12 22,13 22,15 22,27 22,28 22,30 22,33 23,3 23,8 23,10 23,12 23,13 23,17 23,19 23,20 23,21 23,23 23,26 23,27 23,30 23,31 23,32 23,33')
pvput('ar','22,3 23,18 24,7 24,20 24,32 25,0 25,9 25,10 25,12 25,18 25,20 25,21'); pvput('m','23,24 24,0 24,1'); pvput('mt','23,7 24,3'); pvput('junk','22,9 23,14 23,28 24,19 24,21 24,33 25,14 25,23 25,30 26,1')
put('s','ar','0,9 0,21 0,23 3,4 3,6 3,13 4,1 4,7 4,15 4,32 5,1 5,3 5,5 6,24 7,16 7,23 7,30 8,0 8,4 9,1 9,12 9,23 9,32 10,1 12,25 12,28 12,30 12,33 13,4 13,12 14,12 14,14 15,9 16,8 17,22'); put('s','g','2,13 2,22 2,23 2,24 4,17 7,11 10,15 11,9'); put('s','v','4,9'); put('s','m','4,14 7,24 10,11 17,19 15,25'); put('s','mt','8,13')
put('s','junk','1,16 3,12 9,17 11,8 11,20 13,20 13,21 13,22 13,31 13,33 14,7 14,10 14,15 14,29 15,10 15,11 15,31 16,6 16,13 16,14 16,15 16,22 16,25 16,27 17,0 17,5 17,10 17,13')
put('n','gn','0,13 0,20 0,22 1,12 1,16 1,19 1,20 1,27 1,30 1,33 2,1 2,2'); put('n','v','0,16'); put('n','lo','0,27 12,10 12,13'); put('n','m','2,32 3,0 3,6 7,9 7,15'); put('n','junk','1,28 10,4 10,26 10,30 11,25 11,26 12,14'); put('n',None,'0,25')
put('n','ka','2,26 2,27 2,28 3,2 3,15 3,30 4,10 4,14 4,31 5,29 6,10 6,16 6,17 6,25 7,3 7,19 7,25 8,8 8,12 8,32 9,15 9,18 9,21 9,22 9,24 10,16 10,20 10,28 10,29 10,33 11,4 11,9 11,15 11,20 11,22 12,0')
put('mt','junk','0,26 0,30'); put('pt','junk','0,5 0,20 0,21 0,24'); put('pt','mt','0,25'); put('lo',None,'0,24'); put('ka',None,'0,0 0,1'); put('u','junk','0,4 0,18'); put('ts','junk','0,0 0,1'); put('z','n','0,1'); put('z','junk','0,5'); put('kg',None,'0,4'); put('vt','pt','0,0')
X=[];Y=[]
for (p,i,j),l in LAB.items():
    if l is None: continue
    b={'pt':'p','mt':'m','vt':'v'}.get(l,l); m=TR[p][i]['marks'][j]; t=tight(p,m)
    if t is not None: X.append(t); Y.append(b)
pickle.dump((np.array(X),np.array(Y)),open('ex/train.pkl','wb')); import collections; print(collections.Counter(Y))
# leave-one-out
X=np.array(X);Y=np.array(Y); D=((X[:,None,:]-X[None,:,:])**2).sum(2) if len(X)<1 else None
S=(X**2).sum(1); bad=0
for a in range(0,len(X),500):
    d=S[a:a+500,None]+S[None]-2*X[a:a+500]@X.T
    for q in range(d.shape[0]):
        d[q,a+q]=9e9; o=np.argsort(d[q])[:7]; v=collections.Counter()
        for z in o: v[Y[z]]+=1/(max(d[q,z],0)+.05)
        bad+=v.most_common(1)[0][0]!=Y[a+q]
print('leave-one-out errors',bad,'of',len(X))
