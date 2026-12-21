import sys,os,io
from PIL import Image,ImageDraw
d=sys.argv[1]; out=sys.argv[2]; k=int(sys.argv[3])
fs=sorted(f for f in os.listdir(d) if f.upper().endswith(('.ARW','.NEF')))
fs=[f for f in fs if os.path.getsize(os.path.join(d,f))>1e6]
pick=fs[::max(1,len(fs)//k)][:k]
def prev(p):
    b=open(p,'rb').read(6<<20); best=None;i=0
    while True:
        i=b.find(b'\xff\xd8\xff',i)
        if i<0: break
        j=b.find(b'\xff\xd9',i)
        try:
            im=Image.open(io.BytesIO(b[i:j+2 if j>0 else len(b)])); im.load()
            if not best or im.width>best.width: best=im
        except Exception: pass
        i+=3
    return best
W=480;H=320;cols=5;rows=(len(pick)+cols-1)//cols
S=Image.new('RGB',(cols*W,rows*(H+20)),'white');dr=ImageDraw.Draw(S)
for n,f in enumerate(pick):
    im=prev(os.path.join(d,f))
    if im: im=im.convert('RGB'); im.thumbnail((W,H)); S.paste(im,((n%cols)*W,(n//cols)*(H+20)))
    dr.text(((n%cols)*W+4,(n//cols)*(H+20)+H+2),f,fill='black')
S.save(out,quality=80); print(len(fs),len(pick))
