import struct,sys
def read_pool(d):
    # d: AXML bytes. returns (strings, utf8flag, pool_start, pool_size)
    assert struct.unpack('<H',d[0:2])[0]==3
    o=8
    t,hs,sz=struct.unpack('<HHI',d[o:o+8]); assert t==1
    sc,stc,fl,ss,sts=struct.unpack('<5I',d[o+8:o+28])
    utf8=bool(fl&0x100)
    offs=struct.unpack('<%dI'%sc,d[o+28:o+28+4*sc])
    base=o+ss
    out=[]
    for off in offs:
        p=base+off
        if utf8:
            l=d[p]; p+=1
            if l&0x80: l=((l&0x7f)<<8)|d[p]; p+=1
            bl=d[p]; p+=1
            if bl&0x80: bl=((bl&0x7f)<<8)|d[p]; p+=1
            out.append(d[p:p+bl].decode('utf-8'))
        else:
            l=struct.unpack('<H',d[p:p+2])[0]; p+=2
            if l&0x8000: l=((l&0x7fff)<<16)|struct.unpack('<H',d[p:p+2])[0]; p+=2
            out.append(d[p:p+2*l].decode('utf-16le'))
    return out,utf8,o,sz,stc
if __name__=='__main__':
    d=open(sys.argv[1],'rb').read()
    s,u,o,sz,stc=read_pool(d)
    print('utf8',u,'count',len(s),'styles',stc)
    for x in s:
        if 'morphe' in x or 'youtube' in x.lower() or 'gms' in x.lower(): print(repr(x))
