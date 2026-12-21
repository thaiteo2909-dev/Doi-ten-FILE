import zipfile,os,sys,shutil,json,unicodedata
raw=sys.argv[1]; zp=sys.argv[2]
z=zipfile.ZipFile(zp)
def nm(i):
    n=i.filename
    if not (i.flag_bits & 0x800):
        try: n=n.encode('cp437').decode('utf-8')
        except Exception: pass
    return unicodedata.normalize('NFC',n)
items=[i for i in z.infolist() if not nm(i).startswith('__MACOSX') and not os.path.basename(nm(i).rstrip('/')).startswith('._')]
files=[i for i in items if not i.is_dir()]
tops={nm(i).split('/')[0] for i in items}
strip = len(tops)==1 and all('/' in nm(i) for i in files)
stem=unicodedata.normalize('NFC',os.path.splitext(os.path.basename(zp))[0])
out_dir=os.path.join(raw, list(tops)[0] if strip else stem)
res={"ok":0,"bad":[],"files":len(files),"dir":out_dir}
for i in items:
    rel=nm(i).split('/',1)[1] if strip else nm(i)
    out=os.path.join(out_dir,rel)
    if i.is_dir(): os.makedirs(out,exist_ok=True); continue
    os.makedirs(os.path.dirname(out),exist_ok=True)
    try:
        with z.open(i) as s, open(out,'wb') as d: shutil.copyfileobj(s,d,1<<22)
    except Exception as e: res["bad"].append([rel,"CRC/doc loi: "+str(e)]); continue
    if os.path.getsize(out)!=i.file_size: res["bad"].append([rel,"sai dung luong"])
    else: res["ok"]+=1
res["disk_files"]=sum(len([f for f in fs if not f.startswith('.')]) for p,_,fs in os.walk(out_dir) if '__MACOSX' not in p)
LOG="/Volumes/LV copfile/file claude/log LV MEDIA 2026/tai_file_tho_gui"
os.makedirs(LOG,exist_ok=True)
json.dump(res,open(os.path.join(LOG,"ket_qua_kiem_tra_"+stem+".json"),"w"),ensure_ascii=False)
ok = not res["bad"] and res["ok"]==len(files)==res["disk_files"]
print("KET QUA:", "DU" if ok else "LOI", res["ok"],"/",len(files),"file; tren dia:",res["disk_files"], "->", out_dir)
for b in res["bad"][:20]: print("  ",b)
sys.exit(0 if ok else 2)
