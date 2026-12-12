import struct,sys,re
from axml import read_pool
OLD='app.morphe.android.youtube'; NEW='app.morphe.android.youtube.test'
def enc_len16(n): return struct.pack('<H',n) if n<0x8000 else struct.pack('<HH',0x8000|(n>>16),n&0xffff)
def enc_len8(n): return bytes([n]) if n<0x80 else bytes([0x80|(n>>8),n&0xff])
def patch_axml(d):
    strs,utf8,o,sz,stc=read_pool(d)
    assert stc==0
    new=[ (s.replace(OLD,NEW) if s.startswith(OLD) else s) for s in strs]
    if new==strs: return None
    blob=b''; offs=[]
    for s in new:
        offs.append(len(blob))
        if utf8:
            b=s.encode('utf-8'); blob+=enc_len8(len(s))+enc_len8(len(b))+b+b'\0'
        else:
            blob+=enc_len16(len(s))+s.encode('utf-16le')+b'\0\0'
    while len(blob)%4: blob+=b'\0'
    sc=len(new)
    ss=28+4*sc
    chunk_sz=ss+len(blob)
    fl=0x100 if utf8 else 0
    hdr=struct.pack('<HHI5I',1,28,chunk_sz,sc,0,fl,ss,0)
    pool=hdr+struct.pack('<%dI'%sc,*offs)+blob
    rest=d[o+sz:]
    out=d[:8]+pool+rest
    out=out[:4]+struct.pack('<I',len(out))+out[8:]
    return out
if __name__=='__main__':
    import os
    mode=sys.argv[1]
    if mode=='manifest':
        d=open(sys.argv[2],'rb').read(); r=patch_axml(d); open(sys.argv[3],'wb').write(r); print('manifest patched',len(d),len(r))
