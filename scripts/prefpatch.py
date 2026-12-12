import struct
from axml import read_pool
KEY='morphe_sleep_timer_button'
TITLE='Кнопка таймера сна в плеере'
SUMMARY='Показывать кнопку таймера сна в верхнем ряду плеера. Нужен перезапуск.'
def enc(s,utf8):
    if utf8:
        b=s.encode('utf-8')
        def l(n): return bytes([n]) if n<0x80 else bytes([0x80|(n>>8),n&0xff])
        return l(len(s))+l(len(b))+b+b'\0'
    n=len(s); h=struct.pack('<H',n) if n<0x8000 else struct.pack('<HH',0x8000|(n>>16),n&0xffff)
    return h+s.encode('utf-16le')+b'\0\0'
def patch(d,anchor_key):
    strs,utf8,o,sz,stc=read_pool(d)
    assert stc==0
    # existing pool bytes -> append strings
    sc=len(strs)
    ss_old=struct.unpack('<I',d[o+20:o+24])[0]
    offs=list(struct.unpack('<%dI'%sc,d[o+28:o+28+4*sc]))
    blob_old=d[o+ss_old:o+sz]
    # strip trailing padding? keep as is (padding zeros after last string are harmless); new strings appended after
    blob=bytearray(blob_old)
    new_idx={}
    for s in (KEY,TITLE,SUMMARY):
        new_idx[s]=len(offs); offs.append(len(blob)); blob+=enc(s,utf8)
    while len(blob)%4: blob+=b'\0'
    nsc=len(offs); nss=28+4*nsc
    hdr=struct.pack('<HHI5I',1,28,nss+len(blob),nsc,0,0x100 if utf8 else 0,nss,0)
    pool=hdr+struct.pack('<%dI'%nsc,*offs)+bytes(blob)
    rest=d[o+sz:]
    # find resource map
    p=0; resmap=None
    while p<len(rest):
        t,hs,cs=struct.unpack('<HHI',rest[p:p+8])
        if t==0x0180: resmap=struct.unpack('<%dI'%((cs-8)//4),rest[p+8:p+cs])
        p+=cs
    name_title=resmap.index(0x010101e1); name_key=resmap.index(0x010101e8); name_sum=resmap.index(0x010101e9)
    # iterate chunks to find start/end elements of anchor
    chunks=[];p=0
    while p<len(rest):
        t,hs,cs=struct.unpack('<HHI',rest[p:p+8]); chunks.append((t,p,cs)); p+=cs
    def attrs(p):
        # returns list of (ns,name,raw,size,res0,dtype,data) offsets
        cnt=struct.unpack('<H',rest[p+28:p+30])[0]
        return [p+36+20*i for i in range(cnt)]
    def getkey(p):
        for a in attrs(p):
            ns,nm,raw=struct.unpack('<iii',rest[a:a+12])
            if nm==name_key: return strs[raw] if raw>=0 else None
    start=None
    for i,(t,p,cs) in enumerate(chunks):
        if t==0x0102 and getkey(p)==anchor_key: start=i;break
    assert start is not None
    # find matching end (next end element at same depth: first 0x0103 after start since pref has no children)
    end=start+1
    assert chunks[end][0]==0x0103
    sp=chunks[start][1]; sl=chunks[start][2]; ep=chunks[end][1]; el=chunks[end][2]
    sc_=bytearray(rest[sp:sp+sl]); ec_=bytes(rest[ep:ep+el])
    # rewrite attributes: keep only title,key,summary
    ats=attrs(sp)
    def pack(a):
        return rest[a:a+20]
    out_attrs=[]
    for a in ats:
        ns,nm,raw=struct.unpack('<iii',rest[a:a+12])
        b=bytearray(rest[a:a+20])
        if nm==name_title:
            struct.pack_into('<i',b,8,new_idx[TITLE]); struct.pack_into('<BBBBI',b,12,8,0,0,3,new_idx[TITLE]) if False else None
            struct.pack_into('<HBBI',b,12,8,0,3,new_idx[TITLE])
            out_attrs.append((0,b))
        elif nm==name_key:
            struct.pack_into('<i',b,8,new_idx[KEY]); struct.pack_into('<HBBI',b,12,8,0,3,new_idx[KEY]); out_attrs.append((1,b))
        elif nm==name_sum:
            struct.pack_into('<i',b,8,new_idx[SUMMARY]); struct.pack_into('<HBBI',b,12,8,0,3,new_idx[SUMMARY]); out_attrs.append((2,b))
    # ensure title/key kept; build new start chunk with those attrs in original order
    head=bytearray(sc_[:36]); n=len(out_attrs)
    struct.pack_into('<H',head,28,n)
    newstart=bytes(head)+b''.join(bytes(b) for _,b in out_attrs)
    newstart=newstart[:4]+struct.pack('<I',len(newstart))+newstart[8:]
    # insert clone after the anchor's end
    ins=newstart+ec_
    # replace anchor itself? No: insert after anchor end chunk
    new_rest=rest[:ep+el]+ins+rest[ep+el:]
    out=d[:8]+pool+new_rest
    out=out[:4]+struct.pack('<I',len(out))+out[8:]
    return out
