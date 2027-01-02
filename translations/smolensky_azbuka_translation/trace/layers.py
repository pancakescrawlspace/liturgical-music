"""layers.py OUTDIR NAME PAGE X0 Y0 X1 Y1 [-r] [-k THR] [-e X0,Y0,X1,Y1]...: a piece of a page of the scan (pixels of the
page as pdftoppm gives it at the resolution of its images, white edge included) traced with potrace to OUTDIR/NAME.svg:
the black ink, and the cinnabar in red. -r: the black alone; -e: a rectangle to leave out.
The scan is small (c. 120 dpi), so the piece is enlarged 8 times first; the paper is taken out by dividing by its local tone."""
import sys, os, re, subprocess, tempfile, argparse
import numpy as np
from PIL import Image
from scipy import ndimage as nd
K=8; RED=(.07,.56)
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
# the tables from a third scan, a DjVu of the same copy (Мезенец_А.И._Азбука_знаменного_пения._(1888).djvu, Wikimedia Commons),
# 3.6 times as fine: brought to the places of the first scan, F times its size. HI: page -> how the places of the first scan
# (from the corner of the table) lie on it
DJVU=os.environ.get('SMO_DJVU','scan.djvu'); F=4
HI={143:((1.002,0.0001,-0.0978),(-0.0002,1.0507,-1.2561)),
    144:((1.0021,0.0,-0.1384),(0.0003,1.0509,-1.6492)),
    145:((1.002,-0.0003,0.0714),(0.0009,1.051,-2.1208)),
    146:((1.0019,-0.0002,0.0626),(-0.0001,1.049,-0.9199)),
    147:((1.002,-0.0002,0.009),(-0.0002,1.05,-1.0219)),
    148:((0.9986,-0.0,2.2937),(0.0001,1.0482,-1.4963)),
    149:((0.9988,0.0001,2.3322),(0.0004,1.0473,-1.2627)),
    150:((1.0041,0.0,0.0528),(-0.0002,1.0512,-8.8973)),
    151:((1.0034,0.0,0.0005),(0.0001,1.0528,-9.5115)),
    152:((1.0032,0.0001,0.0232),(0.0004,1.0525,-9.7388)),
    153:((1.0,0.0,2.0152),(-0.0001,1.0507,3.9518)),
    154:((0.9987,0.0,2.2561),(0.0001,1.0481,-3.8036)),
    155:((0.9987,0.0002,2.1544),(-0.0,1.0458,-2.6501)),
    156:((0.9986,0.0001,2.3157),(0.0002,1.0466,-3.1094)),
    157:((0.9987,0.0002,2.1442),(0.0003,1.0467,-3.1724)),
    158:((0.9987,0.0,2.2816),(0.0001,1.048,-2.8969)),
    159:((0.9987,0.0001,2.2516),(-0.0,1.0475,-2.8707)),
    160:((0.9987,-0.0001,2.2949),(-0.0001,1.047,-2.6693)),
    161:((0.9987,0.0001,2.2215),(0.0,1.0459,-3.0101)),
    162:((0.9987,0.0,2.3003),(0.0001,1.0468,-3.2457)),
    163:((0.9987,0.0,2.327),(0.0002,1.0469,-3.4356)),
    164:((0.9987,0.0002,2.2145),(0.0001,1.0467,-3.269)),
    165:((0.9987,0.0001,2.2293),(-0.0001,1.0463,-2.9481)),
    166:((0.9952,0.0001,3.9361),(0.0001,1.0437,-1.0006)),
    167:((0.9936,-0.0002,5.9177),(-0.0002,1.0413,27.522)),
    168:((1.0,-0.0,2.0),(-0.0,1.049,-8.775)),
    169:((1.0,-0.0002,2.076),(0.0001,1.0489,-9.1542)),
    170:((0.9863,0.0003,9.8624),(-0.0004,1.0331,-0.3826))}
def fine(p):
    f=f'{CACHE}/fine{p}.png'
    if not os.path.exists(f):
        subprocess.run(['ddjvu','-format=ppm',f'-page={p}',DJVU,f[:-4]+'.ppm'],check=True); d=Image.open(f[:-4]+'.ppm').convert('RGB')
        s=d.width/1223; t=s*150/157; (a,b,c),(e,g,h)=HI[p]
        d.transform((1241*F,1755*F),Image.AFFINE,(a/F*s,b/F*s,(c-10*a-471*b)*s,e/F*t,g/F*t,(h-10*e-471*g)*t),Image.BICUBIC,fillcolor=(244,228,214)).save(f)
        os.unlink(f[:-4]+'.ppm')
    return Image.open(f).convert('RGB')
def size(im): return F if im.width==1241*F else 1
def potrace(m):
    with tempfile.NamedTemporaryFile(suffix='.pbm',delete=False) as t: Image.fromarray(~m).convert('1').save(t.name)
    s=subprocess.run(['potrace','-s','-t','30','-a','1.1','-O','0.5','-o','-',t.name],capture_output=True,text=True).stdout; os.unlink(t.name)
    g=re.search(r'<g transform="([^"]*)"',s).group(1)
    return g,' '.join(re.findall(r'<path d="([^"]*)"',s)).replace('\n',' ')
def layers(im,box,thr=.62,erase=(),red=True):
    x0,y0,x1,y1=box; P=12
    f=size(im); a=np.array(im.crop(tuple(f*v for v in (x0-P,y0-P,x1+P,y1+P))).resize(((x1-x0+2*P)*K,(y1-y0+2*P)*K),Image.LANCZOS)).astype(float)
    # the paper: the bright tone round each place, channel by channel
    small=a[::K,::K]; bg=np.stack([nd.gaussian_filter(nd.percentile_filter(small[...,c],80,size=25),6) for c in range(3)],-1)
    bg=np.stack([nd.zoom(bg[...,c],(a.shape[0]/bg.shape[0],a.shape[1]/bg.shape[1]),order=1) for c in range(3)],-1)
    r=np.clip(a/np.maximum(bg,1),0,1.1)
    redness=nd.gaussian_filter(r[...,0]-(r[...,1]+r[...,2])/2,K*.45); dark=r[...,0]; gb=(r[...,1]+r[...,2])/2
    if f>1:   # its edges are stepped: smoothed. Some of its marks are sharp and some blurred: each is cut at a part of its own strength
        dark,gb,rn=(nd.gaussian_filter(v,K*.2) for v in (dark,gb,r[...,0]-(r[...,1]+r[...,2])/2)); bk=(dark<thr)&~(redness>.2)
        q=np.where((redness>RED[0])&(rn>RED[0]*.7)&(dark>.56),1-gb,0); top=nd.maximum_filter(q[::2,::2],size=int(K*4.5/2)).repeat(2,0).repeat(2,1)[:q.shape[0],:q.shape[1]]
        rd=(q>.14)&(q>RED[1]*top)&~bk; lab,n=nd.label(rd)
        for i,o in enumerate(nd.find_objects(lab)):   # a sliver along a black stroke, coloured by its neighbour
            o=tuple(slice(max(0,v.start-3),v.stop+3) for v in o); c=lab[o]==i+1; e=nd.binary_dilation(c,iterations=2)&~c
            if c.sum()<8*K*K and (e&bk[o]).sum()>.38*e.sum(): rd[o][c]=False; bk[o]|=c&(dark[o]<.75)
    else: rd=(gb<.80)&(redness>.13)&(dark>.62); bk=(dark<thr)&~(redness>.22)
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
