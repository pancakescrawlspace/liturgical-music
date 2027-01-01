# escapes a ';' that stands directly after a call (Typst would swallow it)
import re,sys
for f in sys.argv[1:]:
    s=open(f).read(); out=set()
    for m in re.finditer(r'#(?:orig|orig-fn|tr-fn|n|gl|z|zz|zr|sf|noindent|m|staff|note|ru|it|eq|box|text|cells|bk)\b',s):
        j=m.end()
        while j<len(s) and s[j] in '([':
            o=s[j]; c={'(':')','[':']'}[o]; d=0
            while True:
                if s[j]==o: d+=1
                elif s[j]==c: d-=1
                j+=1
                if d==0: break
        if j<len(s) and s[j]==';': out.add(j)
    for j in sorted(out,reverse=True): s=s[:j]+'\\'+s[j:]
    open(f,'w').write(s); print(f,len(out))
