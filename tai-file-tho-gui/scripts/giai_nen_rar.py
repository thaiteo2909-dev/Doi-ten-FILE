import subprocess,os,sys,json,unicodedata
raw=sys.argv[1]; ar=sys.argv[2]; BIN=sys.argv[3]   # thư mục chứa lsar/unar
j=json.loads(subprocess.run([os.path.join(BIN,"lsar"),"-j",ar],capture_output=True,text=True).stdout)
N=lambda s: unicodedata.normalize('NFC',s.replace('\\','/'))
def skip(p): return p.startswith('__MACOSX') or os.path.basename(p).startswith('._')
files=[(N(e["XADFileName"]),int(e.get("XADFileSize",0))) for e in j["lsarContents"] if not e.get("XADIsDirectory") and not skip(N(e["XADFileName"]))]
tops={p.split('/')[0] for p,_ in files}
strip=len(tops)==1 and all('/' in p for p,_ in files)
stem=unicodedata.normalize('NFC',os.path.splitext(os.path.basename(ar))[0])
dest=raw if strip else os.path.join(raw,stem)
out_dir=os.path.join(raw,list(tops)[0]) if strip else dest
os.makedirs(dest,exist_ok=True)
r=subprocess.run([os.path.join(BIN,"unar"),"-f","-D","-o",dest,ar])   # unar kiểm CRC khi giải nén, lỗi -> exit khác 0
res={"files":len(files),"ok":0,"bad":[],"dir":out_dir,"exit_unar":r.returncode}
for p,s in files:
    f=os.path.join(dest,p)
    if not os.path.exists(f): res["bad"].append([p,"thieu"])
    elif os.path.getsize(f)!=s: res["bad"].append([p,"sai dung luong"])
    else: res["ok"]+=1
res["disk_files"]=sum(len([x for x in fs if not x.startswith('.')]) for d,_,fs in os.walk(out_dir) if '__MACOSX' not in d)
json.dump(res,open(os.path.join(raw,"ket_qua_kiem_tra_"+stem+".json"),"w"),ensure_ascii=False)
ok= r.returncode==0 and not res["bad"] and res["ok"]==len(files)==res["disk_files"]
print("KET QUA:","DU" if ok else "LOI",res["ok"],"/",len(files),"file; tren dia:",res["disk_files"],"; unar exit",r.returncode,"->",out_dir)
for b in res["bad"][:20]: print("  ",b)
sys.exit(0 if ok else 2)
