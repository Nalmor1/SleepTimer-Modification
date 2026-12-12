import zipfile,struct,subprocess,shutil,os,re,sys
from pkgpatch import patch_axml,OLD,NEW
from prefpatch import patch as prefpatch
SRC=[f for f in os.listdir('src') if f.endswith('.apk')][0]
SRC='src/'+SRC
# 1. smali edits for package strings
def sub(path,old,new,count=None):
    s=open(path,encoding='utf-8').read()
    n=s.count(old); assert n>=1,(path,old)
    open(path,'w',encoding='utf-8').write(s.replace(old,new))
for p in ['smali8/smali/hjg.smali','smali8/smali/abnc.smali','smali9/smali/adoc.smali','smali9/smali/aelb.smali','smali9/smali/akqb.smali']:
    s=open(p,encoding='utf-8').read()
    if '"app.morphe.android.youtube.test.' in s: continue
    sub(p,'"app.morphe.android.youtube.','"app.morphe.android.youtube.test.')
p='smali9/smali/wnn.smali'
s=open(p,encoding='utf-8').read()
if 'youtube.test"\n\n    .line 61' not in s:
    sub(p,'const-string v28, "app.morphe.android.youtube"','const-string v28, "app.morphe.android.youtube.test"')
# 2. rebuild dex
for n in (8,9,11,12):
    r=subprocess.run(['java','-jar','../tools/apktool.jar','b','-f','-r','smali%d'%n,'-o','out%d.apk'%n],capture_output=True,text=True)
    assert r.returncode==0,r.stdout+r.stderr
dex={n:zipfile.ZipFile('out%d.apk'%n).read('classes.dex') for n in (8,9,11,12)}
# 3. arsc package name
arsc=bytearray(zipfile.ZipFile(SRC).read('resources.arsc'))
old16=OLD.encode('utf-16le')
cnt=0;i=0
while True:
    i=arsc.find(old16+b'\0\0',i)
    if i<0: break
    # package header name field is 256 bytes at chunk+12; check preceded by type 0x0200
    cs=i-12
    if struct.unpack('<H',arsc[cs:cs+2])[0]==0x0200:
        nb=(NEW.encode('utf-16le')).ljust(256,b'\0'); assert len(NEW)<128
        arsc[i:i+256]=nb; cnt+=1
    i+=2
assert cnt==1,cnt
# 4. write apk
zin=zipfile.ZipFile(SRC)
out='work_unsigned.apk'
with zipfile.ZipFile(out,'w') as zo:
    for it in zin.infolist():
        nm=it.filename
        if nm.startswith('META-INF/') and re.search(r'\.(SF|RSA|DSA|EC)$|MANIFEST\.MF$',nm): continue
        data=zin.read(nm); ct=it.compress_type
        if nm=='AndroidManifest.xml': data=patch_axml(data)
        elif nm in ('res/Yak.xml','res/vXv.xml'): 
            r=patch_axml(data); assert r; data=r
        elif nm=='resources.arsc': data=bytes(arsc); ct=zipfile.ZIPED_STORED if False else zipfile.ZIP_STORED
        elif nm=='classes8.dex': data=dex[8]
        elif nm=='classes9.dex': data=dex[9]
        elif nm=='classes12.dex': data=dex[12]
        elif nm=='classes11.dex': data=dex[11]
        elif nm in ('res/xml/morphe_prefs.xml','res/xml/morphe_prefs_icons.xml','res/xml/morphe_prefs_icons_bold.xml'): data=prefpatch(data,'morphe_restore_old_player_buttons')
        zi=zipfile.ZipInfo(nm,date_time=(1981,1,1,1,1,0)); zi.compress_type=ct; zi.external_attr=it.external_attr
        zo.writestr(zi,data)
print('built',out,os.path.getsize(out))
