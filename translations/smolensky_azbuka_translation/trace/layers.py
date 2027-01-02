"""layers.py OUTDIR NAME PAGE X0 Y0 X1 Y1 [-r] [-k THR] [-e X0,Y0,X1,Y1]...: a piece of a page of the scan (pixels of the
page as pdftoppm gives it at the resolution of its images, white edge included) traced with potrace to OUTDIR/NAME.svg:
the black ink, and the cinnabar in red. -r: the black alone; -e: a rectangle to leave out.
The scan is small (c. 120 dpi), so the piece is enlarged 8 times first; the paper is taken out by dividing by its local tone."""
import sys, os, re, subprocess, tempfile, argparse
import numpy as np
from PIL import Image
from scipy import ndimage as nd
K=8
PDF=os.environ.get('SMO_PDF','scan.pdf')   # the scan of the book, from the page named in smolensky_en.typ
PDF2=os.environ.get('SMO_PDF2','scan2.pdf')   # another scan, of 75 dpi and grey, for pp. 120-121, which the first lacks: "pages" 1120, 1121
CACHE=os.environ.get('SMO_CACHE',tempfile.gettempdir())
def page(p):
    f=f'{CACHE}/smo{p:03d}.png'
    if not os.path.exists(f) and p>1000:   # brought to the size of the first scan
        g=f'{CACHE}/two{p}'; subprocess.run(['pdftoppm','-r','300','-gray','-f',str(p-1000+11),'-l',str(p-1000+11),'-png','-singlefile',PDF2,g],check=True)
        im=Image.open(g+'.png').convert('L'); b=Image.eval(im,lambda v:255-v).getbbox(); im=im.crop((b[0]-20,b[1]-20,b[2]+20,b[3]+20))
        im=im.resize((round(im.width*.499),round(im.height*.499)),Image.LANCZOS); o=Image.new('L',(951,1345),255); o.paste(im,(18,0))
        Image.fromarray(nd.gaussian_filter(np.array(o).astype(float),.6).clip(0,255).astype('uint8')).save(f)
    elif not os.path.exists(f):
        l=subprocess.run(['pdfimages','-f',str(p),'-l',str(p),'-list',PDF],capture_output=True,text=True).stdout.splitlines()[2].split()
        subprocess.run(['pdftoppm','-r',l[12],'-f',str(p),'-l',str(p),'-png','-singlefile',PDF,f[:-4]],check=True)
    return Image.open(f).convert('RGB')
def potrace(m):
    with tempfile.NamedTemporaryFile(suffix='.pbm',delete=False) as t: Image.fromarray(~m).convert('1').save(t.name)
    s=subprocess.run(['potrace','-s','-t','30','-a','1.1','-O','0.5','-o','-',t.name],capture_output=True,text=True).stdout; os.unlink(t.name)
    g=re.search(r'<g transform="([^"]*)"',s).group(1)
    return g,' '.join(re.findall(r'<path d="([^"]*)"',s)).replace('\n',' ')
def layers(im,box,thr=.62,erase=(),red=True):
    x0,y0,x1,y1=box; P=12
    a=np.array(im.crop((x0-P,y0-P,x1+P,y1+P)).resize(((x1-x0+2*P)*K,(y1-y0+2*P)*K),Image.LANCZOS)).astype(float)
    # the paper: the bright tone round each place, channel by channel
    small=a[::K,::K]; bg=np.stack([nd.gaussian_filter(nd.percentile_filter(small[...,c],80,size=25),6) for c in range(3)],-1)
    bg=np.stack([nd.zoom(bg[...,c],(a.shape[0]/bg.shape[0],a.shape[1]/bg.shape[1]),order=1) for c in range(3)],-1)
    r=np.clip(a/np.maximum(bg,1),0,1.1)
    redness=nd.gaussian_filter(r[...,0]-(r[...,1]+r[...,2])/2,K*.45); dark=r[...,0]; gb=(r[...,1]+r[...,2])/2
    isred=redness>.13
    rd=(gb<.80)&isred&(dark>.62); bk=(dark<thr)&~(redness>.22)
    out=[]
    for m,least in ((bk,2.2),(rd,3.5)):
        for e in erase: m[max(0,int((e[1]-y0+P)*K)):int((e[3]-y0+P)*K),max(0,int((e[0]-x0+P)*K)):int((e[2]-x0+P)*K)]=False
        m=m[P*K:-P*K,P*K:-P*K]; lab,n=nd.label(m,np.ones((3,3)))
        if n: ar=nd.sum(m,lab,range(1,n+1))/K/K; m=m&np.isin(lab,1+np.where(ar>=least)[0])
        out.append(m)
    return out
def save(f,masks,cols=('#000','#c4281b')):
    h,w=masks[0].shape; s=''
    for m,c in zip(masks,cols):
        if m.any(): g,d=potrace(m); s+=f'<path fill="{c}" transform="{g}" d="{d}"/>'
    open(f,'w').write(f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 {w} {h}" width="{w/K}" height="{h/K}">{s}</svg>')
if __name__=='__main__':
    q=argparse.ArgumentParser(); q.add_argument('out'); q.add_argument('name'); q.add_argument('page',type=int); q.add_argument('box',type=float,nargs=4)
    q.add_argument('-r',action='store_true'); q.add_argument('-k',type=float,default=.62); q.add_argument('-e',action='append',default=[])
    z=q.parse_args(); m=layers(page(z.page),[int(v) for v in z.box],z.k,[tuple(map(float,e.split(','))) for e in z.e])
    if z.r: m=m[:1]
    save(f'{z.out}/{z.name}.svg',m); print(z.name,[round(float(x.mean()),4) for x in m])
